import { applyConditionalAttributes, escapeHTML } from '../../core/Utils.js';

/**
 * field_type: block_rows
 *
 * One horizontal row. `fields` is 2D: each inner array is a column, stacked vertically.
 *
 *   'fields' => array(
 *       array( field, field ), // column 1
 *       array( field ),        // column 2
 *   )
 *
 * A flat array also works: each item becomes its own column.
 */
export const createBlockRows = ( field, context, renderField ) => {
	const classPr = field.class_pr || '';

	const div = document.createElement( 'div' );
	div.className = `rows-wrapper ${classPr}`;

	applyConditionalAttributes( div, field );
	if ( field.label ) {
		const label = document.createElement( 'label' );
		// eslint-disable-next-line no-unsanitized/property -- Contains static HTML/Safely escaped dynamic values using Utils.escapeHTML
		label.innerHTML = escapeHTML( field.label );
		div.insertBefore( label, div.firstChild );
	}

	const fieldsContainer = document.createElement( 'div' );
	fieldsContainer.className = 'fields-row';

	if ( Array.isArray( field.fields ) ) {
		field.fields.forEach( row => {
			const col = document.createElement( 'div' );
			col.className = 'field-col';
			if ( Array.isArray( row ) ) {
				row.forEach( subField => {
					const el = renderField( subField );
					if ( el ) { col.appendChild( el ); }
				} );
			} else {
				const el = renderField( row );
				if ( el ) { col.appendChild( el ); }
			}
			fieldsContainer.appendChild( col );
		} );
	} else if ( typeof field.fields === 'object' ) {
		Object.values( field.fields )
			.forEach( subFields => {
				const col = document.createElement( 'div' );
				col.className = 'field-col';
				if ( Array.isArray( subFields ) ) {
					subFields.forEach( subField => {
						const el = renderField( subField );
						if ( el ) { col.appendChild( el ); }
					} );
				} else {
					const el = renderField( subFields );
					if ( el ) { col.appendChild( el ); }
				}
				fieldsContainer.appendChild( col );
			} );
	}

	div.appendChild( fieldsContainer );
	if ( field.help ) {
		const helpP = document.createElement( 'p' );
		helpP.className = 'help-text';
		// eslint-disable-next-line no-unsanitized/property -- Help text defined in PHP can contain safe HTML
		helpP.innerHTML = field.help;
		div.appendChild( helpP );
	}
	return div;
};
