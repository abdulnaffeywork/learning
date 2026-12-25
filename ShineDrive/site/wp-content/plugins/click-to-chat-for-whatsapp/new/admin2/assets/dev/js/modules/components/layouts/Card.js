import { applyConditionalAttributes, escapeHTML } from '../../core/Utils.js';

/**
 * field_type: card
 *
 * A settings card with a `title` and `description`.
 * `fields` is a flat array, rendered inside the card body.
 */
export const createCard = ( field, renderField ) => {
	const classPr = field.class_pr || '';
	const card = document.createElement( 'div' );
	card.className = `ctc-card ${classPr}`;
	if ( field.id ) { card.id = field.id; }

	applyConditionalAttributes( card, field );

	// A card that draws a stored path, or a whole option group, declares it:
	// any change inside saves it whole (SettingsManager.syncList).
	if ( field.list_path ) { card.dataset.ctcList = field.list_path; }

	let headerHtml = `<div class="ctc-card-header"><h3>${escapeHTML( field.title || '' )}</h3>`;
	if ( field.description ) {
		headerHtml += `<p>${escapeHTML( field.description )}</p>`;
	}
	headerHtml += '</div>';

	const content = document.createElement( 'div' );
	content.className = 'ctc-card-content';

	if ( classPr.includes( 'is-sortable' ) ) {
		content.classList.add( 'is-sortable' );
	}

	if ( field.fields && renderField ) {
		const fragment = document.createDocumentFragment();
		field.fields.forEach( subField => {
			const el = renderField( subField );
			if ( el ) { fragment.appendChild( el ); }
		} );
		content.appendChild( fragment );
	}

	// eslint-disable-next-line no-unsanitized/property -- Contains static HTML/Safely escaped dynamic values
	card.innerHTML = headerHtml;
	card.appendChild( content );
	return card;
};
