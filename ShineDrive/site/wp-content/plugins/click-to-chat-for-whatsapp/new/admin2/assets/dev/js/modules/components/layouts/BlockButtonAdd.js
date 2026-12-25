/**
 * field_type: block_button_add
 */
import { applyConditionalAttributes, escapeHTML, escapeAttr } from '../../core/Utils.js';

/**
 * field_type: block_button_add. With `container_class`, a whole repeater:
 *
 *   div.ctc-repeater-wrapper                       ← class_pr, conditional attrs
 *     div.[container_class] .ctc-repeater-items    ← rows, data-ctc-list (from `list_path`)
 *     button                                       ← add button
 *
 * Without it, only the button (older configs).
 *
 * @param {*} field
 * @returns
 */
export const createBlockButtonAdd = ( field ) => {
	const buttonClass = field.button_class || '';
	const dataCallback = field.data_callback || '';
	const dataCallbackContainer = field.data_callback_container || '';

	if ( field.container_class ) {
		const wrapper = document.createElement( 'div' );
		wrapper.className = 'ctc-repeater-wrapper' + ( field.class_pr ? ` ${field.class_pr}` : '' );
		applyConditionalAttributes( wrapper, field );

		const itemsContainer = document.createElement( 'div' );
		itemsContainer.className = field.container_class + ' ctc-repeater-items';

		// The stored path this list draws ("group[key]"): any change inside it
		// saves the whole list (SettingsManager.syncList).
		if ( field.list_path ) { itemsContainer.dataset.ctcList = field.list_path; }

		const btn = document.createElement( 'button' );
		btn.type = 'button';
		btn.className = ( buttonClass ? `${buttonClass} ` : '' ) + 'ctc-repeater-add-btn ctc_repeater_add_button';

		// RepeaterManager will use these data attributes to handle add button clicks
		btn.dataset.callback = dataCallback;
		btn.dataset.callbackContainer = dataCallbackContainer;

		// eslint-disable-next-line no-unsanitized/property -- Static icon + safely escaped label
		btn.innerHTML = '<span class="dashicons dashicons-plus-alt2"></span><span>' + escapeHTML( field.label || 'Add Parameter' ) + '</span>';

		wrapper.appendChild( itemsContainer );
		wrapper.appendChild( btn );
		return wrapper;
	}

	const btnContainer = document.createElement( 'div' );
	if ( field.class_pr ) { btnContainer.className = field.class_pr; }

	applyConditionalAttributes( btnContainer, field );

	// eslint-disable-next-line no-unsanitized/property -- Contains static HTML/Safely escaped dynamic values
	btnContainer.innerHTML = `
        <button type="button"
            class="${escapeAttr( buttonClass )} ctc-repeater-add-btn ctc_repeater_add_button"
            data-callback="${escapeAttr( dataCallback )}"
            data-callback-container="${escapeAttr( dataCallbackContainer )}"
        ><span class="dashicons dashicons-plus-alt2"></span><span>${escapeHTML( field.label || 'Add Parameter' )}</span></button>
    `;
	return btnContainer;
};
