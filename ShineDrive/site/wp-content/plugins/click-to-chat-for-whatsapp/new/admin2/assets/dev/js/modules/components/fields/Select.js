import { escapeHTML, escapeAttr, applyDataAttributes } from '../../core/Utils.js';
import { createBaseWrapper, appendHelpText } from './BaseField.js';

/**
 * field_type: field_select
 *
 * `options` maps value => label, or value => object when an option carries attributes
 * (e.g. the `data-contextual-id` a contextual trigger reads):
 *
 *   'options' => array(
 *       '1'   => 'Style 1',
 *       '7_1' => array(
 *           'label'      => 'Style 7 Extend',
 *           'attributes' => array( 'data-contextual-id' => 'style_7_1' ),
 *       ),
 *   )
 */
export const renderSelect = ( field, config ) => {
	const { wrapper, value, name, inputClass } = createBaseWrapper( field, config, 'form-group' );

	// eslint-disable-next-line no-unsanitized/property -- Contains static HTML/Safely escaped dynamic values
	wrapper.innerHTML = `
        <label for="${escapeAttr( field.id )}">${escapeHTML( field.label || '' )}</label>
        <div class="select-wrapper">
            <select 
                id="${escapeAttr( field.id )}" 
                name="${escapeAttr( name )}" 
                class="${escapeAttr( inputClass )}"
            ></select>
        </div>
    `;

	const select = wrapper.querySelector( 'select' );

	/*
	 * Options are built as elements rather than markup so their attributes go through
	 * applyDataAttributes(), which allows data-* only — the same gate grid options use.
	 */
	if ( field.options ) {
		for ( const [ key, option ] of Object.entries( field.options ) ) {
			const isDetailed = option && 'object' === typeof option;
			const el = document.createElement( 'option' );

			el.value = key;
			el.textContent = isDetailed ? ( option.label || '' ) : option;

			/*
			 * Mark the option instead of setting select.value: a stored value that matches no
			 * option would leave the select blank, and save back as ''. Both sides are coerced:
			 * PHP sends option keys as strings, stored values may not be.
			 */
			if ( String( value ) === String( key ) ) { el.selected = true; }

			if ( isDetailed ) {
				applyDataAttributes( el, option.attributes );
			}

			select.appendChild( el );
		}
	}

	appendHelpText( wrapper, field );

	return wrapper;
};
