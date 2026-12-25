/**
 * Settings Store — the admin's one place for settings values.
 *
 * Holds each option group as `saved` (the database) plus a draft of unsaved edits; a
 * save sends the difference (diffGroup()), so a value put back is not a change. Edit
 * through patch() / put() / update(), and write only what was edited. Every change goes
 * through notify( group ): save button, unsaved-changes warning, auto-save.
 *
 * applyPatch() must match HT_CTC_Data_Processor::apply_patch(); both are pinned by
 * tests/fixtures/save-semantics.json. Never rewrite `ht_ctc_admin_var.initialSettings`:
 * released PRO reads it.
 *
 * See dev/docs/developer-reference/settings-sync-lifecycle.md
 */

import { getSafeProperty, setSafeProperty, isSafeObjectKey, getNestedValue, copyData, itemAt } from './Utils.js';

const isObject = ( value ) => null !== value && 'object' === typeof value;

/**
 * A value read as a list: an array, or an object keyed 0..n-1 (what inputs
 * named `list[0][key]` collect into, and what PHP stores as a list).
 *
 * @param {Object} value
 * @returns {Array|null} Null when it is not a list.
 */
const asList = ( value ) => {
	if ( Array.isArray( value ) ) { return value; }

	const keys = Object.keys( value );
	const isIndexed = keys.every( ( key, index ) => key === String( index ) );
	if ( ! keys.length || ! isIndexed ) { return null; }

	return keys.map( ( key ) => getSafeProperty( value, key ) );
};

/** An empty list or map: stored, it reads the same as no key at all. */
const isEmptyCollection = ( value ) => isObject( value ) && 0 === Object.keys( value ).length;

/**
 * Equal as stored data: key order does not matter, list order does, a list is
 * a list however it is written, '1' equals 1 (every stored value is a string,
 * but an older option may hold a number), and an empty list or map equals a
 * missing key — so a list emptied again on a key that was never stored is not
 * a change.
 */
const sameStored = ( one, two ) => {
	if ( one === two ) { return true; }

	const none = ( value ) => undefined === value || null === value || isEmptyCollection( value );
	if ( none( one ) || none( two ) ) { return none( one ) && none( two ); }

	if ( ! isObject( one ) || ! isObject( two ) ) {
		if ( isObject( one ) || isObject( two ) ) { return false; }
		return String( one ) === String( two );
	}

	const list = asList( one );
	const otherList = asList( two );
	if ( list || otherList ) {
		return !! list && !! otherList && list.length === otherList.length &&
			list.every( ( item, index ) => sameStored( item, itemAt( otherList, index ) ) );
	}

	// Key by key over both, so a key holding an empty collection on one side
	// and missing on the other still matches.
	return [ ...new Set( [ ...Object.keys( one ), ...Object.keys( two ) ] ) ]
		.every( ( key ) => sameStored( getSafeProperty( one, key ), getSafeProperty( two, key ) ) );
};

/**
 * Whether a path holds a list: one of the group's list paths, `*` standing
 * for any key — the client half of HT_CTC_Schema::is_list_at().
 *
 * @param {Array<string[]>} lists The group's list paths.
 * @param {string[]}        path  Keys from the group's top.
 * @returns {boolean}
 */
const isListAt = ( lists, path ) => Array.isArray( lists ) && lists.some( ( list ) => (
	Array.isArray( list ) && list.length === path.length &&
	list.every( ( key, index ) => '*' === key || String( key ) === String( itemAt( path, index ) ) )
) );

/**
 * HT_CTC_Data_Processor::merge_recursive(), client side.
 *
 * @param {Object}          existing Current value (not mutated).
 * @param {Object}          incoming Partial incoming value.
 * @param {Array<string[]>} lists    The group's list paths.
 * @param {string[]}        path     Path of this level.
 * @returns {Object}
 */
