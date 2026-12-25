<?php
/**
 * Settings Handler
 *
 * @package Click_To_Chat
 * @subpackage API
 * @since 4.41
 */

if ( ! defined( 'ABSPATH' ) ) {
	exit;
}

if ( ! class_exists( 'HT_CTC_Settings_Handler' ) ) {

	/**
	 * Settings handler class.
	 */
	class HT_CTC_Settings_Handler {

		/**
		 * Allowed top-level option groups.
		 *
		 * Populated from HT_CTC_Settings_Data::get_group_names() in the constructor.
		 * Used as the defense-in-depth allow list inside seed_group_defaults()
		 * and passed to HT_CTC_Sanitizer::sanitize_patch().
		 *
		 * @var array
		 */
		protected $allowed_groups = array();

		/**
		 * Constructor.
		 */
		public function __construct() {

			if ( ! class_exists( 'HT_CTC_Utils' ) ) {
				require_once HT_CTC_PLUGIN_DIR . 'new/inc/utils/class-ht-ctc-utils.php';
			}

			HT_CTC_Utils::load_class( 'new/inc/commons/class-ht-ctc-settings-data.php', 'HT_CTC_Settings_Data' );

			$this->allowed_groups = HT_CTC_Settings_Data::get_group_names();
		}

		/**
		 * Save settings endpoint.
		 *
		 * @param WP_REST_Request $request Request object.
		 * @return WP_REST_Response|WP_Error
		 */
		public function save_settings( $request ) {

			// Defense in depth: permission_callback already checked nonce and capability.
			if ( ! current_user_can( 'manage_options' ) ) {
				return HT_CTC_API_Responses::error( 'forbidden', 'You do not have permission.', 403 );
			}

			$patch = $request->get_param( 'patch' );

			if ( ! is_array( $patch ) ) {
				return HT_CTC_API_Responses::error( 'invalid_data', 'The patch must be an object/array.', 400 );
			}

			// No wp_unslash(): a JSON body is never slashed, and unslashing would
			// strip backslashes the user typed.

			// { option_group => revision } the admin loaded; optional.
			$base = $request->get_param( 'base' );
			if ( ! is_array( $base ) ) {
				$base = array();
			}

			$result = $this->save( $patch, $base );

			// A WP_Error (a conflict, a failed write) passes through as the error
			// response, its `status` and data included.
			return HT_CTC_API_Responses::success( $result );
		}

		/**
		 * Save option groups from a patch: the pipeline behind the save
		 * endpoint, callable without a REST request.
		 *
		 * A group named in $base is saved only if still stored at that revision;
		 * otherwise nothing is saved and the result is a 409 carrying each moved
		 * group's stored value and revision. A group $base does not name is not
		 * checked. Patch rule and sequence:
		 * dev/docs/developer-reference/settings-sync-lifecycle.md
		 *
		 * Callers check the capability first. Input must already be unslashed.
		 *
		 * @param array $patch { option_group => partial value }.
		 * @param array $base  Optional. { option_group => revision } the patch was made against.
		 * @return array|WP_Error { settings, revisions, rejected, … }. A partly
		 *                        failed write is a 500 WP_Error whose data holds
		 *                        the same for the groups that were stored.
		 */
		public function save( $patch, $base = array() ) {

			if ( ! is_array( $patch ) ) {
				$patch = array();
			}

			// 1. Sanitize against each group's schema.
			HT_CTC_Utils::load_class( 'new/inc/api/utils/class-ht-ctc-sanitizer.php', 'HT_CTC_Sanitizer' );
			$rejected  = array();
			$sanitized = HT_CTC_Sanitizer::sanitize_patch( $patch, $this->allowed_groups, $rejected );

			// Skip groups whose patch became empty (every key refused): nothing
			// to conflict-check, seed, or write. Read-only state is echoed below
			// so the admin clears the refused edit instead of retrying it.
			$empty_groups = array();
			foreach ( $sanitized as $group => $group_patch ) {
				if ( empty( $group_patch ) ) {
					$empty_groups[] = $group;
					unset( $sanitized[ $group ] );
				}
			}

			// Before anything is written, seeding included: a group seeded with
			// its defaults has moved on from the "not stored" it was loaded at.
			$conflict = $this->conflict( array_keys( $sanitized ), (array) $base );
			if ( is_wp_error( $conflict ) ) {
				return $conflict;
			}

			// 2. A group not yet stored starts from its defaults. If those cannot
			// be stored, nothing is saved (only defaults were written so far).
			$unseeded = $this->seed_group_defaults( array_keys( $sanitized ) );
			if ( ! empty( $unseeded ) ) {
				return new WP_Error(
					'save_failed',
					'Could not save settings for: ' . implode( ', ', $unseeded ),
					array( 'status' => 500 )
				);
			}

			// 3. Apply each group's patch to what is stored, and store it.
			HT_CTC_Utils::load_class( 'new/inc/api/utils/class-ht-ctc-data-processor.php', 'HT_CTC_Data_Processor' );
			$data_processor = new HT_CTC_Data_Processor();
			$result         = $data_processor->save_settings_to_db( $sanitized );

			// 4. Report what was refused, and each saved group's new revision.
			if ( is_array( $result ) ) {
				foreach ( $empty_groups as $group ) {
					$result['settings'][ $group ] = HT_CTC_Utils::get_option( $group );
				}

				$result['rejected'] = $rejected;

				$result['revisions'] = array();
				foreach ( array_keys( (array) $result['settings'] ) as $group ) {
					$result['revisions'][ $group ] = HT_CTC_Settings_Data::revision( $group );
				}
			} elseif ( is_wp_error( $result ) ) {
				// A partly failed save: the groups that did save carry their
				// revisions too, for the admin to take them as saved.
				$data = $result->get_error_data();
				if ( is_array( $data ) && ! empty( $data['settings'] ) ) {
					$data['rejected']  = $rejected;
					$data['revisions'] = array();
					foreach ( array_keys( (array) $data['settings'] ) as $group ) {
						$data['revisions'][ $group ] = HT_CTC_Settings_Data::revision( $group );
					}
					$result = new WP_Error( $result->get_error_code(), $result->get_error_message(), $data );
				}
			}

			return $result;
		}

		/**
		 * The groups a save would write that are stored differently from the
		 * revision the patch was made against, as a 409 error; null when none.
		 *
		 * Its data holds what the admin needs to put its edits on top of what is
		 * stored now: { conflicts: [ group ], settings: { group => stored },
		 * revisions: { group => revision } }.
		 *
		 * @param string[] $groups Groups the save would write.
		 * @param array    $base   { group => revision } from the request.
		 * @return WP_Error|null
		 */
		private function conflict( $groups, $base ) {
			$moved = array();

			foreach ( $groups as $group ) {
				if ( isset( $base[ $group ] ) && is_string( $base[ $group ] ) && HT_CTC_Settings_Data::revision( $group ) !== $base[ $group ] ) {
					$moved[] = $group;
				}
			}

			if ( empty( $moved ) ) {
				return null;
			}

			$settings  = array();
			$revisions = array();
			foreach ( $moved as $group ) {
				$stored              = get_option( $group, array() );
				$settings[ $group ]  = is_array( $stored ) ? $stored : array();
				$revisions[ $group ] = HT_CTC_Settings_Data::revision( $group );
			}

			return new WP_Error(
				'settings_conflict',
				'These settings were changed somewhere else since this page loaded.',
				array(
					'status'    => 409,
					'conflicts' => $moved,
					'settings'  => $settings,
					'revisions' => $revisions,
				)
			);
		}


		/**
		 * Seed default values into the database for any listed option group that
		 * doesn't yet have a row in wp_options.
		 *
		 * Without this, a save naming a few keys of a never-saved group would
		 * store only those keys and lose every default.
		 *
		 * Never raises: what is thrown is caught and routed to debug_log.
		 *
		 * @param string[] $group_keys Top-level option group names (e.g. from
		 *                             array_keys() of the sanitized patch).
		 * @return string[] The groups that still have no row but should: their
		 *                  defaults could not be stored. Saving them now would
		 *                  lose those defaults, so the caller must not.
		 */
		public function seed_group_defaults( $group_keys ) {
			$unseeded = array();

			if ( ! is_array( $group_keys ) ) {
				return $unseeded;
			}

			foreach ( $group_keys as $option_key ) {
				try {
					if ( empty( $option_key ) || ! is_string( $option_key ) ) {
						continue;
					}

					// Defense in depth: only initialize allowed groups.
					if ( ! in_array( $option_key, $this->allowed_groups, true ) ) {
						continue;
					}

					// A unique default tells "no row" apart from a stored false.
					if ( '__ht_ctc_not_set__' !== get_option( $option_key, '__ht_ctc_not_set__' ) ) {
						continue;
					}

					if ( ! class_exists( 'HT_CTC_Utils' ) ) {
						require_once HT_CTC_PLUGIN_DIR . 'new/inc/utils/class-ht-ctc-utils.php';
					}
					$defaults = HT_CTC_Utils::get_option( $option_key );

					// A group with no defaults has nothing to lose.
					if ( empty( $defaults ) ) {
						continue;
					}

					// A false return with the row now present means another request
					// created it meanwhile: there is a baseline either way.
					if ( ! update_option( $option_key, $defaults ) && '__ht_ctc_not_set__' === get_option( $option_key, '__ht_ctc_not_set__' ) ) {
						$unseeded[] = $option_key;
					}
				} catch ( Exception $e ) {
					// update_option() runs other plugins' hooks (PRO's, any plugin's), which can throw.
					$unseeded[] = (string) $option_key;
					$this->log_seed_throw( $option_key, $e );
				} catch ( Throwable $e ) { // PHP 7+ errors (TypeError, …); never matches on PHP 5.6.
					$unseeded[] = (string) $option_key;
					$this->log_seed_throw( $option_key, $e );
				}
			}

			return $unseeded;
		}

		/**
		 * Log what was thrown while seeding a group's defaults.
		 *
		 * @param mixed               $option_key Option name.
		 * @param Exception|Throwable $e          What was thrown.
		 */
		private function log_seed_throw( $option_key, $e ) {
			if ( class_exists( 'HT_CTC_Utils' ) ) {
				HT_CTC_Utils::debug_log(
					'seed_group_defaults: exception',
					array(
						'option' => $option_key,
						'error'  => $e->getMessage(),
					)
				);
			}
		}
	}

}
