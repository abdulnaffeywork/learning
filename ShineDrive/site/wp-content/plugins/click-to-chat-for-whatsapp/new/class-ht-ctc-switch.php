<?php
/**
 * Boots the plugin's interface.
 *
 * @since 4.48 every site loads the new interface. Sites still on the previous
 * (legacy, pre-2.0) interface are converted once by the DB update
 * (HT_CTC_Legacy_Migration::legacy_interface_update()).
 * @since 4.49 the legacy prev/ interface is removed, and this file moved here from
 * common/ (the class keeps its name: an older copy of the plugin, if also active,
 * checks class_exists( 'HT_CTC_Switch' ) and then skips its own boot).
 *
 * @package ClickToChat
 * @since 2.0
 */

if ( ! defined( 'ABSPATH' ) ) {
	exit;
}

if ( ! class_exists( 'HT_CTC_Switch' ) ) {

	/**
	 * Defines constants and boots the plugin.
	 */
	class HT_CTC_Switch {

		/**
		 * Constructor.
		 */
		public function __construct() {
			$this->define_constants();
			$this->includes();
			$this->to_switch();
		}

		/**
		 * Define plugin-wide constants.
		 *
		 * @return void
		 */
		private function define_constants() {

			if ( ! defined( 'HT_CTC_WP_MIN_VERSION' ) ) {
				define( 'HT_CTC_WP_MIN_VERSION', '4.6' );
			}
			if ( ! defined( 'HT_CTC_PLUGIN_DIR_URL' ) ) {
				define( 'HT_CTC_PLUGIN_DIR_URL', plugin_dir_url( HT_CTC_PLUGIN_FILE ) );
			}
			if ( ! defined( 'HT_CTC_PLUGIN_BASENAME' ) ) {
				define( 'HT_CTC_PLUGIN_BASENAME', plugin_basename( HT_CTC_PLUGIN_FILE ) );
			}
			if ( ! defined( 'HT_CTC_BLOG_NAME' ) ) {
				define( 'HT_CTC_BLOG_NAME', get_bloginfo( 'name' ) );
			}

			if ( ! defined( 'HT_CTC_PLUGIN_SLUG' ) ) {
				define( 'HT_CTC_PLUGIN_SLUG', 'click-to-chat-for-whatsapp' );
			}

			do_action( 'ht_ctc_ah_define_constants' );
		}

		/**
		 * Include required files.
		 *
		 * @return void
		 */
		private function includes() {
			// Load utils for request handling.
			if ( defined( 'HT_CTC_PLUGIN_DIR' ) ) {
				$utils_path = HT_CTC_PLUGIN_DIR . 'new/inc/utils/class-ht-ctc-utils.php';
				if ( file_exists( $utils_path ) ) {
					require_once $utils_path;
				}
			}
		}

		/**
		 * Load the plugin.
		 */
		public function to_switch() {

			// Exit early stage. if utils is not loaded.
			if ( ! class_exists( 'HT_CTC_Utils' ) ) {
				return;
			}

			// Integrity check. HT_CTC_Utils is the shared helper used across boot and
			// the entire render path. A stale or partial deploy (or a stale OpCache copy)
			// can leave the class present but missing a method the plugin calls, which
			// would fatal with "call to undefined method" mid-render. If any required
			// method is absent, bail so the site renders normally without the widget.
			foreach ( array( 'get_request_var', 'get_option', 'load_file', 'load_class', 'debug_log', 'pro_url', 'doc_url' ) as $required_util_method ) {
				if ( ! method_exists( 'HT_CTC_Utils', $required_util_method ) ) {
					return;
				}
			}

			// Kept defined for add-ons: PRO 2.20+ reads HT_CTC_ADMIN_UI.
			if ( ! defined( 'HT_CTC_IS_NEW' ) ) {
				define( 'HT_CTC_IS_NEW', 'yes' );
			}
			if ( ! defined( 'HT_CTC_ADMIN_UI' ) ) {
				define( 'HT_CTC_ADMIN_UI', '2026' );
			}

			// Register hooks.
			include_once HT_CTC_PLUGIN_DIR . 'new/inc/class-ht-ctc-register.php';
			register_activation_hook( HT_CTC_PLUGIN_FILE, array( 'HT_CTC_Register', 'activate' ) );
			register_deactivation_hook( HT_CTC_PLUGIN_FILE, array( 'HT_CTC_Register', 'deactivate' ) );
			register_uninstall_hook( HT_CTC_PLUGIN_FILE, array( 'HT_CTC_Register', 'uninstall' ) );

			include_once HT_CTC_PLUGIN_DIR . 'new/class-ht-ctc.php';

			/**
			 * Retrieve the singleton instance of the Click to Chat core class.
			 *
			 * @return HT_CTC
			 */
			function ht_ctc() {
				return HT_CTC::instance();
			}

			// Boot only if the core class actually loaded. A corrupt or partial
			// deploy (core file missing) then degrades to "no widget" instead of a
			// fatal error on every page load.
			if ( class_exists( 'HT_CTC' ) ) {
				ht_ctc();
			}
		}
	}

	new HT_CTC_Switch();

} // END class_exists check