const mergeRecursive = ( existing, incoming, lists, path ) => {
	const merged = isObject( existing ) ? { ...existing } : {};

	Object.keys( incoming )
		.forEach( ( key ) => {
			if ( ! isSafeObjectKey( key ) ) { return; }

			const value = getSafeProperty( incoming, key );
			const at = [ ...path, key ];

			if ( ! isObject( value ) || isListAt( lists, at ) ) {
				setSafeProperty( merged, key, copyData( value ) );
				return;
			}

			const into = getSafeProperty( merged, key );
			setSafeProperty( merged, key, mergeRecursive( into, value, lists, at ) );
		} );

	return merged;
};

/**
 * Delete what a patch's nulls name, in place. A null deletes its key; an
 * object is walked into where the value holds one too; a list is a value,
 * never walked into; a missing key, or a key holding a plain value, deletes
 * nothing.
 *
 * @param {Object}          value The value to delete from (mutated).
 * @param {Object}          patch The patch.
 * @param {Array<string[]>} lists The group's list paths.
 * @param {string[]}        path  Path of this level.
 */
const removeDeleted = ( value, patch, lists, path ) => {
	Object.keys( patch )
		.forEach( ( key ) => {
			if ( ! isSafeObjectKey( key ) ) { return; }
			if ( ! Object.prototype.hasOwnProperty.call( value, key ) ) { return; }

			const next = getSafeProperty( patch, key );

			if ( null === next ) {
				// eslint-disable-next-line security/detect-object-injection -- key checked by isSafeObjectKey above
				delete value[ key ];
				return;
			}

			const at = [ ...path, key ];
			const child = getSafeProperty( value, key );
			if ( isObject( next ) && isObject( child ) && ! isListAt( lists, at ) ) {
				removeDeleted( child, next, lists, at );
			}
		} );
};

/**
 * A patch without its nulls: what it sets. An object that held nothing but
 * deletions sets nothing; an object sent empty stays (it merges nothing). A
 * list is a value whole.
 *
 * @param {Object}          node  Patch node.
 * @param {Array<string[]>} lists The group's list paths.
 * @param {string[]}        path  Path of this level.
 * @returns {Object}
 */
const withoutDeletes = ( node, lists, path ) => {
	const out = {};

	Object.keys( node )
		.forEach( ( key ) => {
			if ( ! isSafeObjectKey( key ) ) { return; }

			const value = getSafeProperty( node, key );
			if ( null === value ) { return; }

			const at = [ ...path, key ];

			if ( ! isObject( value ) || isListAt( lists, at ) ) {
				setSafeProperty( out, key, value );
				return;
			}

			const child = withoutDeletes( value, lists, at );
			if ( Object.keys( child ).length || ! Object.keys( value ).length ) {
				setSafeProperty( out, key, child );
			}
		} );

	return out;
};

/**
 * Apply a patch to a group's value, the way the server's save does
 * (HT_CTC_Data_Processor::apply_patch()): the nulls delete first, then what
 * is left is merged in, a value at a list path replaced whole.
 *
 * @param {Object}          base    The group's value (not mutated).
 * @param {Object}          patch   The patch.
 * @param {Array<string[]>} [lists] The group's list paths (store.listsOf()).
 * @returns {Object} The value after the patch.
 */
export const applyPatch = ( base, patch, lists = [] ) => {
	const out = copyData( isObject( base ) ? base : {} );
	if ( ! isObject( patch ) ) { return out; }

	removeDeleted( out, patch, lists, [] );

	return mergeRecursive( out, withoutDeletes( patch, lists, [] ), lists, [] );
};

/**
 * Make a path hold exactly one value, in place: what a patch cannot say,
 * since an object in a patch merges. For a part of the page drawn whole (a
 * declared list), and for removing a key by its path.
 *
 * @param {Object}   value The group's value (mutated, unless path is empty).
 * @param {string[]} path  Keys from the group's top, e.g. [ 'forms', 'form_x' ].
 *                         Empty: the whole group.
 * @param {*}        next  The value to hold; undefined removes the key.
 * @returns {Object} The value after the change: use this, not `value`.
 */
