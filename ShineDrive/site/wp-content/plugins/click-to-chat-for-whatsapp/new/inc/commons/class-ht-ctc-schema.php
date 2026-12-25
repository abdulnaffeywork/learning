<?php
/**
 * HT_CTC_Schema — describes what an option group may hold.
 *
 * Each option group is one tree of plain arrays: a leaf (type 'string'), an
 * object (closed: only its properties and patternProperties), or a list
 * (type 'array'). A group is written as a key => entry list, which
 * from_entries() makes into its tree:
 *
 *   'call_to_action' => array( 'sanitize' => 'ctc_sanitize_emoji_text', 'default' => 'WhatsApp us', 'translate' => '{key}' ),
 *   'r_nums'         => array( 'list' => array( 'sanitize' => 'ctc_sanitize_whatsapp_number' ) ),
 *   '^agent_\d+$'    => array( 'keys' => array( 'name' => array(), … ) ),
 *
 * The entry words (sanitize, default, translate, enum, list, keys, ^pattern)
 * are a contract with add-ons: once released, a word keeps its meaning.
 *
 * Entry words, nesting, readers and add-on filters:
 * dev/docs/developer-reference/settings-schema.md
 *
 * @package Click_To_Chat
 * @subpackage commons
 * @since 4.49
 */

if ( ! defined( 'ABSPATH' ) ) {
	exit;
}

