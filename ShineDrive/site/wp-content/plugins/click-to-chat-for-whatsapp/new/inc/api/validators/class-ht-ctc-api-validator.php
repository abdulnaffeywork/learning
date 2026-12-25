<?php
/**
 * API Validator
 *
 * @package Click_To_Chat
 * @subpackage API
 * @since 4.41
 */

if ( ! defined( 'ABSPATH' ) ) {
	exit;
}

if ( ! class_exists( 'HT_CTC_API_Validator' ) ) {

	/**
	 * Validates REST API request payloads before they reach the handlers.
	 *
	 * Used as the `validate_callback` for route args registered in HT_CTC_Rest_API.
	 */
	class HT_CTC_API_Validator {

		/**
		 * Allowed top-level option groups.
		 *
		 * Populated from HT_CTC_Settings_Data::get_group_names() so the validator,
		 * settings handler, and PRO filter registrations stay in sync.
		 *
		 * @var array
		 */
		protected $allowed_groups = array();

		/**
		 * Constructor.
		 *
		 * Loads HT_CTC_Settings_Data (defensively, in case the validator is
		 * instantiated before the REST handler's own load_route_dependencies() runs)
		 * and snapshots the allowed-groups list once for the lifetime of the instance.
		 */
		public function __construct() {
			if ( ! class_exists( 'HT_CTC_Utils' ) ) {
				require_once HT_CTC_PLUGIN_DIR . 'new/inc/utils/class-ht-ctc-utils.php';
			}

			HT_CTC_Utils::load_class( 'new/inc/commons/class-ht-ctc-settings-data.php', 'HT_CTC_Settings_Data' );

			$this->allowed_groups = HT_CTC_Settings_Data::get_group_names();
		}

		/**
		 * Validate that every top-level key of the settings payload is in the allowed-groups list.
		 *
		 * Wired as the `validate_callback` for the `patch` argument of POST /save-settings/.
		 * Returning a WP_Error here causes WordPress to short-circuit the request with a 400
		 * before the handler runs.
		 *
		 * @param mixed $settings_data Expected to be an array shaped { option_group_name => option_values }.
		 * @return true|WP_Error True if every top-level key is allowed; WP_Error with code
		 *                       `invalid_data` (not an array) or `invalid_group` (unknown key) otherwise.
		 */
		public function validate_settings_groups( $settings_data ) {

			if ( ! is_array( $settings_data ) ) {
				return new WP_Error( 'invalid_data', 'The settings payload must be an object/array.' );
			}

			foreach ( $settings_data as $option_group_name => $option_group_value ) {
				if ( ! in_array( $option_group_name, $this->allowed_groups, true ) ) {
					// If one invalid group is found, return an error immediately without checking the rest, to avoid overwhelming the user with multiple errors when they just need to fix one typo in the group name.
					return new WP_Error( 'invalid_group', 'Invalid settings group: ' . esc_html( $option_group_name ), array( 'status' => 400 ) );
				}
			}

			/**
			 * Sanitize values.
			 *
			 * But if value can be string? e.g. an add-on's option group could store a plain string. have to check.
			 */
			// if ( ! is_array( $option_group_value ) ) {
			// return new WP_Error(
			// 'invalid_group_payload',
			// sprintf(
			// * translators: %s is the settings group name */
			// __( 'Settings for group %s must be an object/array.', 'your-textdomain' ),
			// esc_html( $option_group_name )
			// ),
			// array( 'status' => 400 )
			// );
			// }

			return true;
		}
	}

}
