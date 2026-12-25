import { getSafeProperty, setSafeProperty } from '../core/Utils.js';
import { addGaParam, addPixelParam, addGtmParam } from '../components/sections/AnalyticsSections.js';
import { addWebhookParam } from '../components/sections/WebhooksSection.js';

/**
 * RepeaterManager: add/remove for every dynamic list (analytics params, webhooks, agents…).
 *
 * Buttons:
 *   .ctc_repeater_add_button / .ctc-remove-button  ← which flow runs
 *   data-callback="<registered-id>"                ← callback to invoke
 *   data-callback-container="<selector>"           ← its container
 *
 * Both flows emit `list:changed`; SettingsManager then saves the whole list from the page.
 */
export default class RepeaterManager {

	static init ( app ) {
		this.app       = app;
		this.repeaters = this.repeaters || {};

		// this.repeaters = {};

		// this.initialized = false;

		this.registerDefaults();

		// Start global event listeners (Click delegation)
		if ( ! this.initialized ) {
			this.bindEvents();
			this.initialized = true;
		}
	}

	static register ( id, callback ) {
		// this.repeaters[ id ] = callback;
		setSafeProperty( this.repeaters, id, callback );
	}

	static registerDefaults () {
		this.register( 'ga', addGaParam );
		this.register( 'pixel', addPixelParam );
		this.register( 'gtm', addGtmParam );
		this.register( 'hook_v', addWebhookParam );

		// Forms tab: 'forms' = the Add Form button, 'form_field' = a field
		// palette button inside a form card.
	}

	// ─── Private helpers ────────────────────────────────────────────────────────

	/**
	 * Resolve the callback container from a button.
	 * Falls back to `fallback` (typically row.parentNode) when no selector is set.
	 * @param {HTMLElement} button
	 * @param {HTMLElement} [fallback]
	 * @returns {HTMLElement|null}
	 */
	static _resolveContainer ( button, fallback = null ) {
		const selector = button.dataset.callbackContainer;
		if ( selector ) {
			return button.closest( selector ) || document.querySelector( selector );
		}
		return fallback;
	}

	// ─── Event binding ──────────────────────────────────────────────────────────

	static bindEvents () {
		const addBtnClass    = 'ctc_repeater_add_button';
		const removeBtnClass = 'ctc-remove-button';

		// Global Click Delegation for Add/Remove Items
		document.addEventListener( 'click', ( event ) => {

			// add button for repeater fields.
			const addButton = event.target.closest( `.${ addBtnClass }` );

			// remove button globally. (common for all sections). get closest row and remove it.
			const removeButton = event.target.closest( `.${ removeBtnClass }` );

			if ( addButton ) {
				event.preventDefault();
				this.addItem( addButton );
			} else if ( removeButton ) {
				event.preventDefault();
				this.removeItem( removeButton );
			}
		} );

		document.addEventListener( 'keydown', ( event ) => {
			if ( event.key !== 'Enter' && event.key !== ' ' ) { return; }

			const addButton    = event.target.closest( `.${ addBtnClass }` );
			const removeButton = event.target.closest( `.${ removeBtnClass }` );
			const target       = addButton || removeButton;

			// If it's a real <button>, the browser already triggers a 'click' event. (on click handled separately)
			// We only need to manually handle non-button elements (like span, div, a).
			if ( ! target || target.tagName === 'BUTTON' ) { return; }

			event.preventDefault();
			if ( addButton )    { this.addItem( addButton ); }
			if ( removeButton ) {
				this.removeItem( removeButton );
			}
		} );
	}

	// ─── Core actions ───────────────────────────────────────────────────────────

	/**
	 * Add flow: call the registered callback, then report the change.
	 * @param {HTMLElement} button
	 */
	static addItem ( button ) {
		const callbackName = button.dataset.callback;

		const callback = getSafeProperty( this.repeaters, callbackName );
		if ( ! callback ) { return; }

		// data-callback-container is required on add buttons — no meaningful fallback.
		const container = this._resolveContainer( button, null );

		callback( { container, button } );

		if ( container ) { this.app?.events?.emit( 'list:changed', container ); }
	}

	/**
	 * Remove flow, for a remove button (.ctc-remove-button): remove its
	 * '.ctc-item' row, call the registered callback if the button names one,
	 * then report the change.
	 *
	 * @param {HTMLElement} button The button element that triggered the removal.
	 */
	static removeItem ( button ) {
		const row = button.closest( '.ctc-item' );
		if ( ! row ) { return; }

		// Resolved before the row goes: the button is inside it.
		const container = this._resolveContainer( button, row.parentNode );

		row.remove();

		const callbackName = button.dataset.callback;
		if ( callbackName ) {
			const removerFn = getSafeProperty( this.repeaters, callbackName );
			if ( typeof removerFn === 'function' ) {
				removerFn( { container, button } );
			}
		}

		if ( container ) { this.app?.events?.emit( 'list:changed', container ); }
	}

}
