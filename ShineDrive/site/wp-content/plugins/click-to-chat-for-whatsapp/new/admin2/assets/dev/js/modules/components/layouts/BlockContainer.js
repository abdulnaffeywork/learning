import { applyConditionalAttributes } from '../../core/Utils.js';

/**
 * field_type: block_container
 *
 * An empty div, for custom markup or a placeholder that needs its own `id` / `class_pr`.
 */
export const createBlockContainer = ( field ) => {
	const container = document.createElement( 'div' );
	const classPr = field.class_pr || '';

	if ( classPr ) { container.className = classPr; }
	if ( field.id ) { container.id = field.id; }

	applyConditionalAttributes( container, field );

	// A list container names the stored path it draws ("group[key]"): any
	// change inside it saves the whole list (SettingsManager.syncList).
	if ( field.list_path ) { container.dataset.ctcList = field.list_path; }

	return container;
};
