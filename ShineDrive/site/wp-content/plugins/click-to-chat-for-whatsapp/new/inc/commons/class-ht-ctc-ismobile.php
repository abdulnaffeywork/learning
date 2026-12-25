<?php
/**
 * Find mobile device or not ..
 *
 * @package Click_To_Chat
 */

if ( ! defined( 'ABSPATH' ) ) {
	exit;
}

if ( ! class_exists( 'HT_CTC_IsMobile' ) ) {

	/**
	 * Mobile device detection class.
	 */
	class HT_CTC_IsMobile {

		/**
		 * The last result of is_mobile(): 'yes' or 'no'.
		 *
		 * @var string
		 */
		public $is_mobile;

		/**
		 * Constructor.
		 */
		public function __construct() {

			$this->is_mobile = $this->is_mobile();
		}


		/**
		 * Check if current device is mobile.
		 *
		 * WordPress's wp_is_mobile(). Where it is not available, the visitor is
		 * treated as desktop.
		 *
		 * @return string 'yes' if mobile device, 'no' otherwise.
		 */
		public function is_mobile() {

			$this->is_mobile = ( function_exists( 'wp_is_mobile' ) && wp_is_mobile() ) ? 'yes' : 'no';

			return $this->is_mobile;
		}
	}

} // END class_exists check