export const setPath = ( value, path, next ) => {
	const root = isObject( value ) ? value : {};

	if ( ! path.length ) { return isObject( next ) ? copyData( next ) : {}; }
	if ( ! path.every( isSafeObjectKey ) ) { return root; }

	const last = itemAt( path, -1 );
	let node = root;

	path.slice( 0, -1 )
		.every( ( key, index ) => {
			const child = getSafeProperty( node, key );

			// An array takes indexes only: a named key below it would be lost.
			const below = String( itemAt( path, index + 1 ) );
			const indexed = /^\d+$/.test( below );
			const holds = isObject( child ) && ( ! Array.isArray( child ) || indexed );

			if ( ! holds ) {
				// Nothing below a missing key or a plain value to remove.
				if ( undefined === next ) {
					node = null;
					return false;
				}
				setSafeProperty( node, key, {} );
			}

			node = getSafeProperty( node, key );
			return true;
		} );

	if ( null === node ) { return root; }

	if ( undefined === next ) {
		// eslint-disable-next-line security/detect-object-injection -- key checked by isSafeObjectKey above
		if ( Object.prototype.hasOwnProperty.call( node, last ) ) { delete node[ last ]; }
	} else {
		setSafeProperty( node, last, copyData( next ) );
	}

	return root;
};

/**
 * The patch that turns `saved` into `draft`: the inverse of applyPatch(), so
 * applyPatch( saved, diffGroup( saved, draft, lists ), lists ) gives `draft`
 * back.
 *
 * @param {Object}          saved   Saved value at this level.
 * @param {Object}          draft   Draft value at this level.
 * @param {Array<string[]>} [lists] The group's list paths.
 * @param {string[]}        [path]  Path of this level.
 * @returns {Object} Empty when the two are equal.
 */
export const diffGroup = ( saved, draft, lists = [], path = [] ) => {
	const from = isObject( saved ) ? saved : {};
	const to = isObject( draft ) ? draft : {};
	const patch = {};

	Object.keys( to )
		.forEach( ( key ) => {
			if ( ! isSafeObjectKey( key ) ) { return; }

			const next = getSafeProperty( to, key );
			const prev = getSafeProperty( from, key );
			if ( sameStored( prev, next ) ) { return; }

			// Two maps differ key by key; a list, or anything else, is sent whole.
			const at = [ ...path, key ];
			if ( isObject( next ) && isObject( prev ) && ! isListAt( lists, at ) ) {
				setSafeProperty( patch, key, diffGroup( prev, next, lists, at ) );
				return;
			}

			setSafeProperty( patch, key, copyData( next ) );
		} );

	Object.keys( from )
		.forEach( ( key ) => {
			if ( ! isSafeObjectKey( key ) ) { return; }
			if ( Object.prototype.hasOwnProperty.call( to, key ) ) { return; }

			// Nothing to delete where only an empty list or map was stored.
			if ( ! sameStored( getSafeProperty( from, key ), undefined ) ) {
				setSafeProperty( patch, key, null );
			}
		} );

	return patch;
};

export default class SettingsStore {

	/**
	 * @param {Object} [options]
	 * @param {Object} [options.saved] Saved option groups (initialSettings).
	 * @param {Object} [options.lists] group => list paths (listPaths): where
	 *                                 each group holds a list, from its schema.
	 * @param {Object} [options.revisions] group => revision the saved value
	 *                                 was read at (revisions).
	 */
	constructor ( { saved = {}, lists = {}, revisions = {} } = {} ) {
		this.baseline = copyData( isObject( saved ) ? saved : {} );

		/** group => list paths. Read-only once the page has loaded. */
		this.lists = isObject( lists ) ? copyData( lists ) : {};

		/**
		 * group => the server's revision of the saved value. Opaque: only
		 * handed back with a save, which the server refuses (409) for a group
		 * stored differently since. Moves with the baseline, in adopt().
		 */
		this.revisions = isObject( revisions ) ? copyData( revisions ) : {};

		/** group => draft value. Held only while it differs from the saved one. */
		this.drafts = new Map();

		this.listeners = new Set();
	}

