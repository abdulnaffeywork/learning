<?php
/**
 * Settings data helpers.
 *
 * Source of truth for the allowed option groups and each group's schema tree
 * (HT_CTC_Schema), consumed by the REST save/validate pipeline
 * (HT_CTC_API_Validator, HT_CTC_Sanitizer, HT_CTC_Data_Processor).
 *
 * @package Click_To_Chat
 * @subpackage commons
 */

if ( ! defined( 'ABSPATH' ) ) {
	exit;
}

require_once HT_CTC_PLUGIN_DIR . 'new/inc/commons/class-ht-ctc-schema.php';

if ( ! class_exists( 'HT_CTC_Settings_Data' ) ) {

	/**
	 * The settings option groups: their names, schema trees, defaults and
	 * revisions.
	 */
	class HT_CTC_Settings_Data {

		/**
		 * The settings option group names (an add-on's included), not their values.
		 *
		 * @usedby HT_CTC_Settings_Handler by $allowed_groups to validate settings groups while saving.
		 * @usedby HT_CTC_Admin_Page_Scripts by $initial_settings to get settings data and pass it to ht_ctc_admin_var.initialSettings
		 * @return array
		 */
		public static function get_group_names() {
			$values = array(
				'ht_ctc_chat_options',
				'ht_ctc_othersettings',
				'ht_ctc_code_blocks',
				'ht_ctc_greetings_options',
				'ht_ctc_greetings_1',
				'ht_ctc_greetings_2',
				'ht_ctc_greetings_settings',
				'ht_ctc_admin_settings',
				'ht_ctc_s1',
				'ht_ctc_s2',
				'ht_ctc_s3',
				'ht_ctc_s3_1',
				'ht_ctc_s4',
				'ht_ctc_s5',
				'ht_ctc_s6',
				'ht_ctc_s7',
				'ht_ctc_s7_1',
				'ht_ctc_s8',
				'ht_ctc_s99',
				'ht_ctc_cs_options',
				'ht_ctc_woo_options',
				'ht_ctc_group',
				'ht_ctc_share',
			);

			/**
			 * Filter the allowed settings groups.
			 *
			 * Pro plugin uses this to register its own option groups,
			 * e.g. 'ht_ctc_greetings_pro_1', 'ht_ctc_greetings_pro_2'.
			 *
			 * @param array $values Allowed settings groups.
			 */
			$values = apply_filters( 'ht_ctc_fh_settings_data_groups', $values );

			return $values;
		}

		/**
		 * An option group's defaults: what it holds before anything is saved,
		 * read from the `default`s in its schema tree (HT_CTC_Schema::defaults_of()),
		 * an add-on's included. An empty array for a group with none.
		 *
		 * Read by HT_CTC_Utils::get_option() for a group that is not stored,
		 * and so by the first save, which seeds a group with them. The installer
		 * (HT_CTC_DB) does not call it: it writes its own fixed values.
		 *
		 * @param string $group Option group name.
		 * @return array
		 */
		public static function get_group_defaults( $group ) {
			$value = HT_CTC_Schema::defaults_of( self::get_schema( $group ) );
			return is_array( $value ) ? $value : array();
		}

		/**
		 * An option group's revision: a fingerprint of what is stored, raw.
		 *
		 * A save refuses a group whose revision moved since the admin loaded it
		 * (another tab, an import, wp-cli). A hash, not a counter, so a write
		 * from anywhere moves it without knowing about revisions.
		 *
		 * @param string $group Option group name.
		 * @return string
		 */
		public static function revision( $group ) {
			// phpcs:ignore WordPress.PHP.DiscouragedPHPFunctions.serialize_serialize -- a fingerprint, never unserialized.
			return md5( serialize( get_option( (string) $group, null ) ) );
		}

		/**
		 * One option group's schema: its shape as an HT_CTC_Schema node.
		 *
		 * HT_CTC_Settings_Schema->tree( $group ), then the
		 * 'ht_ctc_fh_settings_schema_tree' filter; cached for the request.
		 *
		 * A group with no schema gets an empty object node, and the sanitizer
		 * fails CLOSED on it: an add-on group registered through
		 * 'ht_ctc_fh_settings_data_groups' without a schema saves nothing.
		 *
		 * @param string $group Option group name (e.g. 'ht_ctc_chat_options').
		 * @return array The group's root node (an object node).
		 */
		public static function get_schema( $group ) {
			static $cache = array();
			if ( is_string( $group ) && isset( $cache[ $group ] ) ) {
				return $cache[ $group ];
			}

			$node = HT_CTC_Schema::object_node( array() );

			$settings_schema = self::settings_schema_instance();
			$own             = ( null !== $settings_schema ) ? $settings_schema->tree( $group ) : null;
			if ( is_array( $own ) && isset( $own['type'] ) && 'object' === $own['type'] ) {
				$node = $own;
			}

			/**
			 * Filter one option group's schema tree.
			 *
			 * For an add-on's own group: return its key => entry list, or a whole
			 * tree. Keys for one of this plugin's groups go through that group's
			 * 'ht_ctc_fh_settings_schema_keys_{group}' filter instead.
			 *
			 * @param array  $node  The group's root node.
			 * @param string $group Option group name.
			 */
			$filtered = apply_filters( 'ht_ctc_fh_settings_schema_tree', $node, $group );

			// A key => entry list counts only for an add-on's own group; for ours,
			// a non-node return keeps our tree (losing an add-on's keys beats
			// losing them all).
			if ( HT_CTC_Schema::is_node( $filtered ) && 'object' === $filtered['type'] ) {
				$node = $filtered;
			} elseif ( null === $own && is_array( $filtered ) && ! empty( $filtered ) ) {
				$node = HT_CTC_Schema::from_entries( $filtered );
			}

			if ( is_string( $group ) ) {
				$cache[ $group ] = $node;
			}

			return $node;
		}

		/**
		 * The HT_CTC_Settings_Schema object (one method per option group),
		 * loaded on first use and kept for the request.
		 *
		 * Loaded here, on demand, so the schema file is read only when a
		 * schema is asked for. If the file cannot be loaded, null: every group
		 * then gets an empty tree, which the sanitizer fails closed on.
		 *
		 * @return HT_CTC_Settings_Schema|null
		 */
		private static function settings_schema_instance() {
			static $instance = null;

			if ( null === $instance && HT_CTC_Utils::load_class( 'new/inc/commons/class-ht-ctc-settings-schema.php', 'HT_CTC_Settings_Schema' ) ) {
				$instance = new HT_CTC_Settings_Schema();
			}

			return $instance;
		}


		/**
		 * Settings groups to load initially.
		 *
		 * @return array
		 */
		public static function get_initial_settings_groups() {
			$values = array(
				'ht_ctc_chat_options',
			);

			return $values;
		}
	}

} // END class_exists check
