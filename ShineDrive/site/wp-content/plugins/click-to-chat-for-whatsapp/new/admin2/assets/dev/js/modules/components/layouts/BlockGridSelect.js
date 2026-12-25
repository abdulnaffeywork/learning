import { applyConditionalAttributes, applyDataAttributes, savedValue, escapeHTML, escapeAttr, safeQuery, safeUrl } from '../../core/Utils.js';
import { createContextualTrigger } from './ContextualTrigger.js';
import { appendHelpText } from '../fields/BaseField.js';

/**
 * field_type: block_grid_select
 *
 * A grid of cards; clicking one selects its value.
 *
 *   'options' => array(
 *       array( 'value' => 'greetings-1', 'name' => 'Greetings-1', ... )
 *   )
 */
/**
 * Re-paint each grid's selected tile from the input it syncs to.
 *
 * The input is the truth: code that writes it directly (the omni editor
 * switching widgets) calls this, or the grid shows one design while the form
 * saves another.
 *
 * @param {HTMLElement|Document} context Where to look for grids.
 */
export const syncGridSelection = ( context = document ) => {
	context.querySelectorAll( '.grid' )
		.forEach( ( grid ) => {
			const tiles = grid.querySelectorAll( '.grid-option[data-sync-target]' );
			if ( ! tiles.length ) { return; }

			const input = safeQuery( document, tiles[ 0 ].dataset.syncTarget, 'data-sync-target' );
			if ( ! input ) { return; }

			tiles.forEach( ( tile ) => {
				const selected = String( tile.dataset.value ) === String( input.value );
				tile.classList.toggle( 'selected', selected );
				tile.querySelector( '.grid-option-select' )
					?.setAttribute( 'aria-pressed', selected ? 'true' : 'false' );
			} );
		} );
};

