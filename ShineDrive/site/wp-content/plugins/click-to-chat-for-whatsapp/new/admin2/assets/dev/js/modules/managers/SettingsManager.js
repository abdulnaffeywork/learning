/* global tinyMCE */

/**
 * Settings Manager
 *
 * Writes form edits to the store's drafts, sends the save, handles the response
 * (saved, refused keys, 409 rebase) and auto-save.
 *
 * Save flow: dev/docs/developer-reference/settings-sync-lifecycle.md
 */
// import UIManager from './UIManager.js';
import { log, getSafeProperty, setSafeProperty, decodeHTML, safeRun, itemAt } from '../core/Utils.js';
import Interface from '../logic/Interface.js';
import { readGroupInputs } from '../core/read-inputs.js';

/**
 * An attribute selector matching one field name.
 *
 * Field names carry brackets (`g[display][home]`), so they need escaping. Not
 * CSS.escape: that targets identifiers rather than quoted strings, and it is a
 * browser-only global. Inside quotes only `"` and `\` have to be neutralized.
 *
 * @param {string} name The input's name attribute.
 * @returns {string} e.g. `[name="g[display][home]"]`.
 */
const nameSelector = ( name ) => {
	const escaped = String( name )
		.replace( /["\\]/g, '\\$&' );

	return `[name="${escaped}"]`;
};

/**
 * What a save refused, as input names: the response's `rejected`
 * ({ group: [ { path, reason } ] }, HT_CTC_Sanitizer::sanitize_patch())
 * → [ 'ht_ctc_chat_options[display][x]', … ].
 *
 * @param {Object} rejected result.rejected; [] when nothing was refused.
 * @returns {string[]}
 */
export const rejectedNames = ( rejected ) => {
	if ( ! rejected || typeof rejected !== 'object' || Array.isArray( rejected ) ) { return []; }

	return Object.entries( rejected )
		.flatMap( ( [ group, refusals ] ) => ( Array.isArray( refusals ) ? refusals : [] )
			.map( ( { path } = {} ) => group + ( Array.isArray( path ) ? path : [] )
				.map( ( key ) => `[${key}]` )
				.join( '' ) ) );
};

/** `group[a][b][]` → [ 'group', 'a', 'b' ]. */
const keysOf = ( path ) => String( path || '' )
	.match( /[^[\]]+/g ) || [];

/**
 * The declared list an input belongs to: the nearest [data-ctc-list]
 * container whose path the input's name lies under. A container can hold
 * inputs it does not own (the ids beside a map, `x_order[]`); those are plain
 * fields.
 *
 * @param {HTMLElement} input
 * @returns {HTMLElement|null}
 */
const owningList = ( input ) => {
	const name = keysOf( input.name );

	const LIST = '[data-ctc-list]';

	let list = input.closest( LIST );
	while ( list ) {
		const path = keysOf( list.dataset.ctcList );
		const isUnder = path.length <= name.length &&
			path.every( ( key, i ) => key === itemAt( name, i ) );
		if ( path.length && isUnder ) { return list; }

		list = list.parentElement?.closest( LIST );
	}

	return null;
};

/**
 * How deep `el` sits under `container`: the rows (.ctc-item) and declared
 * lists between them, neither end counted.
 *
 * @param {HTMLElement} container
 * @param {HTMLElement} el
 * @returns {{rows: number, lists: number}}
 */
const depthUnder = ( container, el ) => {
	const depth = { rows: 0, lists: 0 };

	for ( let node = el.parentElement; node && node !== container; node = node.parentElement ) {
		if ( node.matches( '.ctc-item' ) ) { depth.rows += 1; }
		if ( node.matches( '[data-ctc-list]' ) ) { depth.lists += 1; }
	}

	return depth;
};

/**
 * Settings that change how OTHER tabs render server-side (the SPA caches each
 * tab's field HTML per version). Saving one clears the mapped groups' caches.
 *
 * Field DOM id → settings groups (data-group) to clear.
 */
const CACHE_INVALIDATION_MAP = new Map( [
	// Disable Intl input library — changes how the WhatsApp number field renders.
	[ 'no-intl', [ 'general_settings', 'greetings_settings' ] ],

	// Disable TinyMCE Editor — switches rich editors to plain textareas.
	[ 'disable_tinymce', [ 'greetings_settings', 'woo_overwrite_settings', 'woo_add_whatsapp_settings' ] ],
] );

export default class SettingsManager {

	constructor ( app ) {
		this.app = app;

		this.form = null;
		this.saveButton = null;
		this.autoSaveToggle = null;
		this.autoSaveTimeout = null;
		this.isAutoSaveEnabled = false;

		// Concurrency guard for save(). `isSaving` is true while a POST is in
		// flight; `pendingSave` records that another save was requested during
		// that flight so we can flush exactly one trailing save when it finishes.
		this.isSaving = false;
		this.pendingSave = false;

		// Inputs edited since the last save was sent. Their values are already
		// in the store's draft; this is what syncDrafts() reads again (a value
		// set without an event), what the save toast names, and what a save
		// response must not write over if they changed again in flight.
		this.edited = new Set();

		// List containers ([data-ctc-list]) changed since the last save was
		// sent. Their values are already in the store's draft; this is only
		// what syncDrafts() reads again, and what a save response must not
		// write over.
		this.touchedLists = new Set();

		// Timer for the transient "Saved" state on the button; cleared whenever a
		// new save starts so a stale one can't reset the button mid-flight.
		this.savedStateTimeout = null;

		// Label for the save shortcut, as the platform writes it. `platform` on
		// userAgentData is the reliable half of a deprecated API; the rest are
		// fallbacks for browsers that don't expose it.
		const platform = navigator.userAgentData?.platform || navigator.platform || navigator.userAgent || '';
		this.saveShortcutLabel = /mac|iphone|ipad|ipod/i.test( platform ) ? '⌘S' : 'Ctrl+S';
	}

	init () {
		log( 'Settings', 'Initializing...' );

		// We look for either our specific form ID or the standard WordPress options form.
		this.form = document.getElementById( 'ctc-settings-form' ) || document.querySelector( 'form[action="options.php"]' );
		this.saveButton = document.getElementById( 'save-button' );
		this.autoSaveToggle = document.getElementById( 'auto-save-toggle' );

		if ( ! this.form ) { return; }

		// Check if it's an options.php form (legacy/standard WP)
		if ( this.form.action && typeof this.form.action === 'string' && this.form.action.includes( 'options.php' ) ) {
			return;
		}

		// Hard guarantee against accidental native form submission. Saves go through
		// handleSaveClick → REST; a native submit would put every field value
		// (WhatsApp number, custom CSS, etc.) into the URL / history / server logs.
		this.form.addEventListener( 'submit', ( event ) => event.preventDefault() );

		if ( ! this.saveButton ) { return; }

		this.initEventListeners();

		// Use Event Bus for communication instead of global window leakage
		const events = this.app.events;
		if ( events ) {
			events.on( 'field:dirty', ( input ) => this.markChanged( input ) );
			events.on( 'list:changed', ( container ) => this.listChanged( container ) );
		}

		// Every change arrives through the store's notify(), so the save
		// button and auto-save follow it.
		this.app.store?.subscribe( () => this.noteChange() );
	}

	/**
	 * Whether anything is waiting to be saved: a draft that differs from its
	 * saved value. A value changed and put back is not unsaved.
	 *
	 * @returns {boolean}
	 */
	isDirty () {
		return !! this.app.store?.isDirty();
	}

	/**
	 * Bring the store's drafts up to date with the page.
	 *
	 * Called on every edit, so a draft holds each value as it was typed, and
	 * again as a save is collected, so a value set on an edited input without
	 * an event is not missed. Applying the same inputs twice changes nothing.
	 */
	syncDrafts () {
		const store = this.app.store;
		if ( ! store ) { return; }

		const patches = this.collectInputs( this.editedInputs() );
		Object.keys( patches )
			.forEach( ( group ) => store.patch( group, getSafeProperty( patches, group ) ) );

		this.touchedLists.forEach( ( list ) => {
			if ( list.isConnected ) { this.syncList( list ); }
		} );
	}

	/**
	 * The inputs to read for the edits made so far, in document order.
	 *
	 * An edited input brings the inputs that share its name: a `name[]` list
	 * is one value made of all of them, and a radio group's value is its
	 * checked member, which may not be the one that reported the change.
	 *
	 * @returns {HTMLElement[]}
	 */
	editedInputs () {
		const names = new Set();
		this.edited.forEach( ( el ) => {
			if ( el.isConnected && el.name ) { names.add( el.name ); }
		} );
		if ( ! names.size || ! this.form ) { return []; }

		return Array.from( this.form.querySelectorAll( '[name]' ) )
			.filter( ( el ) => names.has( el.name ) );
	}

	/**
	 * Write a list to its draft, whole: the rows on the page ARE the list.
	 *
	 * data-ctc-list="group[key]" names the stored path; "group" alone writes the whole group.
	 * A container with none of the group's inputs is not rendered yet, so it is left alone.
	 *
	 * @param {HTMLElement} list A [data-ctc-list] container.
	 * @returns {string} The list's option group, '' when the path is not usable.
	 */
	syncList ( list ) {
		const store = this.app.store;
		const keys = ( list.dataset.ctcList || '' ).match( /[^[\]]+/g ) || [];
		if ( ! store || ! keys.length ) { return ''; }

		const [ group, ...path ] = keys;

		if ( ! path.length ) {
			const value = readGroupInputs( list, group );
			if ( ! Object.keys( value ).length ) { return ''; }

			store.put( group, [], value );
			this.touchedLists.add( list );

			return group;
		}

		let value = readGroupInputs( this.form || list.ownerDocument, group );
		for ( const key of path ) {
			value = getSafeProperty( value, key );
			if ( undefined === value ) { break; }
		}

		// No rows left removes it.
		store.put( group, path, value );
		this.touchedLists.add( list );

		return group;
	}

	/**
	 * The list an input belongs to, declared here if its markup did not.
	 *
	 * Older markup (a field cache, an add-on) has no [data-ctc-list]. Saved input by input,
	 * one edited row would replace the whole list, so the list is declared on the smallest
	 * element holding every input under that path. A `name[]` input at the list path itself
	 * is read whole (collectInputs()).
	 *
	 * @param {HTMLElement} input
	 * @returns {HTMLElement|null} The list's container; null for a plain field.
	 */
	listOf ( input ) {
		const declared = owningList( input );
		if ( declared || ! this.form || input.dataset.ctcNoTrack ) { return declared; }

		const [ group, ...keys ] = keysOf( input.name );
		const path = ( this.app.store?.listsOf( group ) || [] )
			.filter( ( list ) => list.length < keys.length &&
				list.every( ( key, i ) => '*' === key || key === itemAt( keys, i ) ) )
			.sort( ( one, other ) => one.length - other.length )
			.shift();
		if ( ! path ) { return null; }

		const name = group + keys.slice( 0, path.length )
			.map( ( key ) => `[${ key }]` )
			.join( '' );
		const rows = Array.from( this.form.querySelectorAll( '[name]' ) )
			.filter( ( el ) => ( el.getAttribute( 'name' ) || '' ).startsWith( `${ name }[` ) );

		let box = input.parentElement;
		while ( box && box !== this.form && ! rows.every( ( el ) => box.contains( el ) ) ) {
			box = box.parentElement;
		}
		if ( ! box ) { return null; }

		log( 'Settings', `Undeclared list ${ name }: declared on its container` );
		box.dataset.ctcList = name;

		return box;
	}

	/**
	 * A row was added to, removed from or moved in a container — by a
	 * repeater (RepeaterManager), or by an add-on that emits `list:changed`.
	 *
	 * Writes, whole, the declared list the container is in (or the lists
	 * directly in it), and the `name[]` order lists of its own rows that no
	 * declared list owns. Rows nested inside a row are that row's business.
	 *
	 * @param {HTMLElement} container The container the row belongs to.
	 */
	listChanged ( container ) {
		if ( ! container?.closest ) { return; }

		// A list here that its markup never declared is declared first (listOf()).
		container.querySelectorAll( '[name]' )
			.forEach( ( input ) => this.listOf( input ) );

		const store = this.app.store;
		const outer = container.closest( '[data-ctc-list]' );
		const scope = outer || container;

		const inBox = Array.from( container.querySelectorAll( '[data-ctc-list]' ) )
			.filter( ( list ) => {
				const depth = depthUnder( container, list );
				return 0 === depth.rows && 0 === depth.lists;
			} );
		const lists = outer ? [ outer ] : inBox;

		const groups = new Set();
		lists.forEach( ( list ) => {
			const group = this.syncList( list );
			if ( group ) { groups.add( group ); }
		} );

		const orderInputs = Array.from( scope.querySelectorAll( '[name$="[]"]' ) )
			.filter( ( input ) => {
				if ( input.dataset.ctcNoTrack || owningList( input ) ) { return false; }
				const depth = depthUnder( scope, input );
				return 0 === depth.lists && depth.rows <= 1;
			} );

		if ( orderInputs.length && store ) {
			orderInputs.forEach( ( input ) => {
				this.edited.add( input );
				groups.add( keysOf( input.name )[ 0 ] );
			} );
			this.syncDrafts();
		}

		groups.forEach( ( group ) => store?.notify( group ) );
	}

	/**
	 * Follow a change: light the save button and schedule auto-save.
	 */
	noteChange () {
		if ( this.saveButton ) {
			this.saveButton.classList.toggle( 'has-unsaved-changes', this.isDirty() );
			this.updateSaveHint();
		}

		// Trigger auto-save after delay
		const autoSaveToggle = document.getElementById( 'auto-save-toggle' );
		if ( autoSaveToggle && autoSaveToggle.checked ) {
			clearTimeout( this.autoSaveTimeout );
			this.autoSaveTimeout = setTimeout( () => this.performAutoSave(), 2000 );
		}
	}

	initEventListeners () {

		// Form Change Listener
		this.form.addEventListener( 'change', ( event ) => {
			this.handleAutoSaveToggle( event );
			this.markChanged( event.target );
		} );

		// Form Input Listener
		this.form.addEventListener( 'input', ( event ) => {
			this.markChanged( event.target );
		} );

		// Enter to Save Listener
		this.form.addEventListener( 'keydown', ( event ) => this.handleEnterKeySave( event ) );

		// Cmd/Ctrl+S to save. On the document, not the form, so it works with
		// focus anywhere on the page (sidebar, header, preview panel).
		document.addEventListener( 'keydown', ( event ) => this.handleSaveShortcut( event ) );

		// Save Button Listener
		this.saveButton.addEventListener( 'click', () => this.handleSaveClick() );

		// Warn before leaving if there are unsaved changes
		window.addEventListener( 'beforeunload', ( event ) => this.handleBeforeUnload( event ) );

		this.updateSaveHint();
	}

	/**
	 * Cmd/Ctrl+S → save the settings instead of the browser's "Save page as…".
	 *
	 * The reflex is universal in editors and admin panels, and the dialog it
	 * otherwise opens lands on top of a form with unsaved changes.
	 *
	 * @param {KeyboardEvent} event
	 */
	handleSaveShortcut ( event ) {
		if ( 's' !== ( event.key || '' ).toLowerCase() ) { return; }

		// Shift/Alt variants are the browser's own ("Save as", screenshot) — leave them.
		if ( ! ( event.metaKey || event.ctrlKey ) || event.shiftKey || event.altKey ) { return; }

		event.preventDefault();
		if ( this.saveButton && ! this.saveButton.disabled ) {
			this.saveButton.click();
		}
	}

	/**
	 * Keep the save button's tooltip describing the button's actual state.
	 *
	 * It carries two things nothing else on the page says: what the amber
	 * "unsaved changes" tint means, and that the keyboard shortcut exists.
	 */
	updateSaveHint () {
		if ( ! this.saveButton ) { return; }

		const state = this.isDirty() ? 'Unsaved changes' : 'No unsaved changes';

		this.saveButton.title = `${state} · ${this.saveShortcutLabel}`;
	}

	/**
	 * Swap the save button between its three states.
	 *
	 * Only classes — the states themselves are stacked in one grid cell and
	 * shown/hidden by buttons.css, which keeps the button one width and lets
	 * the responsive icon-only rules apply to every state equally.
	 *
	 * @param {HTMLElement|null} saveBtn
	 * @param {'default'|'loading'|'saved'} state
	 */
	setSaveButtonState ( saveBtn, state ) {
		if ( ! saveBtn ) { return; }

		saveBtn.classList.toggle( 'is-loading', 'loading' === state );
		saveBtn.classList.toggle( 'is-saved', 'saved' === state );
	}

	/**
	 * Warn user if they try to leave the page with unsaved changes.
	 * @param {Event} event
	 */
	handleBeforeUnload ( event ) {
		if ( this.isDirty() ) {
			event.preventDefault();
			event.returnValue = '';
		}
	}

	/**
	 * Handle Auto Save Toggle Change
	 * @param {Event} event
	 */
	handleAutoSaveToggle ( event ) {
		if ( event.target && event.target.id === 'auto-save-toggle' ) {
			event.stopPropagation();
			const toggle = event.target;
			this.isAutoSaveEnabled = toggle.checked;

			clearTimeout( this.autoSaveTimeout );
			this.autoSaveTimeout = setTimeout( () => this.performAutoSave( true ), 500 );
		}
	}

	/**
	 * Handle Enter key to save
	 * @param {KeyboardEvent} event
	 */
	handleEnterKeySave ( event ) {
		if ( event.key === 'Enter' && ! event.shiftKey ) {
			const tagName = event.target.tagName.toLowerCase();
			if ( tagName !== 'textarea' &&
					tagName !== 'button' &&
					! event.target.closest( '.ctc-enterkey-newline' ) ) {
				event.preventDefault();
				if ( this.saveButton ) { this.saveButton.click(); }
			}
		}
	}

	/**
	 * Handle Save Button Click
	 */
	async handleSaveClick () {
		if ( ! await this.validateForm( this.form ) ) {
			return;
		}
		const payload = this.collectChanges( this.form );
		if ( ! this.hasChanges( payload ) ) {
			this.app.events?.emit( 'ht_ctc_show_toast', {
				title: 'No Changes',
				description: 'There are no changes to save.',
				iconClass: 'dashicons dashicons-info',
				iconColor: 'blue',
			} );
			if ( ! this.isSaving ) { this.edited.clear(); }
			if ( this.saveButton ) {
				this.saveButton.classList.remove( 'has-unsaved-changes' );
			}
			this.updateSaveHint();
			return;
		}

		await this.save( payload, this.saveButton, this.form );
	}

	/**
	 * Record an edit to an input: its value goes to the store's draft, and
	 * the save button and auto-save follow.
	 * @param {HTMLElement} input
	 */
	markChanged ( input ) {
		if ( input.name || input.dataset.name ) {

			// Skip inputs explicitly tagged as UI-only (e.g. the visible intl phone widget).
			if ( input.dataset.ctcNoTrack ) { return; }

			const store = this.app.store;
			const group = ( input.name || input.dataset.name || '' ).split( '[' )[ 0 ];

			// An input a declared list owns is saved with its list, whole,
			// from its rows — never marked one by one.
			const list = this.listOf( input );
			if ( list && store ) {
				if ( this.syncList( list ) ) { store.notify( group ); }
				return;
			}

			this.edited.add( input );

			// The store's listeners — this manager's noteChange() among them —
			// hear about it from here.
			if ( store ) {
				this.syncDrafts();
				store.notify( group );
			}
		}
	}

	/**
	 * Validate a form's validity.
	 * @param {HTMLFormElement} form
	 * @param {boolean} silent If true, only checks validity without showing tooltips or toasts.
	 * @returns {boolean}
	 */
	async validateForm ( form, silent = false ) {
		if ( ! form ) { return true; }

		if ( silent ) {
			return typeof form.checkValidity === 'function' ? form.checkValidity() : true;
		}

		if ( typeof form.reportValidity === 'function' && ! form.reportValidity() ) {
			const firstInvalid = form.querySelector( ':invalid' );
			if ( firstInvalid ) {
				const labelEl = form.querySelector( `label[for="${firstInvalid.id}"]` );
				const labelText = labelEl ? labelEl.textContent.trim() : firstInvalid.name || 'Field';
				this.app.events?.emit( 'ht_ctc_show_toast', {
					title: 'Validation Error',
					description: `${labelText}: ${firstInvalid.validationMessage}`,
					iconClass: 'dashicons dashicons-warning',
					iconColor: 'red',
				} );

				const panel = firstInvalid.closest( '.settings-panel' );
				if ( panel && panel.id ) {
					await Interface.activateTab( panel.id, true );
				}

				if ( firstInvalid.id ) {
					Interface.scrollToElement( firstInvalid.id );
				}
				firstInvalid.focus();
			}
			return false;
		}
		return true;
	}

	/**
	 * Save without a button press: the debounced auto-save, and the trailing
	 * flush after a save that had requests queued behind it.
	 *
	 * @param {boolean} force Run even when the auto-save toggle is off.
	 */
	async performAutoSave ( force = false ) {
		const autoSaveToggle = document.getElementById( 'auto-save-toggle' );
		const isEnabled = autoSaveToggle ? autoSaveToggle.checked : false;

		if ( ! isEnabled && ! force ) {
			log( 'Settings', 'Auto-save skipped (disabled and not forced).' );
			return;
		}
		if ( ! await this.validateForm( this.form, true ) ) {
			// Skip auto-saving if the form is invalid. Checking silently avoids showing disruptive alerts while typing.
			log( 'Settings', 'Auto-save skipped due to form validation error.' );
			return;
		}

		const payload = this.collectChanges( this.form );
		if ( ! this.hasChanges( payload ) ) { return; }

		await this.save( payload, null, this.form );
	}

	/**
	 * Whether a collected payload contains anything to send.
	 * @param {Object} payload { group: patch }.
	 * @returns {boolean}
	 */
	hasChanges ( payload ) {
		return Object.keys( payload ).length > 0;
	}

	/**
	 * Collect the save payload: bring the drafts up to date with the page,
	 * then ask the store for what differs from the saved values.
	 *
	 * @returns {Object} { group: patch }.
	 */
	collectChanges () {
		const store = this.app.store;
		if ( ! store ) { return {}; }

		this.syncDrafts();
		return store.pending();
	}

	/**
	 * Read inputs into one patch per option group, for SettingsStore.patch():
	 * { group: { key: value, unticked_key: null, parent: { child: value } } }.
	 *
	 * @param {Iterable<HTMLElement>} inputs Inputs to read, in document order.
	 * @returns {Object} { group: patch }.
	 */
	collectInputs ( inputs ) {
		const changedInputs = Array.from( inputs || [] );
		const settings = {};
		const processedNames = new Set();
		const { setNestedValue } = this.app.utils;

		/**
		 * Delete a field's key: name="group[parent][child]" → null at that path.
		 * @param {string} name
		 */
		const addDeletion = ( name ) => {
			const keys = name.match( /[^[\]]+/g );
			if ( ! keys || keys.length < 2 ) { return; } // Can't remove a whole option group.
			setNestedValue( settings, keys, null );
		};

		changedInputs.forEach( input => {
			const name = input.name;

			if ( ! name ) { return; }

			// A declared list is written to its draft whole (syncList), never
			// from single inputs: one row on its own would replace the list.
			if ( owningList( input ) ) { return; }

			// Handle array fields (name ends with [])
			if ( name.endsWith( '[]' ) ) {
				const baseName = name.slice( 0, -2 );
				const keys = baseName.match( /[^[\]]+/g );
				let current = settings;

				if ( keys && keys.length > 1 ) {
					// Complex nested array: group[sub][]
					keys.forEach( ( key, i ) => {
						if ( i === keys.length - 1 ) {
							// if ( ! current[ key ] ) { current[ key ] = []; }
							if ( ! getSafeProperty( current, key ) ) {
								setSafeProperty( current, key, [] );
							}

							// current = current[ key ];
							current = getSafeProperty( current, key );
						} else {
							// if ( ! current[ key ] ) { current[ key ] = {}; }
							if ( ! getSafeProperty( current, key ) ) {
								setSafeProperty( current, key, {} );
							}

							// current = current[ key ];
							current = getSafeProperty( current, key );
						}
					} );
				} else {
					// Simple array: tags[]
					// if ( ! settings[ baseName ] ) { settings[ baseName ] = []; }
					if ( ! getSafeProperty( settings, baseName ) ) {
						setSafeProperty( settings, baseName, [] );
					}

					// current = settings[ baseName ];
					current = getSafeProperty( settings, baseName );
				}

				// Don't push value if it's a checkbox and it's unchecked
				if ( input.type === 'checkbox' && ! input.checked ) { return; }

				// Prevent empty hidden fallback inputs from inserting blank array items
				if ( input.type === 'hidden' && input.value === '' ) { return; }

				current.push( input.value );
				return;
			}

			// Skip if already processed this name
			if ( processedNames.has( name ) ) { return; }

			// Handle different input types
			let value;
			if ( input.type === 'radio' ) {
				if ( ! input.checked ) { return; }
				value = input.value;

			} else if ( input.type === 'checkbox' ) {
				// Ticked: its value (default '1'). Unticked: the key is deleted,
				// so isset() checks in PHP fail correctly.
				if ( ! input.checked ) {
					processedNames.add( name );
					addDeletion( name );
					return;
				}
				value = input.value || '1';
			} else {
				value = input.value;
			}

			processedNames.add( name );

			// Reconstruct nested object structure from name="group[sub][val]"
			const keys = name.match( /[^[\]]+/g );
			if ( keys && keys.length ) {

				// CRITICAL FIX: Prevent empty hidden fallback inputs from wiping out arrays
				// Example: <input type="hidden" name="group[params]" value="">  (Fallback)
				//          <input name="group[params][]" value="param1">        (Array Item)
				if ( input.type === 'hidden' && value === '' ) {
					let temp = settings;
					for ( const key of keys ) {
						// eslint-disable-next-line security/detect-object-injection -- Accessing nested property during form data collection
						temp = temp ? temp[ key ] : undefined;
					}
					if ( Array.isArray( temp ) ) {
						return; // we have an array, skip overwriting with ''
					}
				}

				setNestedValue( settings, keys, value );
			} else {
				// settings[ name ] = value;
				setSafeProperty( settings, name, value );
			}
		} );

		return settings;
	}

	/**
	 * A compact value/state signature for a form control, used to detect whether
	 * a field was re-edited between collection and save success. Checkbox/radio
	 * carry their checked state since their .value alone doesn't reflect it.
	 * @param {HTMLElement} el
	 * @returns {string}
	 */
	fieldSignature ( el ) {
		if ( ! el ) { return ''; }
		if ( el.type === 'checkbox' || el.type === 'radio' ) {
			return `${el.checked ? 1 : 0}|${el.value}`;
		}
		return String( el.value );
	}

	/**
	 * Save changed data to the REST API.
	 * @param {Object} payload { group: patch }, from collectChanges().
	 * @param {HTMLElement|null} saveBtn
	 * @param {HTMLFormElement} settingsForm
	 */
	async save ( payload, saveBtn, settingsForm ) {
		// One save at a time: overlapping POSTs overwrite each other on the server.
		// A save asked for meanwhile is queued, and one trailing save covers them all.
		if ( this.isSaving ) {
			this.pendingSave = true;
			log( 'Settings', 'Save already in progress; queued a trailing save.' );
			return;
		}
		this.isSaving = true;

		// The inputs edited for THIS payload, each with the value it had when
		// sent (synchronously, before the await — so it matches what
		// collectChanges() just saw). The set is then emptied: from here it
		// holds only what is edited while the request is out.
		const submittedFields = Array.from( this.edited )
			.filter( ( el ) => el.isConnected )
			.map( el => ( { el, signature: this.fieldSignature( el ) } ) );
		this.edited.clear();

		// The drafts this payload was computed from, taken in the same tick.
		// adopt() uses it to tell what was sent from what was edited since.
		const sentDrafts = this.app.store?.snapshot();

		// From here the set holds only the lists changed after this payload.
		// A copy is kept: a refused save (409) puts them back.
		const submittedLists = new Set( this.touchedLists );
		this.touchedLists.clear();

		// Whether to land on the "Saved" confirmation rather than straight back
		// to default — set only on the success path below.
		let didSave = false;

		// A "Saved" badge still counting down from a previous save must not
		// outlive this one and reset the button while it says "Saving…".
		clearTimeout( this.savedStateTimeout );

		try {
			if ( saveBtn ) {
				saveBtn.disabled = true;
				this.setSaveButtonState( saveBtn, 'loading' );
			}

			// null when the save was refused; sendSave() has answered that.
			const result = await this.sendSave(
				payload,
				settingsForm,
				submittedFields,
				submittedLists,
				sentDrafts,
			);

			if ( result ) {
				this.applySaved( result, sentDrafts, settingsForm, submittedFields );
				didSave = true;
			}
		} finally {
			// Release the lock as soon as the request settles (the button delay
			// below is purely cosmetic and must not hold the lock open).
			this.isSaving = false;

			if ( saveBtn ) {
				// Artificial delay for better UX (so user sees "Saving..." even if fast)
				setTimeout( () => {
					saveBtn.disabled = false;

					if ( ! didSave ) {
						this.setSaveButtonState( saveBtn, 'default' );
						return;
					}

					// Confirm in place, where the click happened. The toast says the
					// same thing in the opposite corner, which is easy to miss when
					// you are looking at the button you just pressed.
					this.setSaveButtonState( saveBtn, 'saved' );
					this.savedStateTimeout = setTimeout(
						() => this.setSaveButtonState( saveBtn, 'default' ),
						1600,
					);
				}, 500 );
			}

			// Flush a single trailing save for any request that arrived mid-flight.
			// force=true so a queued manual save still runs even if auto-save is off;
			// performAutoSave re-collects fresh changes and no-ops when there are none.
			if ( this.pendingSave ) {
				this.pendingSave = false;
				this.performAutoSave( true );
			}
		}
	}

	/**
	 * Send a save. A refusal is answered here: a 409 rebases the page onto
	 * what is stored now (rebase()), anything else — an HTTP error, a network
	 * failure, `success: false` — is reported as a failed save.
	 *
	 * A partly failed save (500 `save_failed`) still stored some groups: the
	 * store takes those as saved, or the next save would be a false 409.
	 *
	 * @param {Object} payload { group: patch }, from collectChanges().
	 * @param {HTMLFormElement} settingsForm
	 * @param {Array<{el: HTMLElement, signature: string}>} submittedFields Inputs this save sent.
	 * @param {Set<HTMLElement>} submittedLists Lists this save sent.
	 * @param {Map<string, Object>} [sentDrafts] store.snapshot() taken when the save was sent.
	 * @returns {Promise<Object|null>} The save response, or null when nothing was saved.
	 */
	async sendSave ( payload, settingsForm, submittedFields, submittedLists, sentDrafts = null ) {
		try {
			const api = this.app.getApi();

			// `base`: the revision each group was loaded or last saved at. The
			// server refuses a group stored differently since (409).
			const body = {
				patch: payload,
				base: this.app.store?.revisionsOf( Object.keys( payload ) ) ?? {},
			};

			const result = await api.request( api.getEndpoints().SAVE, {
				method: 'POST',
				body,
			} );

			if ( ! result.success ) {
				throw new Error( result.message || 'Unknown error' );
			}
			return result;
		} catch ( error ) {
			const conflict = ( 409 === error?.status ) ? error.body?.data : null;

			if ( conflict?.settings ) {
				this.rebase( conflict, settingsForm, submittedFields, submittedLists );
			} else {
				const partial = ( 'save_failed' === error?.body?.code ) ? error.body?.data : null;

				// PHP sends no stored groups as [] — nothing to take.
				if ( partial?.settings && Object.keys( partial.settings ).length ) {
					this.app.store?.adopt( partial.settings, sentDrafts, partial.revisions );
				}

				console.error( 'Save error:', error );
				this.app.events?.emit( 'settings:error', error );
			}
			return null;
		}
	}

	/**
	 * Bring the store and the page up to date from a save the server has
	 * stored: its values become the saved state, except where the user has
	 * edited since the request went out.
	 *
	 * @param {Object} result The save response: { settings, revisions, rejected }.
	 * @param {Object} sentDrafts The drafts the payload was computed from (store.snapshot()).
	 * @param {HTMLFormElement} settingsForm
	 * @param {Array<{el: HTMLElement, signature: string}>} submittedFields Inputs this save sent.
	 */
	applySaved ( result, sentDrafts, settingsForm, submittedFields ) {
		// New baseline first, so 'settings:saved' listeners read the saved state.
		if ( result.settings ) {
			this.app.store?.adopt( result.settings, sentDrafts, result.revisions );
		}

		// A refused edit is gone from store and form: say so, not a plain success.
		const rejected = rejectedNames( result.rejected );
		if ( rejected.length ) {
			console.warn( 'CTC: the save refused these settings (no place for them in the schema, the wrong kind of value, or a value not on its list):', result.rejected );
		}

		// UIManager puts `summary` and `rejectedLabels` in the toast.
		this.app.events?.emit( 'settings:saved', {
			settings: result.settings,
			summary: this.saveSummary( submittedFields ),
			rejected,
			rejectedLabels: this.labelsFor( rejected ),
		} );

		// If any saved field controls how other tabs render, drop their stale
		// caches so the change reflects without a manual "Force Refresh".
		this.invalidateDependentCaches( submittedFields );

		// Inputs re-edited while the request was out: the response is older, skip them.
		const reEdited = new Set( submittedFields
			.filter( ( { el, signature } ) => this.fieldSignature( el ) !== signature )
			.map( ( { el } ) => el ) );
		this.edited.forEach( ( el ) => reEdited.add( el ) );

		// Same for a list changed in flight: its draft is newer too.
		this.touchedLists.forEach( ( list ) => {
			list.querySelectorAll( '[name]' )
				.forEach( ( el ) => reEdited.add( el ) );
		} );

		// Update form with sanitized values from server
		if ( result.settings ) {
			this.writeBack( settingsForm, result.settings, reEdited );
		}

		// Only clear the "unsaved changes" indicator if nothing remains dirty —
		// a field re-edited mid-flight (above) should keep the button lit.
		if ( this.saveButton && ! this.isDirty() ) {
			this.saveButton.classList.remove( 'has-unsaved-changes' );
		}

		this.updateSaveHint();
	}

	/**
	 * Human-readable summary of a save for the success toast, e.g.
	 * "Updated: Call to Action, Desktop Style +2 more". Labels come from each
	 * field's .form-group wrapper; fields without one fall back to the last
	 * key of their input name (prettified). Returns '' when nothing resolves,
	 * so the toast keeps its generic line.
	 *
	 * @param {Array<{el: HTMLElement}>} submittedFields Fields sent in this save.
	 * @returns {string}
	 */
	saveSummary ( submittedFields ) {
		const labels = [];
		const seen = new Set();

		submittedFields.forEach( ( { el } ) => {
			const label = this.fieldLabel( el, el.name );

			if ( label !== '' && ! seen.has( label ) ) {
				seen.add( label );
				labels.push( label );
			}
		} );

		if ( labels.length === 0 ) { return ''; }

		const shown = labels.slice( 0, 3 )
			.join( ', ' );
		const more = labels.length - 3;
		return ( more > 0 ) ? `Updated: ${shown} +${more} more` : `Updated: ${shown}`;
	}

	/**
	 * A field's label as the user sees it: its form group's <label>, or,
	 * when there is none, the last key of its name made readable
	 * (ht_ctc_chat_options[r_nums][] → "R nums").
	 *
	 * @param {HTMLElement|null} el   The input, if it is on the page.
	 * @param {string}           name Its name attribute.
	 * @returns {string}
	 */
	fieldLabel ( el, name ) {
		const label = el?.closest( '.form-group' )
			?.querySelector( 'label' )
			?.textContent.trim()
			.replace( /\s+/g, ' ' ) || '';

		if ( label !== '' || typeof name !== 'string' ) { return label; }

		const keys = [ ...name.matchAll( /\[([^\]]+)\]/g ) ]
			.map( ( match ) => match[ 1 ] );
		const last = ( keys[ keys.length - 1 ] || name ).replace( /[_-]+/g, ' ' )
			.trim();

		return last.charAt( 0 )
			.toUpperCase() + last.slice( 1 );
	}

	/**
	 * Input names as labels, each once (a refused list row and its fields
	 * share a label).
	 *
	 * @param {string[]} names
	 * @returns {string[]}
	 */
	labelsFor ( names ) {
		const inputOf = ( name ) => this.form?.querySelector( nameSelector( name ) );
		const labels = names.map( ( name ) => this.fieldLabel( inputOf( name ), name ) )
			.filter( Boolean );

		return [ ...new Set( labels ) ];
	}

	/**
	 * A 409: the groups were stored differently since this page read them,
	 * and nothing was saved. Take what is stored now as saved, keep every edit
	 * on top (unsaved), show the newer values in untouched inputs, and say so.
	 * Rows another save added are not drawn until a reload (the toast's Reload).
	 *
	 * @param {Object} conflict { conflicts, settings, revisions } from the 409.
	 * @param {HTMLFormElement} settingsForm
	 * @param {Array<{el: HTMLElement}>} submittedFields Inputs this save sent.
	 * @param {Set<HTMLElement>} submittedLists Lists this save sent.
	 */
	rebase ( conflict, settingsForm, submittedFields, submittedLists ) {
		log( 'Settings', 'Save refused: stored differently since this page loaded', conflict.conflicts );

		this.app.store?.adopt( conflict.settings, null, conflict.revisions );

		// What was sent is still unsaved: it is an edit again.
		submittedFields.forEach( ( { el } ) => this.edited.add( el ) );
		submittedLists.forEach( ( list ) => this.touchedLists.add( list ) );

		const keep = new Set( this.edited );
		this.touchedLists.forEach( ( list ) => {
			list.querySelectorAll( '[name]' )
				.forEach( ( el ) => keep.add( el ) );
		} );

		if ( settingsForm ) {
			this.writeBack( settingsForm, conflict.settings, keep );
		}

		this.saveButton?.classList.add( 'has-unsaved-changes' );
		this.updateSaveHint();

		this.app.events?.emit( 'settings:rebased', { settings: conflict.settings, groups: conflict.conflicts } );
		this.app.events?.emit( 'ht_ctc_show_toast', {
			title: 'Changed somewhere else — not saved',
			description: 'These settings were saved in another tab or by another admin after this page loaded. Your edits are kept on top of theirs: check them, then save again.',
			iconClass: 'dashicons dashicons-warning',
			variant: 'error',
			duration: 15000,
			action: { text: 'Reload page', url: window.location.href, target: '_self' },
		} );
	}

	/**
	 * Invalidate cached field data for groups that depend on a just-saved setting.
	 *
	 * Looks at the fields included in this save; for any listed in
	 * CACHE_INVALIDATION_MAP, clears the mapped groups' caches and forces any
	 * already-rendered (but not currently visible) panels to re-render on their
	 * next visit — so the dependent tabs pick up the change automatically.
	 *
	 * @param {Array<{el: HTMLElement}>} submittedFields Fields sent in this save.
	 */
	invalidateDependentCaches ( submittedFields ) {
		const groups = new Set();

		submittedFields.forEach( ( { el } ) => {
			const mapped = el && el.id ? CACHE_INVALIDATION_MAP.get( el.id ) : null;
			if ( Array.isArray( mapped ) ) {
				mapped.forEach( group => groups.add( group ) );
			}
		} );

		if ( groups.size === 0 ) { return; }

		const groupList = Array.from( groups );
		log( 'Settings', 'Invalidating dependent field caches', groupList );

		// Drop cached field HTML (localStorage + preloaded window copy).
		if ( typeof this.app.clearFieldsCache === 'function' ) {
			this.app.clearFieldsCache( groupList );
		}

		// Reset already-loaded panels (except the active one, to avoid blanking the
		// current view) so a later tab switch re-fetches the fresh fields.
		groupList.forEach( group => {
			const panel = document.querySelector( `.settings-panel[data-group="${group}"]` );
			if ( panel && ! panel.classList.contains( 'active' ) && panel.dataset.loaded === 'true' ) {
				panel.dataset.loaded = 'false';
				const container = panel.querySelector( '.fields-container' );
				if ( container ) { container.innerHTML = ''; }
			}
		} );
	}

	/**
	 * Show the server's values in the form, then let what derives from them
	 * follow: updateFormValues() fires no `change`, so data-watch sections and
	 * grid highlights would keep the old state.
	 *
	 * @param {HTMLFormElement} form
	 * @param {Object} settings { group: value } from the server.
	 * @param {Set<HTMLElement>} skip Inputs holding a newer edit.
	 */
	writeBack ( form, settings, skip ) {
		this.updateFormValues( form, settings, '', skip );
		document.dispatchEvent( new CustomEvent( 'ctc:conditions:refresh' ) );
	}

	/**
	 * Recursively update form inputs with data from the server.
	 * Matches inputs by name attribute using bracket notation.
	 *
	 * @param {HTMLFormElement} form
	 * @param {Object} data
	 * @param {string} prefix
	 * @param {Set<HTMLElement>|null} skip Inputs re-edited since the save was
	 *   collected; the server value is older than what the user is looking at,
	 *   so these are left untouched (and keep their dirty flag).
	 */
	updateFormValues ( form, data, prefix = '', skip = null ) {
		for ( const [ key, value ] of Object.entries( data ) ) {
			const name = prefix ? `${prefix}[${key}]` : key;

			if ( value !== null && typeof value === 'object' ) {
				this.updateFormValues( form, value, name, skip );
			} else {
				const input = form.querySelector( nameSelector( name ) );

				if ( input && ! skip?.has( input ) ) {
					const newValue = value === null ? '' : String( value );

					if ( input.type === 'checkbox' ) {
						const isChecked = newValue !== '' && newValue !== '0' && newValue !== 'false';
						if ( input.checked !== isChecked ) {
							input.checked = isChecked;
						}
					} else if ( input.type === 'radio' ) {
						const radioGroup = form.querySelectorAll( nameSelector( name ) );
						radioGroup.forEach( radio => {
							if ( skip?.has( radio ) ) { return; }
							const shouldBeChecked = String( radio.value ) === newValue;
							if ( radio.checked !== shouldBeChecked ) {
								radio.checked = shouldBeChecked;
							}
						} );
					} else if ( input.type !== 'file' && input.type !== 'submit' && input.tagName !== 'BUTTON' ) {
						// All other fields. Skip file inputs, submit buttons, and other non-value fields (e.g., buttons) since they don't have a meaningful value to update.
						let targetValue = newValue;

						if ( input.type === 'time' ) {
							// Native time inputs only accept strict HH:mm format.
							const cleanVal = newValue.replace( /\s+/g, '' );
							const match = cleanVal.match( /^(\d{1,2}):(\d{2})$/ );
							if ( match ) {
								targetValue = `${match[ 1 ].padStart( 2, '0' )}:${match[ 2 ]}`;
							}
						}

						if ( input.value !== targetValue ) {
							input.value = decodeHTML( targetValue );

							// For intl input: update the visible field alongside the hidden one.
							if ( input.classList.contains( 'intl_number_hidden' ) ) {
								const container = input.closest( '.ctc_intl_container' );
								if ( container ) {
									const sibling = container.querySelector( '.intl_number' );
									if ( sibling ) {
										// The intl-tel-input instance is stashed on the element by
										// PhoneInput.js (no global — the library is an ES module).
										const instance = sibling._ctcIti;
										if ( instance ) {
											const formattedValue = targetValue && ! targetValue.startsWith( '+' ) ? `+${targetValue}` : targetValue;
											delete sibling.dataset.userInteracted;
											instance.setNumber( formattedValue );
											sibling.dataset.userInteracted = 'true'; // Add "userInteracted" flag here or remove from PhoneInput.js [ 'focus', 'click', 'keydown' ] once: true
										} else {
											sibling.value = targetValue;
										}
									}
								}
							}

							// Update custom editor if mounted on this textarea.
							if ( input._ctcEditorInstance ) {
								safeRun( () => {
									input._ctcEditorInstance.setValue( decodeHTML( targetValue ) );
								}, 'updateFormValues' );
							} else if ( typeof tinyMCE !== 'undefined' ) {
								// Update TinyMCE editor if instance exists.
								const editor = tinyMCE.get( input.id );
								if ( editor ) {
									safeRun( () => {
										input.dataset.ctcSyncingFromServer = 'true';
										editor.setContent( decodeHTML( targetValue ) );
										setTimeout( () => {
											delete input.dataset.ctcSyncingFromServer;
										}, 0 );
									}, 'updateFormValues' );
								}
							}

						}
					}
				}
			}
		}
	}

}
