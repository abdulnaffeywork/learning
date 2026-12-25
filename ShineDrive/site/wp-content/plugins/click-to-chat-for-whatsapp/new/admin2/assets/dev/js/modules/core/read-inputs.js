/**
 * Reads a group's values from the inputs on the page, the way a form submits them:
 * an unticked checkbox is absent, `name[]` builds a list, an empty hidden fallback
 * never adds a blank row or wipes a list. `data-ctc-no-track` controls are skipped.
 */

import { getSafeProperty, setSafeProperty, isSafeObjectKey, itemAt } from './Utils.js';

const isObject = ( value ) => null !== value && 'object' === typeof value;

/** `[a][b][]` → [ 'a', 'b', '' ]; '' marks an append-to-list step. */
const segmentsOf = ( tail ) => Array.from(
	tail.matchAll( /\[([^\]]*)\]/g ),
	( match ) => match[ 1 ],
);

/**
 * Write one value into a nested object along a path of segments.
 *
 * @param {Object}   target   Object to write into.
 * @param {string[]} segments Path; a trailing '' appends to a list.
 * @param {string}   value    Value.
 * @param {Object}   [input]  The element, for the empty-hidden-fallback rule.
 */
const assign = ( target, segments, value, input = null ) => {
	const appends = '' === itemAt( segments, -1 );
	const path = appends ? segments.slice( 0, -1 ) : segments;
	if ( ! path.length || ! path.every( isSafeObjectKey ) ) { return; }

	let node = target;
	for ( let i = 0; i < path.length - 1; i++ ) {
		const key = itemAt( path, i );
		if ( ! isObject( getSafeProperty( node, key ) ) ) { setSafeProperty( node, key, {} ); }
		node = getSafeProperty( node, key );
	}

	const last = itemAt( path, -1 );
	const emptyHidden = input && 'hidden' === input.type && '' === value;

	if ( appends ) {
		// An empty hidden fallback for a list never becomes a blank row.
		if ( emptyHidden ) { return; }

		const list = getSafeProperty( node, last );
		if ( Array.isArray( list ) ) {
			list.push( value );
		} else {
			setSafeProperty( node, last, [ value ] );
		}
		return;
	}

	// ...nor wipes a list that sibling `[]` inputs already built.
	if ( emptyHidden && Array.isArray( getSafeProperty( node, last ) ) ) { return; }

	setSafeProperty( node, last, value );
};

/**
 * Read every input of a group, the way a save would submit them.
 *
 * @param {ParentNode} root  Where to look.
 * @param {string}     group Option group.
 * @return {Object} The group's values found on the page.
 */
export const readGroupInputs = ( root, group ) => {
	const out = {};

	root.querySelectorAll( '[name]' )
		.forEach( ( input ) => {
			const name = input.getAttribute( 'name' ) || '';
			if ( ! name.startsWith( `${ group }[` ) ) { return; }
			if ( input.dataset.ctcNoTrack ) { return; }

			let value = input.value;
			if ( 'checkbox' === input.type ) {
				if ( ! input.checked ) { return; }
				value = input.value || '1';
			} else if ( 'radio' === input.type ) {
				if ( ! input.checked ) { return; }
			}

			assign( out, segmentsOf( name.slice( group.length ) ), value, input );
		} );

	return out;
};
