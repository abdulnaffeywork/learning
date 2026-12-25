import { applyConditionalAttributes } from '../../core/Utils.js';

const appendRenderedFields = ( parent, fields, renderField ) => {
	if ( ! fields || ! renderField ) { return; }
	const fragment = document.createDocumentFragment();
	fields.forEach( subField => {
		const el = renderField( subField );
		if ( el ) { fragment.appendChild( el ); }
	} );
	parent.appendChild( fragment );
};

const createDragHandle = () => {
	const handle = document.createElement( 'div' );
	handle.className = 'drag-handle';
	handle.innerHTML = '<span class="dashicons dashicons-sort"></span>';
	return handle;
};

const fillStandardGroup = ( div, field, renderField ) => {
	if ( field.draggable ) {
		div.appendChild( createDragHandle() );
		div.classList.add( 'has-drag-handle' );
	}
	appendRenderedFields( div, field.fields, renderField );
};

/**
 * field_type: block_group
 *
 * Renders a flat array of `fields` one after another. Mostly used to put several
 * fields under one conditional-visibility trigger.
 */
export const createBlockGroup = ( field, context, renderField ) => {
	const classPr = field.class_pr || '';
	const div = document.createElement( 'div' );
	div.className = `field-group ${classPr}`;
	if ( field.id ) { div.id = field.id; }
	applyConditionalAttributes( div, field );

	fillStandardGroup( div, field, renderField );

	return div;
};
