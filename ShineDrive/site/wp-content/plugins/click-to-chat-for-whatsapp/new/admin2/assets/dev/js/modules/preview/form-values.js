/**
 * Reads option values for the live preview: from the form, else the current values
 * (the store's, unsaved edits included; else config.initialSettings).
 *
 * Handles nested names (`group[agent_1][title]`), `group[x][]` lists, radios and checkboxes.
 */
import { getNestedValue, getSafeProperty, setSafeProperty, copyData } from '../core/Utils.js';

export default class FormValues {

	/**
	 * @param {HTMLFormElement} form
	 * @param {Object} initialSettings saved option groups (config.initialSettings)
	 * @param {Object} [store]         The settings store (app.store): every
	 *                                 group's current value, unsaved edits
	 *                                 included — also the parts of a group the
	 *                                 form does not show (a tab not rendered).
	 */
	constructor ( form, initialSettings = {}, store = null ) {
		this.form = form;
		this.initialSettings = initialSettings || {};
		this.store = store;
	}

	/**
	 * Current value for option group + key: live form input first (unsaved
	 * edits win), then the saved value.
	 *
	 * @param {string} group Option group (e.g. 'ht_ctc_chat_options').
	 * @param {string} key   Field id.
	 * @returns {string|undefined}
	 */
	get ( group, key ) {
		const inputs = this.form.querySelectorAll( `[name="${group}[${key}]"]` );

		for ( const input of inputs ) {
			if ( input.type === 'radio' ) {
				if ( input.checked ) { return input.value; }
				continue; // unchecked radio — keep looking
			}
			if ( input.type === 'checkbox' ) {
				return input.checked ? ( input.value || '1' ) : '';
			}
			return input.value;
		}

		// No input on the page: the current value, from the store. `group`
		// may be a path into an option ("ht_ctc_chat_options[display]").
		if ( this.store?.get ) {
			const option = String( group )
				.split( '[' )[ 0 ];
			const current = {};
			setSafeProperty( current, option, this.store.get( option ) );
			return getNestedValue( current, group, key );
		}

		return getNestedValue( this.initialSettings, group, key );
	}

	/**
	 * Full option-group object: the current value (the store's, unsaved edits
	 * included) deep-merged with the form values parsed from input names. Needed by templates with nested
	 * structures (multi-agent, greetings form fields).
	 *
	 * @param {string} group Option group name.
	 * @returns {Object}
	 */
	groupValues ( group ) {
		let merged = {};

		// The current value (unsaved edits included), then the page on top.
		const saved = this.store?.get ?
			this.store.get( group ) :
			getSafeProperty( this.initialSettings || {}, group );
		if ( saved && typeof saved === 'object' ) {
			try {
				merged = copyData( saved );
			} catch {
				merged = {};
			}
		}

		const live = {};

		// Filter in JS rather than a `[name^="group["]` CSS selector — the '['
		// in the prefix value is fragile in some selector engines (jsdom).
		const prefix = `${group}[`;
		Array.from( this.form.querySelectorAll( '[name]' ) )
			.filter( ( input ) => String( input.name )
				.startsWith( prefix ) )
			.forEach( ( input ) => {
				if ( input.type === 'radio' && ! input.checked ) { return; }
				let value = input.value;
				if ( input.type === 'checkbox' ) {
					if ( ! input.checked ) { return; }
					value = input.value || '1';
				}

				const isArrayField = input.name.endsWith( '[]' );
				const nameWithoutArray = isArrayField ? input.name.slice( 0, -2 ) : input.name;
				const path = nameWithoutArray.match( /[^[\]]+/g ) || [];
				const keys = path.slice( 1 ); // drop the group segment
				if ( keys.length === 0 && ! isArrayField ) { return; }

				let target = live;
				keys.forEach( ( key, index ) => {
					const isLast = index === keys.length - 1;
					if ( isLast && ! isArrayField ) {
						// target[ key ] = value;
						setSafeProperty( target, key, value );
						return;
					}

					// let next = target[ key ];
					let next = getSafeProperty( target, key );
					if ( ! next || typeof next !== 'object' ) {
						next = ( isLast && isArrayField ) ? [] : {};

						// target[ key ] = next;
						setSafeProperty( target, key, next );
					}
					target = next;
				} );
				if ( isArrayField && Array.isArray( target ) ) {
					target.push( value );
				}
			} );

		// Live values win; arrays are replaced (not merged) so removed
		// repeater rows don't linger.
		const deepMerge = ( target, source ) => {
			Object.keys( source )
				.forEach( ( key ) => {
					// const value = source[ key ];
					const value = getSafeProperty( source, key );

					// const existing = target[ key ];
					const existing = getSafeProperty( target, key );
					if ( value !== null && typeof value === 'object' && ! Array.isArray( value ) &&
						existing !== null && typeof existing === 'object' && ! Array.isArray( existing ) ) {
						deepMerge( existing, value );
					} else {
						// target[ key ] = value;
						setSafeProperty( target, key, value );
					}
				} );
			return target;
		};

		return deepMerge( merged, live );
	}
}
