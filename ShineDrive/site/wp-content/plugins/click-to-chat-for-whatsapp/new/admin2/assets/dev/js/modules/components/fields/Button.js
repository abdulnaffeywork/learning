import { escapeHTML, escapeAttr, applyDataAttributes } from '../../core/Utils.js';
import { createBaseWrapper, appendHelpText } from './BaseField.js';

/**
 * Renders a button field (field_type: field_button).
 *
 *   'attributes'        => on the field wrapper (label + button + help text)
 *   'button_attributes' => on the <button> itself
 *
 * Click handlers go in `button_attributes`: on the wrapper, a click on the label or
 * help text would fire them too (Actions.js uses closest()).
 */
export const renderButton = ( field, config ) => {
	const { wrapper, inputClass } = createBaseWrapper( field, config, 'form-group' );

	const buttonClass = inputClass || 'button button-secondary';

	// eslint-disable-next-line no-unsanitized/property -- Contains static HTML/Safely escaped dynamic values
	wrapper.innerHTML = `
        <div class="field-button-wrapper">
            ${field.label ? `<label class="field-label">${escapeHTML( field.label )}</label>` : ''}
            <button 
                type="button" 
                id="${escapeAttr( field.id )}" 
                class="${escapeAttr( buttonClass )}"
            >
                ${escapeHTML( field.button_text || 'Click Here' )}
            </button>
        </div>
    `;

	applyDataAttributes( wrapper.querySelector( 'button' ), field.button_attributes );

	appendHelpText( wrapper, field );

	return wrapper;
};
