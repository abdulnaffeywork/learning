<?php
/**
 * Data Processor
 *
 * @package Click_To_Chat
 * @subpackage API
 * @since 4.41
 */

if ( ! defined( 'ABSPATH' ) ) {
	exit;
}

require_once HT_CTC_PLUGIN_DIR . 'new/inc/commons/class-ht-ctc-schema.php';

if ( ! class_exists( 'HT_CTC_Data_Processor' ) ) {

	/**
	 * Data processor class.
	 *
	 * One save rule (apply_patch()): null unsets, an object merges key by key,
	 * a value at a list path replaces whole, anything else is set. A key the
	 * patch does not name is never touched. The admin's applyPatch()
	 * (SettingsStore.js) follows the same rule; tests/fixtures/save-semantics.json
	 * pins both. See dev/docs/developer-reference/settings-sync-lifecycle.md.
	 */
	class HT_CTC_Data_Processor {

		/**
		 * Maximum nesting depth processed while merging settings into existing options.
		 *
		 * The sanitizer already caps depth; this guards any other caller.
		 *
		 * @var int
		 */
		const MAX_MERGE_DEPTH = 15;

		/**
		 * The values WordPress compared in the last update_option(), per option.
		 *
		 * @var array { option => array( new value, stored value ) }
		 */
		private $compared = array();

		/**
		 * Store one option group; false only when the write failed.
		 *
		 * WordPress's update_option() also returns false for an unchanged value,
		 * judged after the pre_update_option filters (which can hand back the stored
		 * value). So the pair it compares is recorded at the last filter step,
		 * and only a real failure is false.
		 *
		 * @param string $group Option name.
		 * @param array  $value Value to store.
		 * @return bool
		 */
		protected function update_group( $group, $value ) {
			unset( $this->compared[ $group ] );

			// Other plugins' hooks can throw: that is a failed write, never a fatal.
			add_filter( 'pre_update_option', array( $this, 'record_compared' ), PHP_INT_MAX, 3 );
			try {
				$ok = update_option( $group, $value );
			} catch ( Exception $e ) {
				$this->log_throw( $group, $e );
				return false;
			} catch ( Throwable $e ) { // PHP 7+ errors (TypeError, …); never matches on PHP 5.6.
				$this->log_throw( $group, $e );
				return false;
			} finally {
				remove_filter( 'pre_update_option', array( $this, 'record_compared' ), PHP_INT_MAX );
			}

			if ( $ok || ! isset( $this->compared[ $group ] ) ) {
				return $ok;
			}

			// Same comparison as update_option(): new value, stored value.
			$new = $this->compared[ $group ][0];
			$old = $this->compared[ $group ][1];
			return $new === $old || maybe_serialize( $new ) === maybe_serialize( $old );
		}

		/**
		 * Log what a hook threw while update_group() stored a group.
		 *
		 * @param string              $group Option name.
		 * @param Exception|Throwable $e     What was thrown.
		 */
		private function log_throw( $group, $e ) {
			if ( class_exists( 'HT_CTC_Utils' ) ) {
				HT_CTC_Utils::debug_log(
					'save_settings_to_db: update_option threw',
					array(
						'group' => $group,
						'error' => $e->getMessage(),
					)
				);
			}
		}

		/**
		 * Filter callback for update_group(); public only because WordPress calls it.
		 *
		 * @internal
		 * @param mixed  $value     Value about to be stored (after other filters).
		 * @param string $option    Option name.
		 * @param mixed  $old_value Stored value.
		 * @return mixed The value, unchanged.
		 */
		public function record_compared( $value, $option, $old_value ) {
			$this->compared[ $option ] = array( $value, $old_value );
			return $value;
		}

		/**
		 * Apply a sanitized patch to the stored option groups, and store them.
		 *
		 * @param array $patch Sanitized patch { option_group => partial value }, as
		 *                     produced by HT_CTC_Sanitizer::sanitize_patch().
		 * @return array|WP_Error { message, saved_groups, removed, settings }.
		 */
		public function save_settings_to_db( $patch ) {
			$saved_groups      = array();
			$saved_groups_data = array();
			$previous          = array();
			$removed_paths     = array();
			$errors            = array();

			if ( ! is_array( $patch ) ) {
				$patch = array();
			}

			// Defense in depth: the sanitizer already drops unknown groups.
			if ( class_exists( 'HT_CTC_Utils' ) ) {
				HT_CTC_Utils::load_class( 'new/inc/commons/class-ht-ctc-settings-data.php', 'HT_CTC_Settings_Data' );
			}
			$allowed_groups = class_exists( 'HT_CTC_Settings_Data' ) ? HT_CTC_Settings_Data::get_group_names() : array();

			foreach ( $patch as $group => $value ) {

				if ( ! in_array( $group, $allowed_groups, true ) ) {
					if ( class_exists( 'HT_CTC_Utils' ) ) {
						HT_CTC_Utils::debug_log(
							'save_settings_to_db: skipped non-allowed group',
							array( 'group' => $group )
						);
					}
					continue;
				}

				// Anything but an object would replace the whole group.
				if ( ! is_array( $value ) ) {
					continue;
				}

				$existing = get_option( $group, array() );
				if ( ! is_array( $existing ) ) {
					$existing = array();
				}
				$previous[ $group ] = $existing;

				$applied = array();
				$lists   = class_exists( 'HT_CTC_Settings_Data' ) ? HT_CTC_Schema::list_paths( HT_CTC_Settings_Data::get_schema( $group ) ) : array();
				$merged  = $this->apply_patch( $existing, $value, $lists, $applied );

				// Deletions that unset something, echoed back in `removed`.
				if ( ! empty( $applied ) ) {
					$removed_paths[ $group ] = $applied;
				}

				$merged = $this->normalize_structure( $merged );

				$ok = $this->update_group( $group, $merged );

				if ( ! $ok ) {
					if ( class_exists( 'HT_CTC_Utils' ) ) {
						HT_CTC_Utils::debug_log(
							'save_settings_to_db: update_option failed',
							array( 'group' => $group )
						);
					}
					$errors[] = $group;
				} else {
					$saved_groups[] = $group;
				}

				// Read back: pre_update_option_* filters may have changed it, and
				// the admin compares every later edit against this.
				$stored                      = get_option( $group, $merged );
				$saved_groups_data[ $group ] = is_array( $stored ) ? $stored : $merged;
			}

			// Groups whose stored value changed, judged from the database, not
			// the error list: a group stored before a failure still gets its
			// after-save work (cache purge, translations).
			$changed = array();
			foreach ( $saved_groups_data as $group => $stored ) {
				if ( $stored !== $previous[ $group ] ) {
					$changed[ $group ] = $stored;
				}
			}

			if ( ! empty( $changed ) ) {
				/**
				 * Fires once after a save changed stored option groups. Like
				 * WordPress's update_option_{$option}, for every group the save
				 * changed at once; not fired when it changed nothing.
				 *
				 * @since 4.49 Passes $saved and $previous (before: no arguments,
				 *             and fired on every save).
				 *
				 * @param array $saved    { group => value } as stored now, read back
				 *                        after the pre_update_option_* filters.
				 * @param array $previous { group => value } as stored before the patch
				 *                        was applied (a group the save created holds
				 *                        its seeded defaults here).
				 */
				do_action( 'ht_ctc_ah_admin_after_save_settings', $changed, array_intersect_key( $previous, $changed ) );
			}

			if ( ! empty( $errors ) ) {
				// The groups that did store ride along (the handler adds their
				// revisions), or the admin's next save would be a false conflict.
				return new WP_Error(
					'save_failed',
					'Could not save settings for: ' . implode( ', ', $errors ),
					array(
						'status'       => 500,
						'failed'       => $errors,
						'saved_groups' => $saved_groups,
						'settings'     => array_intersect_key( $saved_groups_data, array_flip( $saved_groups ) ),
					)
				);
			}

			$response = array(
				'message'      => __( 'Settings saved successfully.', 'click-to-chat-for-whatsapp' ),
				'saved_groups' => $saved_groups,
				// e.g. { ht_ctc_chat_options: [ "hide_mobile", "display[home]" ] }.
				'removed'      => $removed_paths,
				'settings'     => $saved_groups_data,
			);

			return $response;
		}

		/**
		 * Apply a patch to an option value: the nulls delete first, then what is
		 * left is merged in, and what sits at a list path is replaced whole.
		 *
		 * Deleting first means a key the patch both deletes inside and sets
		 * (an object holding a null and a value) ends up with the value, and an
		 * object of only deletions deletes without setting anything.
		 *
		 * @param array   $existing The stored value.
		 * @param array   $patch    The sanitized patch for this group.
		 * @param array[] $lists    The group's list paths (HT_CTC_Schema::list_paths()).
		 * @param array   $applied  Optional, by reference. Filled with the deletions
		 *                          that unset a key, in bracket notation
		 *                          ('display[home]') — echoed back in the response.
		 * @return array The value after the patch.
		 */
		public function apply_patch( $existing, $patch, $lists = array(), &$applied = array() ) {

			$value = is_array( $existing ) ? $existing : array();

			if ( ! is_array( $patch ) ) {
				return $value;
			}

			$this->apply_deletions( $value, $patch, $lists, array(), $applied );

			return $this->merge_recursive( $value, $this->without_deletions( $patch, $lists, array() ), $lists, array() );
		}

		/**
		 * Unset what a patch's nulls name, in place. An object is walked into
		 * where the value holds one too; a list is a value, never walked into;
		 * a missing key, or one holding a plain value, deletes nothing.
		 *
		 * @param array    $value   The value (by reference).
		 * @param array    $patch   The patch at this level.
		 * @param array[]  $lists   List paths.
		 * @param string[] $path    Path of this level.
		 * @param array    $applied By reference. Paths that unset a key.
		 */
		protected function apply_deletions( &$value, $patch, $lists, $path, &$applied ) {

			if ( count( $path ) > self::MAX_MERGE_DEPTH ) {
				return;
			}

			foreach ( $patch as $key => $next ) {

				if ( ! array_key_exists( $key, $value ) ) {
					continue;
				}

				$at = array_merge( $path, array( (string) $key ) );

				if ( null === $next ) {
					unset( $value[ $key ] );
					$applied[] = self::brackets( $at );
					continue;
				}

				if ( is_array( $next ) && is_array( $value[ $key ] ) && ! HT_CTC_Schema::is_list_at( $lists, $at ) ) {
					$this->apply_deletions( $value[ $key ], $next, $lists, $at, $applied );
				}
			}
		}

		/**
		 * A patch without its nulls: what it sets. An object that held nothing
		 * but deletions sets nothing; an object sent empty stays (it merges
		 * nothing). A list is a value whole.
		 *
		 * @param array    $patch The patch at this level.
		 * @param array[]  $lists List paths.
		 * @param string[] $path  Path of this level.
		 * @return array
		 */
		protected function without_deletions( $patch, $lists, $path ) {

			$out = array();

			if ( count( $path ) > self::MAX_MERGE_DEPTH ) {
				return $out;
			}

			foreach ( $patch as $key => $next ) {

				if ( null === $next ) {
					continue;
				}

				$at = array_merge( $path, array( (string) $key ) );

				if ( ! is_array( $next ) || HT_CTC_Schema::is_list_at( $lists, $at ) ) {
					$out[ $key ] = $next;
					continue;
				}

				$child = $this->without_deletions( $next, $lists, $at );

				if ( ! empty( $child ) || empty( $next ) ) {
					$out[ $key ] = $child;
				}
			}

			return $out;
		}

		/**
		 * Merge a (partial) patch into the stored value.
		 *
		 * Only what changed is sent, so an object merges key by key and its
		 * untouched siblings stay. A list is sent complete and replaces the
		 * stored one, so a deleted or reordered row persists. Which is which
		 * comes from the group's schema ($lists), not from how the keys look:
		 * a map keyed by numbers merges, a list stays a list when it is empty.
		 *
		 * @param array    $existing   The current value at this level.
		 * @param array    $new_values New (partial) values.
		 * @param array[]  $lists      List paths.
		 * @param string[] $path       Path of this level.
		 * @return array The merged array.
		 */
		protected function merge_recursive( $existing, $new_values, $lists = array(), $path = array() ) {
			$merged = is_array( $existing ) ? $existing : array();

			if ( count( $path ) > self::MAX_MERGE_DEPTH ) {
				return $merged;
			}

			foreach ( $new_values as $key => $value ) {

				$at = array_merge( $path, array( (string) $key ) );

				if ( ! is_array( $value ) || HT_CTC_Schema::is_list_at( $lists, $at ) ) {
					$merged[ $key ] = $value;
					continue;
				}

				$merged[ $key ] = $this->merge_recursive( isset( $merged[ $key ] ) ? $merged[ $key ] : array(), $value, $lists, $at );
			}

			return $merged;
		}

		/**
		 * A path in bracket notation: [ 'display', 'home' ] → 'display[home]'.
		 *
		 * @param string[] $path Keys.
		 * @return string
		 */
		private static function brackets( $path ) {
			$out = (string) array_shift( $path );

			foreach ( $path as $key ) {
				$out .= '[' . $key . ']';
			}

			return $out;
		}

		/**
		 * Normalize data structure by recursively converting objects to arrays.
		 *
		 * @param mixed $value The value to normalize.
		 * @return mixed The normalized value.
		 */
		protected function normalize_structure( $value ) {

			if ( is_array( $value ) ) {
				foreach ( $value as $k => $v ) {
					$value[ $k ] = $this->normalize_structure( $v );
				}
				return $value;
			}

			if ( is_object( $value ) ) {
				return $this->normalize_structure( (array) $value );
			}

			return $value;
		}
	}

}