	/**
	 * The revisions a save hands back for the groups it sends: the
	 * `base` of the request. A group with none is not checked.
	 *
	 * @param {string[]} groups
	 * @returns {Object} group => revision.
	 */
	revisionsOf ( groups ) {
		const base = {};

		groups.forEach( ( group ) => {
			const revision = getSafeProperty( this.revisions, group );
			if ( typeof revision === 'string' ) { setSafeProperty( base, group, revision ); }
		} );

		return base;
	}

	/**
	 * Where a group holds a list — saved whole — rather than a map, which is
	 * merged key by key: paths from the group's top, `*` for any key.
	 *
	 * @param {string} group
	 * @returns {Array<string[]>}
	 */
	listsOf ( group ) {
		const lists = getSafeProperty( this.lists, group );
		return Array.isArray( lists ) ? lists : [];
	}

	/**
	 * The group's value as last saved; every group when none is named.
	 *
	 * @param {string} [group]
	 * @returns {Object|undefined} A copy — changing it changes nothing.
	 */
	saved ( group ) {
		if ( undefined === group ) { return copyData( this.baseline ); }
		return copyData( getSafeProperty( this.baseline, group ) );
	}

	/**
	 * One saved value, read the way a field reads its value: `path` is a field
	 * id ("number", "display][home"), and a missing value is ''.
	 *
	 * @param {string} group
	 * @param {string} path
	 * @returns {*} A copy.
	 */
	savedValue ( group, path ) {
		return copyData( getNestedValue( this.baseline, group, path ) );
	}

	/**
	 * Whether one value differs from its saved value, unsaved edits included.
	 * Same reading rules as savedValue(), so a removed key and an empty one
	 * compare equal.
	 *
	 * @param {string} group
	 * @param {string} path
	 * @returns {boolean}
	 */
	isChanged ( group, path ) {
		const current = {};
		setSafeProperty( current, group, this.get( group ) );
		return ! sameStored(
			getNestedValue( current, group, path ),
			getNestedValue( this.baseline, group, path ),
		);
	}

	/**
	 * The group's current value: saved, plus the edits not saved yet.
	 *
	 * @param {string} group
	 * @returns {Object|undefined} A copy.
	 */
	get ( group ) {
		if ( this.drafts.has( group ) ) { return copyData( this.drafts.get( group ) ); }

		return this.saved( group );
	}

	/**
	 * Keep a group's draft, or drop it when it equals the saved value.
	 *
	 * @param {string} group
	 * @param {Object} value
	 */
	setDraft ( group, value ) {
		if ( sameStored( value || {}, getSafeProperty( this.baseline, group ) || {} ) ) {
			this.drafts.delete( group );
		} else {
			this.drafts.set( group, value );
		}
	}

	/**
	 * Change a group's draft: `fn` gets a copy of the group's current value
	 * and returns the value it should have. Every other edit is one of these.
	 *
	 * Does not notify(): the caller does, once, for what it changed.
	 *
	 * @param {string}   group
	 * @param {Function} fn    ( value: Object ) => Object. May change `value` and return it.
	 */
	update ( group, fn ) {
		if ( ! isSafeObjectKey( group ) || 'function' !== typeof fn ) { return; }

		// Kept as a copy: the caller may still hold the object it returned.
		const next = fn( this.get( group ) || {} );
		this.setDraft( group, isObject( next ) ? copyData( next ) : {} );
	}

	/**
	 * Apply a patch to a group's draft, by the server's save rule. Applying the
	 * same patch twice changes nothing more.
	 *
	 * @param {string} group
	 * @param {Object} patch e.g. { number: '1', hide_mobile: null }.
	 */
	patch ( group, patch ) {
		this.update( group, ( value ) => applyPatch( value, patch, this.listsOf( group ) ) );
	}

	/**
	 * Make one path of a group's draft hold exactly `value` (see setPath()).
	 *
	 * @param {string}   group
	 * @param {string[]} path  Empty: the whole group.
	 * @param {*}        value Undefined removes the key.
	 */
	put ( group, path, value ) {
		this.update( group, ( current ) => setPath( current, path, value ) );
	}