if ( ! class_exists( 'HT_CTC_Schema' ) ) {

	/**
	 * Option-shape nodes: builders and lookups.
	 */
	class HT_CTC_Schema {

		/**
		 * The entry words each node type takes. Its keys are the node types.
		 *
		 * @var array type => node words
		 */
		const NODE_WORDS = array(
			'string' => array( 'sanitize', 'default', 'translate', 'enum' ),
			'array'  => array( 'default' ),
			'object' => array( 'default' ),
		);

		/**
		 * Whether $value is a node (rather than a plain key => entry list).
		 *
		 * A node's `type` is one of the types in NODE_WORDS. Checking the
		 * value, not only that the key is there, keeps a plain list that happens
		 * to have a key named `type` from being read as a node:
		 *
		 *   is_node( array( 'type' => 'object', 'properties' => … ) )   true
		 *   is_node( array( 'type' => array(), 'value' => array() ) )    false, a row with a `type` key
		 *
		 * @param mixed $value Anything.
		 * @return bool
		 */
		public static function is_node( $value ) {
			return is_array( $value )
				&& isset( $value['type'] )
				&& is_string( $value['type'] )
				&& isset( self::NODE_WORDS[ $value['type'] ] );
		}

		/**
		 * A leaf node: one value.
		 *
		 * Examples from option-group schemas:
		 *   self::leaf_node( array( 'sanitize' => 'ctc_sanitize_url' ) ) // ht_ctc_othersettings.hook_url
		 *   self::leaf_node( 'ctc_sanitize_custom_css' )                 // sanitizer shorthand (e.g. custom_css)
		 *   self::leaf_node()                                            // plain text, no default (e.g. ht_ctc_s1.s1_m_fullwidth)
		 *
		 * @param array|string $entry Entry (see NODE_WORDS), or a sanitizer name.
		 * @return array
		 */
		private static function leaf_node( $entry = array() ) {
			if ( is_string( $entry ) ) {
				$entry = array( 'sanitize' => $entry );
			}

			return self::apply( array( 'type' => 'string' ), $entry );
		}

		/**
		 * Set an entry's words on a node.
		 *
		 * Examples:
		 *   apply( array( 'type' => 'string' ), array( 'enum' => array( 'hover', 'show', 'hide' ), 'default' => 'hover' ) ) // ht_ctc_s2.cta_type
		 *   apply( array( 'type' => 'string' ), array( 'defualt' => 'x' ) ) // warns via wrong() and skips 'defualt'
		 *
		 * '' for `sanitize` or `translate` means none. A word this kind of node
		 * does not take is reported and skipped.
		 *
		 * @param array $node  A node.
		 * @param array $entry Entry, see NODE_WORDS.
		 * @return array The node.
		 */
		private static function apply( $node, $entry ) {
			$allowed = isset( self::NODE_WORDS[ $node['type'] ] ) ? self::NODE_WORDS[ $node['type'] ] : array();

			foreach ( (array) $entry as $key => $value ) {
				if ( ! in_array( $key, $allowed, true ) ) {
					self::wrong( "'{$key}' is not an entry word of a schema {$node['type']}." );
					continue;
				}

				if ( 'enum' === $key ) {
					$choices = self::choices( $value );

					if ( null === $choices ) {
						self::wrong( "'enum' takes a list of strings." );
						unset( $node['enum'] );
					} else {
						$node['enum'] = $choices;
					}
					continue;
				}

				// 'sanitize' / 'translate': '' or a non-string means none. 'default' may be '' or an array.
				if ( 'default' !== $key && ( ! is_string( $value ) || '' === $value ) ) {
					unset( $node[ $key ] );
					continue;
				}

				$node[ $key ] = $value;
			}

			if ( isset( $node['enum'], $node['default'] ) && ! in_array( $node['default'], $node['enum'], true ) ) {
				self::wrong( "The default is not one of the 'enum' values." );
			}

			return $node;
		}

		/**
		 * The values an `enum` allows, or null when it is not a non-empty list
		 * of strings. Stored values are strings, so 2 is written '2'.
		 *
		 * Examples:
		 *   choices( array( 'show', 'hide', 'show' ) ) // array( 'show', 'hide' )
		 *   choices( array( 1, 2 ) )                   // null (non-string item)
		 *   choices( array() )                         // null (empty)
		 *
		 * @param mixed $value The entry's `enum`.
		 * @return string[]|null
		 */
		private static function choices( $value ) {
			if ( ! is_array( $value ) || empty( $value ) ) {
				return null;
			}

			foreach ( $value as $choice ) {
				if ( ! is_string( $choice ) ) {
					return null;
				}
			}

			return array_values( array_unique( $value ) );
		}

		/**
		 * Whether a sanitized value is one a leaf allows: any value when the leaf
		 * has no `enum`, else one of its values (compared as strings).
		 *
		 * @param array $node  A leaf node.
		 * @param mixed $value The sanitized value.
		 * @return bool
		 */
		public static function allows( $node, $value ) {
			if ( ! is_array( $node ) || ! isset( $node['enum'] ) || ! is_array( $node['enum'] ) ) {
				return true;
			}

			return is_scalar( $value ) && in_array( (string) $value, $node['enum'], true );
		}

		/**
		 * An object with named keys, and optionally keys matching a pattern.
		 *
		 * @param array $properties key => node.
		 * @param array $patterns   pattern => node, for generated keys.
		 * @return array
		 */
		public static function object_node( $properties, $patterns = array() ) {
			return array(
				'type'              => 'object',
				'properties'        => (array) $properties,
				'patternProperties' => (array) $patterns,
			);
		}

		/**
		 * An object node from a key => entry list: how option groups are written.
		 *
		 * A value is an entry ('list' => entry, 'keys' => key => entry, or leaf
		 * words), a node built elsewhere, or a sanitizer name. A ^key is a
		 * pattern for generated keys (agent_1, set_2, …); its `default` seeds
		 * those keys on this object. See dev/docs/developer-reference/settings-schema.md.
		 *
		 * @param array $entries key => entry, node or sanitizer; or a list of keys.
		 * @return array
		 */
		public static function from_entries( $entries ) {
			$properties = array();
			$patterns   = array();
			$defaults   = array();

			foreach ( (array) $entries as $key => $entry ) {
				// A list of names, array( 'key', 'value' ): plain-text keys.
				if ( is_int( $key ) ) {
					$properties[ (string) $entry ] = self::leaf_node();
					continue;
				}

				if ( 0 !== strpos( $key, '^' ) ) {
					$properties[ $key ] = self::from_entry( $entry );
					continue;
				}

				// A pattern's default seeds generated keys (field_1, …) on this object, not on every matched key.
				if ( is_array( $entry ) && ! self::is_node( $entry ) && array_key_exists( 'default', $entry ) ) {
					$defaults = array_merge( $defaults, (array) $entry['default'] );
					unset( $entry['default'] );
				}

				$patterns[ $key ] = self::from_entry( $entry );
			}

			$node = self::object_node( $properties, $patterns );

			if ( ! empty( $defaults ) ) {
				$node['default'] = $defaults;
			}

			return $node;
		}

		/**
		 * The node one entry makes (see from_entries()).
		 *
		 * Examples:
		 *   from_entry( array( 'list' => array( 'sanitize' => 'ctc_sanitize_whatsapp_number' ) ) ) // ht_ctc_chat_options.r_nums
		 *   from_entry( array( 'keys' => array( 'global_display' => array( 'default' => 'show' ) ) ) ) // ht_ctc_group.display
		 *   from_entry( array( 'sanitize' => 'ctc_sanitize_normalize_css_suffix', 'default' => '16px' ) ) // ht_ctc_s1.s1_icon_size
		 *
		 * @param array|string $entry Entry, sanitizer name, or node.
		 * @return array
		 */
		private static function from_entry( $entry ) {
			if ( self::is_node( $entry ) ) {
				return $entry;
			}

			if ( ! is_array( $entry ) ) {
				return self::leaf_node( $entry );
			}

			if ( array_key_exists( 'list', $entry ) && array_key_exists( 'keys', $entry ) ) {
				self::wrong( "An entry is either a 'list' or a block of 'keys', not both." );
				unset( $entry['keys'] );
			}

			if ( array_key_exists( 'list', $entry ) ) {
				$item = $entry['list'];
				unset( $entry['list'] );

				return self::apply(
					array(
						'type'  => 'array',
						'items' => self::from_entry( $item ),
					),
					$entry
				);
			}

			if ( array_key_exists( 'keys', $entry ) ) {
				$block = self::from_entries( $entry['keys'] );
				unset( $entry['keys'] );

				// A block's own default wins over its patterns' defaults.
				if ( isset( $block['default'] ) && isset( $entry['default'] ) && is_array( $entry['default'] ) ) {
					$entry['default'] = array_merge( $block['default'], $entry['default'] );
				}

				return self::apply( $block, $entry );
			}

			return self::leaf_node( $entry );
		}

		/**
		 * The value a node starts with, read back out of the tree: a leaf's or
		 * list's own default; for an object, its named keys' defaults gathered
		 * into one array.
		 *
		 * Null when there is none, so a key with no default is left out
		 * rather than stored empty.
		 *
		 * @param array $node A node.
		 * @return mixed
		 */
		public static function defaults_of( $node ) {

			if ( ! is_array( $node ) || ! isset( $node['type'] ) ) {
				return null;
			}

			$own = array_key_exists( 'default', $node ) ? $node['default'] : null;

			if ( 'object' !== $node['type'] || ( null !== $own && ! is_array( $own ) ) || empty( $node['properties'] ) ) {
				return $own;
			}

			$out = is_array( $own ) ? $own : array();

			foreach ( isset( $node['properties'] ) ? (array) $node['properties'] : array() as $key => $child ) {
				$value = self::defaults_of( $child );

				if ( null !== $value && ! array_key_exists( $key, $out ) ) {
					$out[ $key ] = $value;
				}
			}

			return ( empty( $out ) && null === $own ) ? null : $out;
		}

		/**
		 * The translatable strings in a stored value: string name => text, for
		 * every leaf with a `translate` name that holds a non-empty value.
		 *
		 * In the name, `{key}` is the key itself and `{parent}` the key it sits
		 * in (for keys a pattern generates): 'greetings_form_{parent}_name'.
		 *
		 * @param array    $node  A node.
		 * @param mixed    $value The value stored at it.
		 * @param string[] $path  Keys down to $node (internal).
		 * @return string[] name => text.
		 */
		public static function translatable_strings( $node, $value, $path = array() ) {

			if ( self::is_leaf( $node ) ) {
				if ( empty( $node['translate'] ) || ! is_scalar( $value ) || '' === (string) $value ) {
					return array();
				}

				$count = count( $path );
				$name  = strtr(
					$node['translate'],
					array(
						'{key}'    => ( $count > 0 ) ? $path[ $count - 1 ] : '',
						'{parent}' => ( $count > 1 ) ? $path[ $count - 2 ] : '',
					)
				);

				return array( $name => (string) $value );
			}

			if ( ! is_array( $value ) ) {
				return array();
			}

			$out = array();

			foreach ( $value as $key => $child_value ) {
				$child = self::child( $node, $key );

				if ( null !== $child ) {
					// array_replace, not array_merge: a name can be numeric.
					$out = array_replace( $out, self::translatable_strings( $child, $child_value, array_merge( $path, array( (string) $key ) ) ) );
				}
			}

			return $out;
		}

		/**
		 * The node a key holds inside a node, or null when the node has no
		 * place for that key.
		 *
		 * A named property wins over a pattern. A list's keys are indexes.
		 *
		 * @param array      $node A node.
		 * @param string|int $key  Key.
		 * @return array|null
		 */
		public static function child( $node, $key ) {

			if ( ! is_array( $node ) || ! isset( $node['type'] ) ) {
				return null;
			}

			$key = (string) $key;

			if ( 'array' === $node['type'] ) {
				return ( ctype_digit( $key ) && isset( $node['items'] ) && is_array( $node['items'] ) ) ? $node['items'] : null;
			}

			if ( 'object' !== $node['type'] || '' === $key ) {
				return null;
			}

			if ( ! empty( $node['properties'] ) && isset( $node['properties'][ $key ] ) && is_array( $node['properties'][ $key ] ) ) {
				return $node['properties'][ $key ];
			}

			if ( ! empty( $node['patternProperties'] ) ) {
				foreach ( $node['patternProperties'] as $pattern => $child ) {
					if ( is_array( $child ) && self::matches( $pattern, $key ) ) {
						return $child;
					}
				}
			}

			return null;
		}

		/**
		 * The node at a path, or null.
		 *
		 * @param array    $node Root node.
		 * @param string[] $path Keys from the root, e.g. [ 'widgets', 'w_1', 'name' ].
		 * @return array|null
		 */
		public static function at( $node, $path ) {
			foreach ( (array) $path as $key ) {
				$node = self::child( $node, $key );

				if ( null === $node ) {
					return null;
				}
			}

			return $node;
		}

		/**
		 * Whether a node is a leaf (holds one value, not a collection).
		 *
		 * @param array|null $node A node.
		 * @return bool
		 */
		public static function is_leaf( $node ) {
			return is_array( $node ) && isset( $node['type'] ) && 'string' === $node['type'];
		}

		/**
		 * Every path in a tree that holds a list, with `*` for any id or index:
		 *
		 *   [ [ 'widget_order' ], [ 'widgets', '*', 'channel_order' ], … ]
		 *
		 * A save replaces a list whole and merges everything else key by key
		 * (here and in the admin), so these paths are how both sides tell a
		 * list from a map.
		 *
		 * @param array    $node   A node.
		 * @param string[] $prefix Path of $node (internal).
		 * @return array[] Paths, each a list of keys.
		 */
		public static function list_paths( $node, $prefix = array() ) {

			if ( ! is_array( $node ) || ! isset( $node['type'] ) ) {
				return array();
			}

			if ( 'array' === $node['type'] ) {
				$items = isset( $node['items'] ) ? self::list_paths( $node['items'], array_merge( $prefix, array( '*' ) ) ) : array();
				return array_merge( array( $prefix ), $items );
			}

			if ( 'object' !== $node['type'] ) {
				return array();
			}

			$out        = array();
			$properties = isset( $node['properties'] ) ? (array) $node['properties'] : array();
			$patterns   = isset( $node['patternProperties'] ) ? (array) $node['patternProperties'] : array();

			foreach ( $properties as $key => $child ) {
				$child_path  = array_merge( $prefix, array( (string) $key ) );
				$child_paths = self::list_paths( $child, $child_path );
				$out         = array_merge( $out, $child_paths );
			}

			// Every pattern's keys share one '*' segment.
			$pattern_path = array_merge( $prefix, array( '*' ) );
			foreach ( $patterns as $child ) {
				$child_paths = self::list_paths( $child, $pattern_path );
				$out         = array_merge( $out, $child_paths );
			}

			// Two patterns at one level can name the same path.
			return array_values( array_unique( $out, SORT_REGULAR ) );
		}

		/**
		 * Whether a path is one of the list paths (see list_paths()).
		 *
		 * @param array[]  $lists List paths.
		 * @param string[] $path  Keys from the group's top.
		 * @return bool
		 */
		public static function is_list_at( $lists, $path ) {
			$path  = array_values( (array) $path );
			$count = count( $path );

			foreach ( (array) $lists as $list ) {
				if ( ! is_array( $list ) || count( $list ) !== $count ) {
					continue;
				}

				$list = array_values( $list );
				$same = true;

				foreach ( $list as $i => $key ) {
					if ( '*' !== $key && (string) $key !== (string) $path[ $i ] ) {
						$same = false;
						break;
					}
				}

				if ( $same ) {
					return true;
				}
			}

			return false;
		}

		/**
		 * Whether a key matches a pattern. Patterns carry no delimiters, as in
		 * JSON Schema, so they read the same in PHP and JavaScript. The D modifier
		 * keeps that true: without it PHP's `$` also matches before a final
		 * newline, so `^set_\d+$` would let "set_1\n" in as a key.
		 *
		 * @param string $pattern Pattern.
		 * @param string $key     Key.
		 * @return bool
		 */
		public static function matches( $pattern, $key ) {
			return 1 === @preg_match( '#' . str_replace( '#', '\#', (string) $pattern ) . '#D', (string) $key ); // phpcs:ignore WordPress.PHP.NoSilencedErrors.Discouraged -- a malformed add-on pattern must refuse its keys, not fatal the save.
		}

		/**
		 * Report a mistake in how a tree is written.
		 *
		 * @param string $message What is wrong.
		 * @return void
		 */
		private static function wrong( $message ) {
			// Shows or logs only under WP_DEBUG; WordPress checks that itself.
			if ( function_exists( '_doing_it_wrong' ) ) {
				_doing_it_wrong( __CLASS__, esc_html( $message ), '4.49' );
			}

			// Logs only in debug mode (HT_CTC_DEBUG_MODE, or WP_DEBUG + WP_DEBUG_LOG).
			if ( class_exists( 'HT_CTC_Utils' ) ) {
				HT_CTC_Utils::debug_log( __CLASS__ . ': ' . $message );
			}
		}
	}

} // END class_exists check
