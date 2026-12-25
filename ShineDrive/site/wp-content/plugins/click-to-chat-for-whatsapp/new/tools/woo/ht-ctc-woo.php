<?php
/**
 * Init WooCommerce
 *
 * @included from ht-ctc.php using init hook
 * @package Click_To_Chat
 */

if ( ! defined( 'ABSPATH' ) ) {
	exit;
}

if ( ! class_exists( 'HT_CTC_WOO' ) ) {

	/**
	 * WooCommerce integration handler.
	 */
	class HT_CTC_WOO {

		/**
		 * Constructor.
		 */
		public function __construct() {
			$this->woo_init();
		}

		/**
		 * Initialize WooCommerce integration.
		 */
		public function woo_init() {

			// if woocommece plugin in active (checking this way works as now)
			if ( class_exists( 'WooCommerce' ) && ! is_admin() ) {
				// woo public
				include_once HT_CTC_PLUGIN_DIR . 'new/tools/woo/class-ht-ctc-woo.php';
			}
		}
	}

	new HT_CTC_WOO();

} // END class_exists check
