<?php
/**
 * HT_CTC_Sanitizer
 *
 * Sanitizes the patch a save applies (HT_CTC_Settings_Handler::save())
 * against each option group's schema tree (HT_CTC_Settings_Data::get_schema()).
 *
 * One walk, node by node: a key is kept only where the tree has a place for
 * it (a property, or a key matching a pattern); a leaf is run through the
 * sanitizer its node names (default sanitize_text_field()) and checked
 * against its `enum`. A wrong kind of value is dropped. A null deletes its
 * key and is never sanitized; inside a list (saved whole) it is dropped.
 *
 * Whatever is dropped is reported ($rejected), so a dropped value is never
 * answered with a plain success.
 *
 * @package Click_To_Chat
 * @subpackage API
 * @since 4.41
 */

if ( ! defined( 'ABSPATH' ) ) {
	exit;
}

if ( ! class_exists( 'HT_CTC_Sanitizer' ) ) {

	/**
	 * Settings payload sanitizer.
	 */
	class HT_CTC_Sanitizer {

		/**
		 * Maximum nesting depth processed while sanitizing a settings payload.
		 *
		 * A schema tree bounds the depth on its own; this guards against a
		 * schema an add-on builds recursively by mistake.
		 *
		 * @var int
		 */
		const MAX_RECURSION_DEPTH = 12;

		/**
		 * Default leaf sanitizer used when the schema declares none for a field.
		 *
		 * @var string
		 */
		const DEFAULT_CALLBACK = 'sanitize_text_field';

		/**
		 * Sanitizer method names this class is allowed to dispatch to.
		 *
		 * Defense in depth: sanitize_leaf() only invokes a callback that appears here
		 * AND exists as a method, so a schema / add-on mistake can't reach an
		 * unintended (e.g. private) method. Add 'ctc_sanitize_color' here when that
		 * method is uncommented (gradient color picker).
		 *
		 * @var string[]
		 */
		private static $allowed_sanitizers = array(
			'sanitize_text_field',
			'sanitize_textarea_field',
			'ctc_sanitize_emoji_text',
			'ctc_sanitize_emoji_textarea',
			'ctc_sanitize_text_editor',
			'ctc_sanitize_custom_css',
			'ctc_sanitize_url',
			'ctc_sanitize_whatsapp_number',
			'ctc_sanitize_normalize_css_suffix',
			// 'ctc_sanitize_color', // enable with ctc_sanitize_color() (gradient color picker).
		);

		/**
		 * Sanitize a patch: { option_group => partial value } (the request
		 * shape: dev/docs/developer-reference/settings-sync-lifecycle.md).
		 *
		 * Drops a group not in $allowed_groups, a group with no schema, and a
		 * group sent as anything but an object (a save never deletes or
		 * replaces a whole group). Everything refused goes in $rejected:
		 *
		 *   { group => [ { path: [ 'widgets', 'w_1', 'x' ], reason: 'unknown' } ] }
		 *
		 *   unknown  the schema has no place for the key (or no schema for the group);
		 *   type     a collection where a value belongs, a value where a
		 *            collection belongs, or a null inside a list;
		 *   enum     a value, once sanitized, that is not one of its leaf's
		 *            `enum` values;
		 *   depth    nested deeper than MAX_RECURSION_DEPTH.
		 *
		 * A path is the keys below the group. A value a leaf sanitizer changed
		 * (tags stripped, say) was accepted, and is not reported.
		 *
		 * @param array $patch          { option_group => partial value }, unslashed.
		 * @param array $allowed_groups Allowed top-level option group names.
		 * @param array $rejected       Optional, by reference: what was refused, as above.
		 * @return array The sanitized patch, keyed by allowed option group.
		 */
		public static function sanitize_patch( $patch, $allowed_groups = array(), &$rejected = array() ) {

			$rejected = array();

			if ( ! is_array( $patch ) ) {
				return array();
			}

			self::ensure_settings_data_loaded();

			$sanitized = array();

			foreach ( $patch as $group => $value ) {

				$group = (string) $group;
				$node  = null;
				$refs  = array();

				// Fail closed: a group not allow-listed gets no schema.
				if ( in_array( $group, (array) $allowed_groups, true ) && class_exists( 'HT_CTC_Settings_Data' ) ) {
					$node = HT_CTC_Settings_Data::get_schema( $group );
				}

				if ( null === $node ) {
					self::reject( $refs, array(), 'unknown' );
				} elseif ( ! is_array( $value ) ) {
					self::reject( $refs, array(), 'type' );
				} elseif ( ! is_array( $node ) || ! isset( $node['type'] ) || 'object' !== $node['type'] ) {
					self::reject( $refs, array(), 'unknown' );
				} else {
					$sanitized[ $group ] = self::sanitize_object( $value, $node, array(), 0, $refs );
				}

				if ( $refs ) {
					$rejected[ $group ] = $refs;
				}
			}

			return $sanitized;
		}

		/**
		 * Record one refused path.
		 *
		 * @param array    $rejected By reference: the group's list of refusals.
		 * @param string[] $path     Keys below the group.
		 * @param string   $reason   'unknown' | 'type' | 'enum' | 'depth'.
		 */
		private static function reject( &$rejected, $path, $reason ) {
			$rejected[] = array(
				'path'   => array_map( 'strval', array_values( $path ) ),
				'reason' => $reason,
			);
		}

		/**
		 * Sanitize one value against its node.
		 *
		 * @param mixed    $value    The value sent.
		 * @param array    $node     Its schema node.
		 * @param string   $key      Name of the nearest named key, handed to key-aware
		 *                           sanitizers (a list item has none of its own).
		 * @param string[] $path     Keys below the group, for the report.
		 * @param int      $depth    Current depth.
		 * @param bool     $kept     By reference: false when the value is refused.
		 * @param array    $rejected By reference: the group's refusals.
		 * @return mixed The sanitized value.
		 */
		private static function sanitize_node( $value, $node, $key, $path, $depth, &$kept, &$rejected ) {

			$kept = false;
			$type = ( is_array( $node ) && isset( $node['type'] ) ) ? $node['type'] : '';

			if ( 'string' === $type ) {
				if ( ! is_scalar( $value ) ) {
					self::reject( $rejected, $path, 'type' );
					return null;
				}

				$clean = self::sanitize_leaf( $value, isset( $node['sanitize'] ) ? $node['sanitize'] : '', $key );

				if ( ! HT_CTC_Schema::allows( $node, $clean ) ) {
					self::reject( $rejected, $path, 'enum' );
					return null;
				}

				$kept = true;
				return $clean;
			}

			if ( 'object' !== $type && 'array' !== $type ) {
				self::reject( $rejected, $path, 'unknown' );
				return null;
			}

			if ( ! is_array( $value ) ) {
				self::reject( $rejected, $path, 'type' );
				return null;
			}

			if ( $depth > self::MAX_RECURSION_DEPTH ) {
				self::reject( $rejected, $path, 'depth' );
				return null;
			}

			if ( 'object' === $type ) {
				$clean = self::sanitize_object( $value, $node, $path, $depth, $rejected );
			} else {
				$clean = self::sanitize_list( $value, $node, $key, $path, $depth, $rejected );
			}

			/*
			 * A collection that held keys and lost all of them here is dropped,
			 * not kept empty: an empty list replaces the stored one whole, so a
			 * list of refused items would wipe what is stored (and an emptied
			 * object would only add an empty key). Its keys are reported each.
			 */
			if ( ! is_array( $clean ) || ( empty( $clean ) && ! empty( $value ) ) ) {
				return null;
			}

			$kept = true;
			return $clean;
		}

		/**
		 * Sanitize an object: each key kept only where the node has a place for it.
		 *
		 * @param array    $value    The value sent.
		 * @param array    $node     An object node.
		 * @param string[] $path     Keys below the group.
		 * @param int      $depth    Current depth.
		 * @param array    $rejected By reference: the group's refusals.
		 * @return array The sanitized object.
		 */
		private static function sanitize_object( $value, $node, $path, $depth, &$rejected ) {

			$out = array();

			foreach ( (array) $value as $raw_key => $child_value ) {

				// Matched exactly, never cleaned up first: a key changed on its
				// way in (a.b → ab) would write, or delete, a different key.
				$child_key  = (string) $raw_key;
				$child_path = array_merge( $path, array( $child_key ) );
				$child_node = HT_CTC_Schema::child( $node, $child_key );

				if ( null === $child_node ) {
					self::reject( $rejected, $child_path, 'unknown' );
					continue;
				}

				// A null deletes its key: kept as is, never sanitized.
				if ( null === $child_value ) {
					$out[ $child_key ] = null;
					continue;
				}

				$clean = self::sanitize_node( $child_value, $child_node, $child_key, $child_path, $depth + 1, $kept, $rejected );

				if ( $kept ) {
					$out[ $child_key ] = $clean;
				}
			}

			return $out;
		}

		/**
		 * Sanitize a list: every item against the list's item node.
		 *
		 * The indexes are kept as sent: some lists are keyed by the time a row
		 * was added, and the order they are read in is the order they hold.
		 *
		 * @param array    $value    The value sent.
		 * @param array    $node     A list node.
		 * @param string   $key      The list's own key, for its items' sanitizer.
		 * @param string[] $path     Keys below the group.
		 * @param int      $depth    Current depth.
		 * @param array    $rejected By reference: the group's refusals.
		 * @return array The sanitized list.
		 */
		private static function sanitize_list( $value, $node, $key, $path, $depth, &$rejected ) {

			$out = array();

			foreach ( (array) $value as $index => $item ) {

				$item_path = array_merge( $path, array( (string) $index ) );
				$item_node = HT_CTC_Schema::child( $node, $index );

				if ( null === $item_node ) {
					self::reject( $rejected, $item_path, 'unknown' );
					continue;
				}

				// A list is saved whole, so a null in it deletes nothing (reject as 'type').
				if ( null === $item ) {
					self::reject( $rejected, $item_path, 'type' );
					continue;
				}

				$clean = self::sanitize_node( $item, $item_node, $key, $item_path, $depth + 1, $kept, $rejected );

				if ( $kept ) {
					$out[ $index ] = $clean;
				}
			}

			return $out;
		}

		/**
		 * Sanitize one value with a named sanitizer.
		 *
		 * Defense in depth: a name that is not allow-listed, or not a method of
		 * this class, falls back to the default, so a schema or add-on mistake
		 * can never reach an unintended (e.g. private) method.
		 *
		 * @param mixed  $value    The value to sanitize.
		 * @param string $sanitize Sanitizer method name; '' for the default.
		 * @param string $key      Field key, for key-aware sanitizers (CSS length
		 *                         defaults).
		 * @return mixed Sanitized value.
		 */
		public static function sanitize_leaf( $value, $sanitize = '', $key = '' ) {

			$callback = ( is_string( $sanitize ) && '' !== $sanitize ) ? $sanitize : self::DEFAULT_CALLBACK;

			if ( ! in_array( $callback, self::$allowed_sanitizers, true ) || ! method_exists( self::class, $callback ) ) {
				$callback = self::DEFAULT_CALLBACK;
			}

			return self::$callback( $value, (string) $key );
		}

		/**
		 * Ensure HT_CTC_Settings_Data is loaded (it provides per-group schema).
		 *
		 * @return void
		 */
		private static function ensure_settings_data_loaded() {
			if ( ! class_exists( 'HT_CTC_Settings_Data' ) && class_exists( 'HT_CTC_Utils' ) ) {
				HT_CTC_Utils::load_class( 'new/inc/commons/class-ht-ctc-settings-data.php', 'HT_CTC_Settings_Data' );
			}
		}

		/**
		 * Sanitize a key part (option group key or array key).
		 *
		 * E.g. 'ht_ctc_chat_options', 'call_to_action'. Strips everything except
		 * alphanumerics, underscore and hyphen.
		 *
		 * @param string $key The key to sanitize.
		 * @return string
		 */
		public static function sanitize_key( $key ) {
			$key = sanitize_text_field( $key );
			return preg_replace( '/[^a-zA-Z0-9_\-]/', '', $key );
		}

		/*
		 * ---------------------------------------------------------------------
		 * Leaf sanitizers — dispatched by name (see $allowed_sanitizers).
		 * Each accepts ( $value, $key ) so key-aware sanitizers can branch on it.
		 * ---------------------------------------------------------------------
		 */

		/**
		 * Sanitize a text field.
		 *
		 * @param mixed  $value The value to sanitize.
		 * @param string $key   Unused; kept for a uniform sanitizer signature.
		 * @return string
		 */
		public static function sanitize_text_field( $value, $key = '' ) {
			unset( $key );
			return sanitize_text_field( $value );
		}

		/**
		 * Sanitize a textarea field.
		 *
		 * @param mixed  $value The value to sanitize.
		 * @param string $key   Unused; kept for a uniform sanitizer signature.
		 * @return string
		 */
		public static function sanitize_textarea_field( $value, $key = '' ) {
			unset( $key );

			// sanitize_textarea_field() exists since WP 4.7; fall back just in case.
			if ( function_exists( 'sanitize_textarea_field' ) ) {
				return sanitize_textarea_field( $value );
			}

			return sanitize_text_field( $value );
		}

		/**
		 * Sanitize a text field and encode emojis.
		 *
		 * @param mixed  $value The value to sanitize.
		 * @param string $key   Unused; kept for a uniform sanitizer signature.
		 * @return string
		 */
		public static function ctc_sanitize_emoji_text( $value, $key = '' ) {
			unset( $key );
			return self::sanitize_text_field( self::encode_emoji( $value ) );
		}

		/**
		 * Sanitize a textarea field and encode emojis.
		 *
		 * @param mixed  $value The value to sanitize.
		 * @param string $key   Unused; kept for a uniform sanitizer signature.
		 * @return string
		 */
		public static function ctc_sanitize_emoji_textarea( $value, $key = '' ) {
			unset( $key );
			return self::sanitize_textarea_field( self::encode_emoji( $value ) );
		}

		/**
		 * Sanitize editor (TinyMCE / code block) content.
		 *
		 * Pipeline: html_entity_decode → encode_emoji → wp_kses (post) → htmlentities
		 * → sanitize_textarea_field. The decode neutralizes any prior encoding; the
		 * trailing htmlentities adds a second escaping layer over the kses-filtered HTML.
		 *
		 * @param mixed  $value The value to sanitize.
		 * @param string $key   Unused; kept for a uniform sanitizer signature.
		 * @return string
		 */
		public static function ctc_sanitize_text_editor( $value, $key = '' ) {
			unset( $key );

			// Always a string, as every stored value is ('0' stays '0', false becomes '').
			$value = is_scalar( $value ) ? (string) $value : '';

			if ( '' === $value ) {
				return '';
			}

			// Decode first to neutralize any previous encoding, then re-secure.
			$value = html_entity_decode( $value );
			$value = self::encode_emoji( $value );
			$value = wp_kses( $value, wp_kses_allowed_html( 'post' ) );

			// Double-encode the kses-filtered HTML for an extra escaping layer.
			$value = htmlentities( $value );

			return self::sanitize_textarea_field( $value );
		}

		/**
		 * Sanitize custom CSS code.
		 *
		 * @param string $value The CSS code to sanitize.
		 * @param string $key   Unused; kept for a uniform sanitizer signature.
		 * @return string
		 */
		public static function ctc_sanitize_custom_css( $value = '', $key = '' ) {
			unset( $key );

			if ( ! empty( $value ) ) {
				$value = wp_kses( $value, wp_kses_allowed_html( 'post' ) );
			}

			return self::sanitize_textarea_field( $value );
		}

		/**
		 * Sanitize a URL for safe storage.
		 *
		 * Uses esc_url_raw, which validates the scheme (rejecting javascript:/data: and
		 * other dangerous URIs) and storage-safe-encodes the URL. Use this for any URL
		 * field; sanitize_text_field would silently accept malformed/dangerous URIs.
		 *
		 * @param mixed  $value The URL to sanitize.
		 * @param string $key   Unused; kept for a uniform sanitizer signature.
		 * @return string
		 */
		public static function ctc_sanitize_url( $value, $key = '' ) {
			unset( $key );

			if ( ! is_string( $value ) ) {
				return '';
			}

			return esc_url_raw( $value );
		}

		/**
		 * Sanitize and format a WhatsApp phone number.
		 *
		 * @param mixed  $value The number to sanitize.
		 * @param string $key   Unused; kept for a uniform sanitizer signature.
		 * @return string
		 */
		public static function ctc_sanitize_whatsapp_number( $value, $key = '' ) {
			unset( $key );

			$value = self::sanitize_text_field( $value );

			if ( ! class_exists( 'HT_CTC_Formatting' ) && defined( 'HT_CTC_PLUGIN_DIR' ) && file_exists( HT_CTC_PLUGIN_DIR . 'new/inc/commons/class-ht-ctc-formatting.php' ) ) {
				require_once HT_CTC_PLUGIN_DIR . 'new/inc/commons/class-ht-ctc-formatting.php';
			}

			if ( class_exists( 'HT_CTC_Formatting' ) && method_exists( 'HT_CTC_Formatting', 'wa_number' ) ) {
				$value = HT_CTC_Formatting::wa_number( $value );
			}

			return $value;
		}

		/**
		 * Normalize a simple CSS dimension (e.g. 10 -> "10px", "2em" -> "2em").
		 *
		 * Rules:
		 *  - Empty input → key-specific default, else '' .
		 *  - Pure number → append "px".
		 *  - number + known unit (px, em, rem, %, vh, vw) → kept (unit lowercased).
		 *  - number + unknown unit → number + "px".
		 *  - anything else (garbage) → "0px".
		 *
		 * @param mixed  $value The value to normalize.
		 * @param string $key   Field key, used to pick empty-input defaults.
		 * @return string
		 */
		public static function ctc_sanitize_normalize_css_suffix( $value, $key = '' ) {

			$value = self::sanitize_text_field( $value );

			// Strip spaces, as done in the old admin UI.
			$value = str_replace( ' ', '', $value );

			// Empty input → key-specific default, or blank.
			if ( '' === $value ) {
				return self::css_suffix_default( $key );
			}

			// Pure number → add px.
			if ( is_numeric( $value ) ) {
				return $value . 'px';
			}

			$value = trim( (string) $value );

			$allowed_units = array( 'px', 'em', 'rem', '%', 'vh', 'vw' );

			// number (optionally signed/decimal) + alphabetic-or-% unit.
			// e.g. "10.5px" → [ '10.5px', '10.5', 'px' ].
			if ( preg_match( '/^(-?\d+(?:\.\d+)?)([a-z%]+)$/i', $value, $matches ) ) {
				$number = $matches[1];
				$unit   = strtolower( $matches[2] );

				// Known unit kept as-is; any unknown unit (1r, 1e, 1p, …) defaults to px.
				return in_array( $unit, $allowed_units, true ) ? $number . $unit : $number . 'px';
			}

			// Not a number and not number+unit (e.g. "!@#") → zero-pixel safe default.
			return '0px';
		}

		/**
		 * Default value for an empty CSS-dimension field, keyed by field name.
		 *
		 * @param string $key Field key.
		 * @return string Default dimension, or '' when the field has none.
		 */
		private static function css_suffix_default( $key ) {

			// static
			$defaults = array(
				's5_img_height'       => '70px',
				's5_img_width'        => '70px',
				's5_content_height'   => '70px',
				's5_content_width'    => '270px',
				's7_icon_size'        => '24px',
				's7_border_size'      => '12px',
				's7_border_radius'    => '4px',
				'side_1_value'        => '0px',
				'side_2_value'        => '0px',
				'mobile_side_1_value' => '0px',
				'mobile_side_2_value' => '0px',
			);

			return isset( $defaults[ $key ] ) ? $defaults[ $key ] : '';
		}

		/**
		 * Encode 4-byte emoji for database storage.
		 *
		 * Only encodes when DB_CHARSET is utf8 (4-byte emoji need encoding on utf8
		 * tables; utf8mb4 stores them natively).
		 *
		 * @param string $value Value to encode.
		 * @return string
		 */
		private static function encode_emoji( $value ) {
			if ( defined( 'DB_CHARSET' ) && 'utf8' === DB_CHARSET && function_exists( 'wp_encode_emoji' ) ) {
				$value = wp_encode_emoji( $value );
			}
			return $value;
		}

		/**
		 * Sanitize a CSS color value.
		 *
		 * NOTE: Intentionally commented out — not yet wired into the schema.
		 * A gradient color picker is planned (later stage); a strict color sanitizer
		 * would strip gradient values, so until that ships the color fields keep using
		 * the default sanitize_text_field. Their output is already esc_attr-escaped
		 * inside style="" attributes, so enabling this is a robustness/normalization
		 * improvement, not a security fix. When enabled, also add 'ctc_sanitize_color'
		 * to $allowed_sanitizers.
		 *
		 * When enabled, accepts: '', hex (#rgb / #rgba / #rrggbb / #rrggbbaa),
		 * rgb()/rgba()/hsl()/hsla(), and CSS named colors. Anything else -> ''.
		 *
		 * Note (gradient picker): also accept linear-gradient()/radial-gradient()/
		 * conic-gradient() syntax before wiring this in (else gradients get dropped).
		 *
		 * @param mixed  $value The color value to sanitize.
		 * @param string $key   The key associated with the value.
		 * @return string Sanitized color, or '' if not a recognized color.
		 */
		// public static function ctc_sanitize_color( $value, $key = '' ) {
		//
		// unset( $key );
		//
		// if ( ! is_string( $value ) ) {
		// return '';
		// }
		//
		// $value = trim( $value );
		//
		// if ( '' === $value ) {
		// return '';
		// }
		//
		// // Hex: #rgb, #rgba, #rrggbb, #rrggbbaa.
		// if ( preg_match( '/^#([0-9a-fA-F]{3,4}|[0-9a-fA-F]{6}|[0-9a-fA-F]{8})$/', $value ) ) {
		// return $value;
		// }
		//
		// // Functional notations: rgb()/rgba()/hsl()/hsla().
		// if ( preg_match( '/^(rgb|rgba|hsl|hsla)\(\s*[0-9.,%\s\/]+\)$/i', $value ) ) {
		// return $value;
		// }
		//
		// // CSS named colors (e.g. red, transparent, currentColor).
		// if ( preg_match( '/^[a-zA-Z]+$/', $value ) ) {
		// return strtolower( $value );
		// }
		//
		// // Note (gradient picker): accept *-gradient(...) here before enabling.
		//
		// return '';
		// }

		/**
		 * Normalize boolean-ish values: 1 / true / yes / on → true, else false.
		 *
		 * Currently unused. Reserved for future use.
		 *
		 * @param mixed $v The value to normalize.
		 * @return bool
		 */
		// protected function normalize_bool( $v ) {
		// if ( is_bool( $v ) ) {
		// return $v;
		// }
		// $v = is_string( $v ) ? strtolower( $v ) : $v;
		// return in_array( $v, array( 1, '1', 'true', 'yes', 'on' ), true );
		// }
	}

} // END class_exists check
