<?php
/**
 * Admin2 translations.
 *
 * After a save that changed settings (ht_ctc_ah_admin_after_save_settings),
 * register the saved text a site translates with WPML / Polylang string
 * translation. The schema marks which keys (an entry's `translate` name) and
 * under what names; the front end reads them back by the same names
 * (wpml_translate_single_string).
 *
 * @package Click_To_Chat
 * @subpackage Admin2
 * @since 4.49
 */

if ( ! defined( 'ABSPATH' ) ) {
	exit;
}

if ( ! class_exists( 'HT_CTC_Admin_Translations' ) ) {

	/**
	 * WPML / Polylang string registration.
	 */
	class HT_CTC_Admin_Translations {

		/**
		 * Constructor: hook the registration.
		 */
		public function __construct() {
			add_action( 'ht_ctc_ah_admin_after_save_settings', array( $this, 'register_strings' ) );
		}

		/**
		 * Register the translatable strings of the groups a save changed.
		 *
		 * @param array $saved { group => value } as stored, from the after-save action.
		 * @return void
		 */
		public function register_strings( $saved ) {

			HT_CTC_Utils::load_class( 'new/inc/commons/class-ht-ctc-settings-data.php', 'HT_CTC_Settings_Data' );

			if ( ! class_exists( 'HT_CTC_Settings_Data' ) || ! is_array( $saved ) ) {
				return;
			}

			foreach ( $saved as $group => $value ) {
				$schema  = HT_CTC_Settings_Data::get_schema( $group );
				$strings = HT_CTC_Schema::translatable_strings( $schema, $value );

				foreach ( $strings as $name => $text ) {
					// phpcs:ignore WordPress.NamingConventions.PrefixAllGlobals.NonPrefixedHooknameFound -- WPML / Polylang hook, not ours.
					do_action( 'wpml_register_single_string', 'Click to Chat for WhatsApp', $name, $text );
				}
			}
		}
	}
}