	/**
	 * The patch a save has to send for one group; empty when it has no draft.
	 *
	 * @param {string} group
	 * @returns {Object}
	 */
	diff ( group ) {
		if ( ! this.drafts.has( group ) ) { return {}; }

		const saved = getSafeProperty( this.baseline, group );
		return diffGroup( saved, this.drafts.get( group ), this.listsOf( group ) );
	}

	/**
	 * The drafts as they are now. A save takes this as it sends, and hands it
	 * back to adopt(), which then knows which edits arrived in between.
	 *
	 * @returns {Map<string, Object>}
	 */
	snapshot () {
		const out = new Map();
		this.drafts.forEach( ( value, group ) => out.set( group, copyData( value ) ) );
		return out;
	}

	/**
	 * Whether anything is waiting to be saved. A draft is only kept while it
	 * differs from the saved value.
	 *
	 * @returns {boolean}
	 */
	isDirty () {
		return this.drafts.size > 0;
	}

	/**
	 * Whether one group has unsaved changes.
	 *
	 * @param {string} group
	 * @returns {boolean}
	 */
	hasDraft ( group ) {
		return this.drafts.has( group );
	}

	/**
	 * What the next save sends: { group: patch } for each group with a draft.
	 *
	 * @returns {Object}
	 */
	pending () {
		const payload = {};

		this.drafts.forEach( ( draft, group ) => {
			const patch = this.diff( group );
			if ( Object.keys( patch ).length ) { setSafeProperty( payload, group, patch ); }
		} );

		return payload;
	}

	/**
	 * Take the server's saved values (whole groups) as the new baseline.
	 *
	 * Edits made since `sent` was taken are applied again on top, so a field
	 * typed into while the request was out stays unsaved. With no `sent`
	 * every edit is carried over.
	 *
	 * @param {Object}              groups      { group: savedValue } — result.settings.
	 * @param {Map<string, Object>} [sent]      snapshot() taken when the save was sent.
	 * @param {Object}              [revisions] { group: revision } of those values.
	 */
	adopt ( groups, sent = null, revisions = {} ) {
		if ( ! isObject( groups ) ) { return; }

		Object.keys( groups )
			.forEach( ( group ) => {
				if ( ! isSafeObjectKey( group ) ) { return; }

				const value = getSafeProperty( groups, group );
				const before = getSafeProperty( this.baseline, group );
				setSafeProperty( this.baseline, group, copyData( value ) );

				const revision = isObject( revisions ) && getSafeProperty( revisions, group );
				if ( typeof revision === 'string' ) {
					setSafeProperty( this.revisions, group, revision );
				}

				// No draft now but one when sent: the edit was put back while
				// the request was out, and putting it back is the newer edit.
				if ( this.drafts.has( group ) || sent?.has( group ) ) {
					const lists = this.listsOf( group );
					const since = diffGroup(
						sent?.has( group ) ? sent.get( group ) : before,
						this.drafts.has( group ) ? this.drafts.get( group ) : before,
						lists,
					);
					this.setDraft( group, applyPatch( value, since, lists ) );
				}
			} );

		// No notify(): a save is not an edit (notify() schedules auto-save).
		// Follow a save through 'settings:saved' instead.
	}

	/**
	 * Tell listeners a group changed ('' = unknown / several).
	 *
	 * @param {string} group
	 */
	notify ( group ) {
		this.listeners.forEach( ( fn ) => {
			try {
				fn( group );
			} catch ( error ) {
				console.error( 'CTC: settings store listener failed', error );
			}
		} );
	}

	/**
	 * @param {Function} fn ( group ) => void.
	 * @returns {Function} Unsubscribe.
	 */
	subscribe ( fn ) {
		if ( 'function' !== typeof fn ) { return () => false; }
		this.listeners.add( fn );
		return () => this.listeners.delete( fn );
	}
}