export const createBlockGridSelect = ( field, config ) => {

	const classPr = field.class_pr || '';
	const inputClass = field.class_field || '';
	const formGroup = document.createElement( 'div' );
	formGroup.className = `form-group todo-form-group ${classPr}`;

	applyConditionalAttributes( formGroup, field );
	if ( field.label ) {
		// eslint-disable-next-line no-unsanitized/property -- Contains static HTML/Safely escaped dynamic values
		formGroup.innerHTML = `<label>${escapeHTML( field.label )}</label>`;
	}

	const grid = document.createElement( 'div' );
	grid.className = `grid ${classPr}`;

	const optionGroupName = field.option_group;
	let value = savedValue( optionGroupName, field.id, config.initialSettings ) || field.default || '';

	if ( field.options && field.options.length > 0 ) {
		const valueExists = field.options.some( opt => {
			const isDefined = opt.value !== undefined && opt.value !== null;
			return isDefined && String( opt.value ) === String( value );
		} );
		if ( ! valueExists ) {
			const defaultExists = field.options.some( opt => {
				const isDefined = opt.value !== undefined && opt.value !== null;
				return isDefined && String( opt.value ) === String( field.default );
			} );
			if ( field.default && defaultExists ) {
				value = field.default;
			} else {
				const firstValidOpt = field.options.find( opt => {
					return opt.value !== undefined && opt.value !== null;
				} );
				if ( firstValidOpt ) {
					value = firstValidOpt.value;
				}
			}
		}
	}

	if ( field.id && optionGroupName ) {
		const hiddenInput = document.createElement( 'input' );
		hiddenInput.type = 'hidden';
		hiddenInput.id = field.id;
		hiddenInput.name = `${optionGroupName}[${field.id}]`;
		hiddenInput.className = inputClass;
		hiddenInput.value = value;

		// For code that re-points this input at other data (the omni editor's
		// widget binding) and needs the value to use when that data has none.
		if ( field.default ) { hiddenInput.dataset.ctcDefault = field.default; }

		formGroup.appendChild( hiddenInput );
	}

	if ( field.options ) {
		field.options.forEach( opt => {
			const optDiv = document.createElement( 'div' );
			const isSelected = String( opt.value ) === String( value );

			// is-locked = display-only behavior (no value sync). pro-option = PRO styling/badge.
			// Currently every locked option is a PRO upsell, but the two are kept separate so a
			// non-PRO locked option can reuse is-locked without the PRO treatment.
			const isLocked = opt.locked || opt.pro;

			/*
			 * The TILE is a plain container. It carries identity — value, sync target,
			 * contextual attributes, selected state — and nothing interactive.
			 */
			optDiv.className = `grid-option ${isSelected ? 'selected' : ''} ${isLocked ? 'is-locked' : ''} ${opt.pro ? 'pro-option' : ''}`;
			optDiv.setAttribute( 'data-value', opt.value );

			// Apply per-option data-* attributes from PHP ('attributes' => array('data-*' => ...))
			applyDataAttributes( optDiv, opt.attributes );

			const targetSelector = classPr ?
				`.${classPr.trim()
					.replace( /\s+/g, '.' )} #${field.id}` :
				`#${field.id}`;
			optDiv.setAttribute( 'data-sync-target', targetSelector );

			/*
			 * The select region: everything except the Customize trigger, which is its sibling.
			 * Kept apart so pressing the trigger cannot sync the tile's value and dirty the form,
			 * and so no <button> sits inside a role="button".
			 * Identity (data-sync-target, data-value) stays on the tile: closest() and e2e use it.
			 */
			const selectEl = document.createElement( 'div' );
			selectEl.className = 'grid-option-select ctc-sync-source-click';
			selectEl.setAttribute( 'role', 'button' );
			selectEl.setAttribute( 'aria-pressed', isSelected ? 'true' : 'false' );
			selectEl.setAttribute( 'tabindex', '0' );

			if ( opt.description || opt.name ) {
				// The crown overlay is decorative (aria-hidden), so fold the PRO state into
				// the accessible name/tooltip now that the visible "PRO" badge is gone.
				const a11yLabel = ( opt.description || opt.name ) + ( opt.pro ? ' (Pro feature)' : '' );
				selectEl.setAttribute( 'title', a11yLabel );
				selectEl.setAttribute( 'aria-label', a11yLabel );
			}

			const isIconUrl = opt.icon && ( opt.icon.startsWith( 'http' ) || opt.icon.startsWith( '/' ) || opt.icon.startsWith( 'data:' ) );

			const iconHtml = ( opt.icon || opt.text ) ?
				`
                <div class="grid-icon ${escapeAttr( opt.class_field || '' )}">
                    ${opt.icon ? ( isIconUrl ? `<img src="${escapeAttr( safeUrl( opt.icon ) )}" class="icon-img" alt="">` : `<i class="${escapeAttr( opt.icon )}"></i>` ) : ''}
                    ${opt.text ? `<span>${escapeHTML( opt.text )}</span>` : ''}
                </div>
            ` :
				'';

			const subText = opt.sub_text || opt.description || '';
			let nameHtml = `<span class="grid-name-title">${escapeHTML( opt.name )}</span>`;
			if ( subText ) {
				nameHtml += `<span class="grid-name-desc">${escapeHTML( subText )}</span>`;
			}

			// eslint-disable-next-line no-unsanitized/property -- Static HTML template; dynamic values are safely escaped
			selectEl.innerHTML = `
            <div class="grid-preview">
                <div class="grid-widget-preview" data-style-id="${escapeAttr( opt.value )}">
                    ${opt.image ? `<img data-src="${escapeAttr( safeUrl( opt.image ) )}" class="grid-image-preview lazy" loading="lazy" alt="${escapeAttr( opt.name )}">` : ''}
                    ${iconHtml}
                </div>
                ${opt.pro ? '<span class="pro-lock"><svg class="ctc-icon" aria-hidden="true"><use href="#ctc-icon-crown"></use></svg></span>' : ''}
            </div>
            <div class="grid-name">
                ${nameHtml}
            </div>
            `;

			optDiv.appendChild( selectEl );

			if ( opt.image ) {
				const img = selectEl.querySelector( '.grid-image-preview' );
				if ( img ) {
					const onLoad = ( image ) => {
						image.classList.remove( 'lazy' );
						image.classList.add( 'loaded' );
					};

					if ( 'IntersectionObserver' in window ) {
						const observer = new IntersectionObserver( ( entries, obs ) => {
							entries.forEach( entry => {
								if ( entry.isIntersecting ) {
									const lazyImage = entry.target;
									lazyImage.src = lazyImage.dataset.src;
									lazyImage.onload = () => onLoad( lazyImage );
									obs.unobserve( lazyImage );
								}
							} );
						} );
						observer.observe( img );
					} else {
						img.src = img.dataset.src;
						onLoad( img );
					}
				}
			}

			/*
			 * An option with a contextual group (its own or the wrapper's) gets a Customize control,
			 * so picking a style and editing it stay separate. Never on a locked option: its
			 * settings must not be reachable.
			 */
			const hasContextual = optDiv.dataset.contextualGroup ||
				formGroup.dataset.contextualGroup;

			if ( hasContextual && ! isLocked ) {
				optDiv.appendChild( createContextualTrigger() );
			}

			grid.appendChild( optDiv );
		} );

		grid.addEventListener( 'keydown', ( event ) => {
			/*
			 * Scoped to the select region, not the tile. The Customize trigger is a sibling
			 * of it rather than a child, so it keeps its own Space/Enter handling for free —
			 * no guard needed here.
			 */
			const selectEl = document.activeElement.closest( '.grid-option-select' );
			if ( ! selectEl ) { return; }

			if ( [ ' ' ].includes( event.key ) ) {
				event.preventDefault();
				selectEl.click();
			}
		} );
	}

	formGroup.appendChild( grid );

	// The shared one — it also handles a `help` declared as an array, and `help_click`.
	appendHelpText( formGroup, field );

	return formGroup;
};
