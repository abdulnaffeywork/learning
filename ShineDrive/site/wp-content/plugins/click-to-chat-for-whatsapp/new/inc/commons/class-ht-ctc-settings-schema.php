<?php
/**
 * Per-group settings schema definitions.
 *
 * One method per option group, named exactly like the option group, returning
 * the group's keys as key => entry (HT_CTC_Schema::from_entries()). tree()
 * makes that into the group's node, which HT_CTC_Settings_Data::get_schema()
 * reads.
 *
 * A setting missing here is dropped on save (reported in `rejected`), and
 * these defaults are what HT_CTC_Utils::get_option() returns for a group not
 * stored. HT_CTC_Settings_Schema_Snapshot_Test pins every tree.
 *
 * Lists only this plugin's own keys: an add-on adds its keys through each
 * group's 'ht_ctc_fh_settings_schema_keys_{group}' filter, as plain entries.
 *
 * Conventions (enum, display blocks, colour keys) and examples:
 * dev/docs/developer-reference/settings-schema.md
 *
 * @package Click_To_Chat
 * @subpackage commons
 */

if ( ! defined( 'ABSPATH' ) ) {
	exit;
}

require_once HT_CTC_PLUGIN_DIR . 'new/inc/commons/class-ht-ctc-schema.php';

if ( ! class_exists( 'HT_CTC_Settings_Schema' ) ) {

	/**
	 * Provides per-group settings schema definitions.
	 */
	class HT_CTC_Settings_Schema {

		/**
		 * One option group's tree: its method's key => entry list, made into
		 * an object node (a method that returns a node is kept as it is).
		 *
		 * Only ht_ctc_*-named methods are groups, so no other method can be
		 * reached by a group name.
		 *
		 * @param string $group Option group name.
		 * @return array|null The group's node; null when it has no method here.
		 */
		public function tree( $group ) {
			if ( ! is_string( $group ) || 0 !== strpos( $group, 'ht_ctc_' ) || ! method_exists( $this, $group ) ) {
				return null;
			}

			$keys = $this->$group();
			$node = HT_CTC_Schema::is_node( $keys ) ? $keys : HT_CTC_Schema::from_entries( $keys );

			return $node;
		}

		/**
		 * Schema for ht_ctc_chat_options (general).
		 *
		 * @return array
		 */
		public function ht_ctc_chat_options() {
			// Show / hide per page type. The page / category lists live here,
			// where show-hide.php reads them.
			// A page type follows the global setting (g), or overrides it.
			$page = array( 'enum' => array( 'g', 'show', 'hide' ) );

			$display = array(
				'global_display'     => array(
					'enum'    => array( 'show', 'hide' ),
					'default' => 'show',
				),
				'home'               => $page,
				'posts'              => $page,
				'pages'              => $page,
				'archive'            => $page,
				'category'           => $page,
				'page_404'           => $page,
				'woo_product'        => $page,
				'woo_shop'           => $page,
				'woo_cart'           => $page,
				'woo_checkout'       => $page,
				'woo_order_received' => $page,
				'woo_account'        => $page,
				'list_hideon_pages'  => array( 'default' => '' ),
				'list_hideon_cat'    => array( 'default' => '' ),
				'list_showon_pages'  => array( 'default' => '' ),
				'list_showon_cat'    => array( 'default' => '' ),
			);

			// One show / hide key per public custom post type (its slug).
			$display += array_fill_keys( self::get_display_custom_post_type_keys(), $page );

			$keys = array(
				'cc'                   => array( 'default' => '' ),
				'num'                  => array( 'default' => '' ),
				'number'               => array(
					'sanitize'  => 'ctc_sanitize_whatsapp_number',
					'default'   => '',
					'translate' => '{key}',
				),
				'pre_filled'           => array(
					'sanitize'  => 'ctc_sanitize_emoji_textarea',
					'default'   => '',
					'translate' => '{key}',
				),
				'call_to_action'       => array(
					'sanitize'  => 'ctc_sanitize_emoji_text',
					'default'   => 'WhatsApp us',
					'translate' => '{key}',
				),
				'style_desktop'        => array( 'default' => '2' ),
				'position_type'        => array(),
				'side_1'               => array(
					'enum'    => array( 'top', 'bottom' ),
					'default' => 'bottom',
				),
				'side_1_value'         => array(
					'sanitize' => 'ctc_sanitize_normalize_css_suffix',
					'default'  => '15px',
				),
				'side_2'               => array(
					'enum'    => array( 'left', 'right' ),
					'default' => 'right',
				),
				'side_2_value'         => array(
					'sanitize' => 'ctc_sanitize_normalize_css_suffix',
					'default'  => '15px',
				),
				'same_settings'        => array( 'default' => '1' ),
				'style_mobile'         => array( 'default' => '2' ),
				'position_type_mobile' => array(),
				'mobile_side_1'        => array(
					'enum'    => array( 'top', 'bottom' ),
					'default' => 'bottom',
				),
				'mobile_side_1_value'  => array(
					'sanitize' => 'ctc_sanitize_normalize_css_suffix',
					'default'  => '10px',
				),
				'mobile_side_2'        => array(
					'enum'    => array( 'left', 'right' ),
					'default' => 'right',
				),
				'mobile_side_2_value'  => array(
					'sanitize' => 'ctc_sanitize_normalize_css_suffix',
					'default'  => '10px',
				),
				'select_styles_issue'  => array(),
				'url_target_d'         => array(
					'enum' => array( '_blank', 'popup', '_self' ),
				),
				'url_structure_d'      => array(
					'enum' => array( 'default', 'web', 'custom_url' ),
				),
				'custom_url_d'         => array(),
				'url_structure_m'      => array(
					'enum' => array( 'default', 'wa_colon', 'custom_url' ),
				),
				'custom_url_m'         => array(),
				'display_desktop'      => array(
					'enum'    => array( 'show', 'hide' ),
					'default' => 'show',
				),
				'display_mobile'       => array(
					'enum'    => array( 'show', 'hide' ),
					'default' => 'show',
				),
				'display'              => array( 'keys' => $display ),
			);

			// Add-ons add their keys here (see the file header).
			$keys = apply_filters( 'ht_ctc_fh_settings_schema_keys_ht_ctc_chat_options', $keys );

			return $keys;
		}

		/**
		 * Schema for ht_ctc_othersettings (advanced).
		 *
		 * @return array
		 */
		public function ht_ctc_othersettings() {
			// One analytics parameter row: { key, value }.
			$param_row = array(
				'key'   => array(),
				'value' => array(),
			);

			$keys = array(
				'amp'                         => array( 'default' => '1' ),
				'an_delay'                    => array( 'default' => '0' ),
				'an_itr'                      => array( 'default' => '1' ),
				'an_type'                     => array(
					'enum'    => array( 'no-animation', 'bounce', 'flash', 'pulse', 'heartBeat', 'flip', 'tada' ),
					'default' => 'no-animation',
				),
				'analytics'                   => array(
					'enum' => array( 'all', 'session' ),
				),
				'aria'                        => array(),
				'chat_load_hook'              => array(
					'enum' => array( 'wp_footer', 'get_footer', 'wp_head' ),
				),
				'chat_wrapper_tag'            => array(
					'enum' => array( '', 'button', 'a' ),
				),
				'delete_options'              => array(),
				'disable_page_level_settings' => array(),
				'disable_tinymce'             => array(),
				'enable_group'                => array(),
				'enable_share'                => array(),
				'fb_pixel'                    => array( 'default' => '1' ),
				'g_an'                        => array( 'default' => 'ga4' ),
				'g_an_event_name'             => array( 'default' => 'click to chat' ),
				// When the custom editor field_select is implemented:
				// 'greetings_editor' => array(),
				'gtm'                         => array( 'default' => '1' ),
				'gtm_event_name'              => array( 'default' => 'Click to Chat' ),
				'js_load'                     => array(
					'enum' => array( '', 'defer', 'async' ),
				),
				'no-intl'                     => array(),
				'notification_badge'          => array(),
				'notification_bg_color'       => array(),
				'notification_border_color'   => array(),
				'notification_count'          => array(),
				'notification_text_color'     => array(),
				'notification_time'           => array(),
				'pixel_custom_event_name'     => array( 'default' => 'Click to Chat by HoliThemes' ),
				'pixel_event_type'            => array(
					'enum'    => array( 'trackCustom', 'track' ),
					'default' => 'trackCustom',
				),
				'pixel_standard_event_name'   => array(
					'enum'    => array( 'Lead', 'Contact', 'Purchase', 'Schedule', 'Subscribe', 'ViewContent' ),
					'default' => 'Lead',
				),
				'hook_url'                    => array( 'sanitize' => 'ctc_sanitize_url' ),
				'webhook_format'              => array(
					'enum' => array( 'json', 'string' ),
				),
				'show_effect'                 => array(
					'enum'    => array( 'no-show-effects', 'center', 'corner' ),
					'default' => 'corner',
				),
				'zindex'                      => array(),
				// Analytics parameters: one ordered list of { key, value }
				// rows per tracker. The older layout (g_an_param_N siblings)
				// is not part of the option any more — see
				// dev/scripts/schema-drift-ignore.json.
				'g_an_params'                 => array(
					'list'    => array( 'keys' => $param_row ),
					'default' => array(
						array(
							'key'   => 'number',
							'value' => '{number}',
						),
						array(
							'key'   => 'title',
							'value' => '{title}',
						),
						array(
							'key'   => 'url',
							'value' => '{url}',
						),
					),
				),
				'gtm_params'                  => array(
					'list'    => array( 'keys' => $param_row ),
					'default' => array(
						array(
							'key'   => 'type',
							'value' => 'chat',
						),
						array(
							'key'   => 'number',
							'value' => '{number}',
						),
						array(
							'key'   => 'title',
							'value' => '{title}',
						),
						array(
							'key'   => 'url',
							'value' => '{url}',
						),
						array(
							'key'   => 'ref',
							'value' => 'dataLayer push',
						),
					),
				),
				'pixel_params'                => array(
					'list'    => array( 'keys' => $param_row ),
					'default' => array(
						array(
							'key'   => 'Category',
							'value' => 'Click to Chat for WhatsApp',
						),
						array(
							'key'   => 'ID',
							'value' => '{number}',
						),
						array(
							'key'   => 'Title',
							'value' => '{title}',
						),
						array(
							'key'   => 'URL',
							'value' => '{url}',
						),
					),
				),
				// Webhook values: a list of plain strings.
				'hook_v'                      => array( 'list' => array() ),
			);

			// Add-ons add their keys here (see the file header).
			$keys = apply_filters( 'ht_ctc_fh_settings_schema_keys_ht_ctc_othersettings', $keys );

			return $keys;
		}

		/**
		 * Schema for ht_ctc_code_blocks (advanced).
		 *
		 * @return array
		 */
		public function ht_ctc_code_blocks() {
			$keys = array(
				'custom_css' => array( 'sanitize' => 'ctc_sanitize_custom_css' ),
			);

			// Add-ons add their keys here (see the file header).
			$keys = apply_filters( 'ht_ctc_fh_settings_schema_keys_ht_ctc_code_blocks', $keys );

			return $keys;
		}

		/**
		 * Schema for ht_ctc_greetings_options.
		 *
		 * @return array
		 */
		public function ht_ctc_greetings_options() {
			$keys = array(
				'greetings_template'            => array( 'default' => 'no' ),
				'header_content'                => array(
					'sanitize'  => 'ctc_sanitize_text_editor',
					'default'   => '<p><span style="color: #ffffff;font-size: 17px;font-weight:500;">{site}</span></p><p><span style="color: #ffffff;font-size: 12px;">Typically replies within minutes</span></p>',
					'translate' => 'greetings_{key}',
				),
				'g_header_image'                => array( 'sanitize' => 'ctc_sanitize_url' ),
				'g_header_online_status_color'  => array( 'default' => '#06e376' ),
				'g_header_offline_status_color' => array(),
				'g_header_online_status'        => array( 'default' => '1' ),
				'g_device'                      => array( 'default' => 'all' ),
				'g_init'                        => array( 'default' => 'default' ),
				'main_content'                  => array(
					'sanitize'  => 'ctc_sanitize_text_editor',
					'default'   => '<span style="font-size:14px;">Any questions related to {title}?</span>',
					'translate' => 'greetings_{key}',
				),
				'bottom_content'                => array(
					'sanitize'  => 'ctc_sanitize_text_editor',
					'default'   => '<p style="text-align: center;"><span style="font-size: 12px;">Online | Privacy policy</span></p>',
					'translate' => 'greetings_{key}',
				),
				'call_to_action'                => array(
					'sanitize'  => 'ctc_sanitize_emoji_text',
					'default'   => 'WhatsApp Us',
					'translate' => 'greetings_{key}',
				),
			);

			// Add-ons add their keys here (see the file header).
			$keys = apply_filters( 'ht_ctc_fh_settings_schema_keys_ht_ctc_greetings_options', $keys );

			return $keys;
		}

		/**
		 * Schema for ht_ctc_greetings_1.
		 *
		 * @return array
		 */
		public function ht_ctc_greetings_1() {
			$keys = array(
				'header_bg_color'      => array( 'default' => '#075e54' ),
				'main_bg_color'        => array( 'default' => '#ece5dd' ),
				'message_box_bg_color' => array( 'default' => '#dcf8c6' ),
				'main_bg_image'        => array( 'default' => '1' ),
				'cta_style'            => array(
					'enum'    => array( '1', '7_1' ),
					'default' => '7_1',
				),
			);

			// Add-ons add their keys here (see the file header).
			$keys = apply_filters( 'ht_ctc_fh_settings_schema_keys_ht_ctc_greetings_1', $keys );

			return $keys;
		}

		/**
		 * Schema for ht_ctc_greetings_2.
		 *
		 * @return array
		 */
		public function ht_ctc_greetings_2() {
			$keys = array(
				'bg_color' => array( 'default' => '#ffffff' ),
			);

			// Add-ons add their keys here (see the file header).
			$keys = apply_filters( 'ht_ctc_fh_settings_schema_keys_ht_ctc_greetings_2', $keys );

			return $keys;
		}

		/**
		 * Schema for ht_ctc_greetings_settings.
		 *
		 * @return array
		 */
		public function ht_ctc_greetings_settings() {
			$keys = array(
				'is_opt_in'     => array(),
				'opt_in'        => array(
					'sanitize'  => 'ctc_sanitize_text_editor',
					'default'   => 'Accept Privacy Policy',
					'translate' => 'greetings_{key}',
				),
				'g_device'      => array(
					'enum' => array( 'all', 'desktop', 'mobile' ),
				),
				'g_position'    => array(
					'enum' => array( 'next', 'modal' ),
				),
				'g_size'        => array(
					'enum'    => array( 's', 'm', 'l' ),
					'default' => 'm',
				),
				'g_init'        => array(
					'enum' => array( 'default', 'open', 'close' ),
				),
				// The version that first set greetings up.
				'g_first_setup' => array( 'default' => defined( 'HT_CTC_VERSION' ) ? HT_CTC_VERSION : '' ),
			);

			// Add-ons add their keys here (see the file header).
			$keys = apply_filters( 'ht_ctc_fh_settings_schema_keys_ht_ctc_greetings_settings', $keys );

			return $keys;
		}

		/**
		 * Schema for ht_ctc_admin_settings.
		 *
		 * @return array
		 */
		public function ht_ctc_admin_settings() {
			$keys = array(
				'theme'     => array(
					'enum'    => array( 'light', 'dark', 'system' ),
					'default' => 'light',
				),
				'auto_save' => array(),
				'admin_ui'  => array(),
			);

			// Add-ons add their keys here (see the file header).
			$keys = apply_filters( 'ht_ctc_fh_settings_schema_keys_ht_ctc_admin_settings', $keys );

			return $keys;
		}

		/**
		 * Schema for ht_ctc_s1 (styles / customize).
		 *
		 * @return array
		 */
		public function ht_ctc_s1() {
			$keys = array(
				's1_text_color'  => array( 'default' => '' ),
				's1_bg_color'    => array( 'default' => '' ),
				's1_add_icon'    => array( 'default' => '1' ),
				's1_icon_color'  => array( 'default' => '#25d366' ),
				's1_icon_size'   => array(
					'sanitize' => 'ctc_sanitize_normalize_css_suffix',
					'default'  => '16px',
				),
				's1_m_fullwidth' => array(),
			);

			// Add-ons add their keys here (see the file header).
			$keys = apply_filters( 'ht_ctc_fh_settings_schema_keys_ht_ctc_s1', $keys );

			return $keys;
		}

		/**
		 * Schema for ht_ctc_s2 (styles / customize).
		 *
		 * @return array
		 */
		public function ht_ctc_s2() {
			$keys = array(
				's2_img_size'   => array(
					'sanitize' => 'ctc_sanitize_normalize_css_suffix',
					'default'  => '50px',
				),
				'cta_type'      => array(
					'enum'    => array( 'hover', 'show', 'hide' ),
					'default' => 'hover',
				),
				'cta_textcolor' => array( 'default' => '#ffffff' ),
				'cta_bgcolor'   => array( 'default' => '#25D366' ),
				'cta_font_size' => array(
					'sanitize' => 'ctc_sanitize_normalize_css_suffix',
					'default'  => '15px',
				),
			);

			// Add-ons add their keys here (see the file header).
			$keys = apply_filters( 'ht_ctc_fh_settings_schema_keys_ht_ctc_s2', $keys );

			return $keys;
		}

		/**
		 * Schema for ht_ctc_s3 (styles / customize).
		 *
		 * @return array
		 */
		public function ht_ctc_s3() {
			$keys = array(
				's3_img_size'   => array(
					'sanitize' => 'ctc_sanitize_normalize_css_suffix',
					'default'  => '50px',
				),
				'cta_type'      => array(
					'enum'    => array( 'hover', 'show', 'hide' ),
					'default' => 'hover',
				),
				'cta_textcolor' => array( 'default' => '#ffffff' ),
				'cta_bgcolor'   => array( 'default' => '#25d366' ),
				'cta_font_size' => array(
					'sanitize' => 'ctc_sanitize_normalize_css_suffix',
					'default'  => '13px',
				),
			);

			// Add-ons add their keys here (see the file header).
			$keys = apply_filters( 'ht_ctc_fh_settings_schema_keys_ht_ctc_s3', $keys );

			return $keys;
		}

		/**
		 * Schema for ht_ctc_s3_1 (styles / customize).
		 *
		 * @return array
		 */
		public function ht_ctc_s3_1() {
			$keys = array(
				's3_img_size'         => array(
					'sanitize' => 'ctc_sanitize_normalize_css_suffix',
					'default'  => '36px',
				),
				's3_padding'          => array(
					'sanitize' => 'ctc_sanitize_normalize_css_suffix',
					'default'  => '16px',
				),
				's3_bg_color'         => array( 'default' => '#25D366' ),
				's3_bg_color_hover'   => array( 'default' => '#25D366' ),
				's3_box_shadow'       => array( 'default' => '1' ),
				's3_box_shadow_hover' => array( 'default' => '1' ),
				'cta_type'            => array(
					'enum'    => array( 'hover', 'show', 'hide' ),
					'default' => 'hover',
				),
				'cta_textcolor'       => array( 'default' => '#ffffff' ),
				'cta_bgcolor'         => array( 'default' => '#25d366' ),
				'cta_font_size'       => array(
					'sanitize' => 'ctc_sanitize_normalize_css_suffix',
					'default'  => '15px',
				),
			);

			// Add-ons add their keys here (see the file header).
			$keys = apply_filters( 'ht_ctc_fh_settings_schema_keys_ht_ctc_s3_1', $keys );

			return $keys;
		}

		/**
		 * Schema for ht_ctc_s4 (styles / customize).
		 *
		 * @return array
		 */
		public function ht_ctc_s4() {
			$keys = array(
				's4_text_color'   => array( 'default' => '#7f7d7d' ),
				's4_bg_color'     => array( 'default' => '#e4e4e4' ),
				's4_img_position' => array(
					'enum'    => array( 'left', 'right' ),
					'default' => 'left',
				),
				's4_img_url'      => array(
					'sanitize' => 'ctc_sanitize_url',
					'default'  => '',
				),
				's4_img_size'     => array(
					'sanitize' => 'ctc_sanitize_normalize_css_suffix',
					'default'  => '32px',
				),
			);

			// Add-ons add their keys here (see the file header).
			$keys = apply_filters( 'ht_ctc_fh_settings_schema_keys_ht_ctc_s4', $keys );

			return $keys;
		}

		/**
		 * Schema for ht_ctc_s5 (styles / customize).
		 *
		 * @return array
		 */
		public function ht_ctc_s5() {
			$keys = array(
				's5_line_1'           => array( 'default' => '' ),
				's5_line_2'           => array( 'default' => 'We will respond as soon as possible' ),
				's5_line_1_color'     => array( 'default' => '#000000' ),
				's5_line_2_color'     => array( 'default' => '#000000' ),
				's5_background_color' => array( 'default' => '#ffffff' ),
				's5_border_color'     => array( 'default' => '#dddddd' ),
				's5_img'              => array(
					'sanitize' => 'ctc_sanitize_url',
					'default'  => '',
				),
				's5_img_height'       => array(
					'sanitize' => 'ctc_sanitize_normalize_css_suffix',
					'default'  => '70px',
				),
				's5_img_width'        => array(
					'sanitize' => 'ctc_sanitize_normalize_css_suffix',
					'default'  => '70px',
				),
				's5_content_height'   => array(
					'sanitize' => 'ctc_sanitize_normalize_css_suffix',
					'default'  => '70px',
				),
				's5_content_width'    => array(
					'sanitize' => 'ctc_sanitize_normalize_css_suffix',
					'default'  => '270px',
				),
				's5_img_position'     => array(
					'enum'    => array( 'left', 'right' ),
					'default' => 'right',
				),
			);

			// Add-ons add their keys here (see the file header).
			$keys = apply_filters( 'ht_ctc_fh_settings_schema_keys_ht_ctc_s5', $keys );

			return $keys;
		}

		/**
		 * Schema for ht_ctc_s6 (styles / customize).
		 *
		 * @return array
		 */
		public function ht_ctc_s6() {
			$keys = array(
				's6_txt_color'               => array( 'default' => '' ),
				's6_txt_color_on_hover'      => array( 'default' => '' ),
				's6_txt_decoration'          => array(
					'enum'    => array( '', 'initial', 'underline', 'overline', 'line-through', 'inherit' ),
					'default' => '',
				),
				's6_txt_decoration_on_hover' => array(
					'enum'    => array( '', 'initial', 'underline', 'overline', 'line-through', 'inherit' ),
					'default' => '',
				),
			);

			// Add-ons add their keys here (see the file header).
			$keys = apply_filters( 'ht_ctc_fh_settings_schema_keys_ht_ctc_s6', $keys );

			return $keys;
		}

		/**
		 * Schema for ht_ctc_s7 (styles / customize).
		 *
		 * @return array
		 */
		public function ht_ctc_s7() {
			$keys = array(
				's7_icon_size'          => array(
					'sanitize' => 'ctc_sanitize_normalize_css_suffix',
					'default'  => '20px',
				),
				's7_icon_color'         => array( 'default' => '#ffffff' ),
				's7_icon_color_hover'   => array( 'default' => '#f4f4f4' ),
				's7_border_size'        => array(
					'sanitize' => 'ctc_sanitize_normalize_css_suffix',
					'default'  => '12px',
				),
				's7_border_color'       => array( 'default' => '#25D366' ),
				's7_border_color_hover' => array( 'default' => '#25d366' ),
				's7_border_radius'      => array(
					'sanitize' => 'ctc_sanitize_normalize_css_suffix',
					'default'  => '50%',
				),
				'cta_type'              => array(
					'enum'    => array( 'hover', 'show', 'hide' ),
					'default' => 'hover',
				),
				'cta_textcolor'         => array( 'default' => '#ffffff' ),
				'cta_bgcolor'           => array( 'default' => '#25d366' ),
				'cta_font_size'         => array( 'sanitize' => 'ctc_sanitize_normalize_css_suffix' ),
			);

			// Add-ons add their keys here (see the file header).
			$keys = apply_filters( 'ht_ctc_fh_settings_schema_keys_ht_ctc_s7', $keys );

			return $keys;
		}

		/**
		 * Schema for ht_ctc_s7_1 (styles / customize).
		 *
		 * @return array
		 */
		public function ht_ctc_s7_1() {
			$keys = array(
				's7_icon_size'        => array(
					'sanitize' => 'ctc_sanitize_normalize_css_suffix',
					'default'  => '20px',
				),
				's7_icon_color'       => array( 'default' => '#ffffff' ),
				's7_icon_color_hover' => array( 'default' => '#f4f4f4' ),
				's7_border_size'      => array(
					'sanitize' => 'ctc_sanitize_normalize_css_suffix',
					'default'  => '12px',
				),
				's7_bgcolor'          => array( 'default' => '#25D366' ),
				's7_bgcolor_hover'    => array( 'default' => '#00d34d' ),
				'cta_type'            => array(
					'enum'    => array( 'hover', 'show' ),
					'default' => 'hover',
				),
				'cta_font_size'       => array( 'sanitize' => 'ctc_sanitize_normalize_css_suffix' ),
			);

			// Add-ons add their keys here (see the file header).
			$keys = apply_filters( 'ht_ctc_fh_settings_schema_keys_ht_ctc_s7_1', $keys );

			return $keys;
		}

		/**
		 * Schema for ht_ctc_s8 (styles / customize).
		 *
		 * @return array
		 */
		public function ht_ctc_s8() {
			$keys = array(
				's8_txt_color'           => array( 'default' => '#ffffff' ),
				's8_txt_color_on_hover'  => array( 'default' => '#ffffff' ),
				's8_bg_color'            => array( 'default' => '#26a69a' ),
				's8_bg_color_on_hover'   => array( 'default' => '#26a69a' ),
				's8_icon_color'          => array( 'default' => '#ffffff' ),
				's8_icon_color_on_hover' => array( 'default' => '#ffffff' ),
				's8_icon_position'       => array(
					'enum'    => array( 'left', 'right', 'hide' ),
					'default' => 'left',
				),
				's8_text_size'           => array(
					'sanitize' => 'ctc_sanitize_normalize_css_suffix',
					'default'  => '16px',
				),
				's8_icon_size'           => array(
					'sanitize' => 'ctc_sanitize_normalize_css_suffix',
					'default'  => '16px',
				),
				's8_btn_size'            => array(
					'enum'    => array( 'btn', 'btn-large' ),
					'default' => 'btn',
				),
				's8_m_fullwidth'         => array(),
			);

			// Add-ons add their keys here (see the file header).
			$keys = apply_filters( 'ht_ctc_fh_settings_schema_keys_ht_ctc_s8', $keys );

			return $keys;
		}

		/**
		 * Schema for ht_ctc_s99 (styles / customize).
		 *
		 * @return array
		 */
		public function ht_ctc_s99() {
			$keys = array(
				's99_dekstop_img_url'    => array(
					'sanitize' => 'ctc_sanitize_url',
					'default'  => '',
				),
				's99_mobile_img_url'     => array(
					'sanitize' => 'ctc_sanitize_url',
					'default'  => '',
				),
				's99_desktop_img_height' => array(
					'sanitize' => 'ctc_sanitize_normalize_css_suffix',
					'default'  => '50px',
				),
				's99_desktop_img_width'  => array(
					'sanitize' => 'ctc_sanitize_normalize_css_suffix',
					'default'  => '',
				),
				's99_mobile_img_height'  => array(
					'sanitize' => 'ctc_sanitize_normalize_css_suffix',
					'default'  => '50px',
				),
				's99_mobile_img_width'   => array(
					'sanitize' => 'ctc_sanitize_normalize_css_suffix',
					'default'  => '',
				),
			);

			// Add-ons add their keys here (see the file header).
			$keys = apply_filters( 'ht_ctc_fh_settings_schema_keys_ht_ctc_s99', $keys );

			return $keys;
		}

		/**
		 * Schema for ht_ctc_cs_options (styles / customize).
		 *
		 * @return array
		 */
		public function ht_ctc_cs_options() {
			$keys = array(
				'count'             => array( 'default' => '1' ),
				'display_allstyles' => array( 'default' => '' ),
			);

			// Add-ons add their keys here (see the file header).
			$keys = apply_filters( 'ht_ctc_fh_settings_schema_keys_ht_ctc_cs_options', $keys );

			return $keys;
		}

		/**
		 * Schema for ht_ctc_woo_options (woocommerce).
		 *
		 * @return array
		 */
		public function ht_ctc_woo_options() {
			$keys = array(
				'woo_pre_filled'             => array(
					'sanitize'  => 'sanitize_textarea_field',
					'default'   => '',
					'translate' => '{key}',
				),
				'woo_call_to_action'         => array(
					'default'   => '',
					'translate' => '{key}',
				),
				'woo_position'               => array(
					'enum' => array( 'select', 'woocommerce_before_main_content', 'woocommerce_before_single_product', 'woocommerce_before_single_product_summary', 'woocommerce_single_product_summary', 'woocommerce_before_add_to_cart_form', 'woocommerce_before_add_to_cart_button', 'woocommerce_after_add_to_cart_button', 'woocommerce_after_add_to_cart_form', 'woocommerce_after_single_product', 'woocommerce_after_single_product_summary' ),
				),
				'woo_style'                  => array(
					'enum' => array( '1', '2', '3', '3_1', '4', '5', '7', '7_1', '8', '99' ),
				),
				'woo_single_layout_cart_btn' => array(),
				'woo_single_position_center' => array(),
				'woo_single_block_type'      => array(
					'enum' => array( 'block', 'inline', 'inline-block' ),
				),
				'woo_single_margin_top'      => array( 'sanitize' => 'ctc_sanitize_normalize_css_suffix' ),
				'woo_single_margin_bottom'   => array( 'sanitize' => 'ctc_sanitize_normalize_css_suffix' ),
				'woo_single_margin_left'     => array( 'sanitize' => 'ctc_sanitize_normalize_css_suffix' ),
				'woo_single_margin_right'    => array( 'sanitize' => 'ctc_sanitize_normalize_css_suffix' ),
				'woo_shop_add_whatsapp'      => array(),
				'woo_shop_pre_filled'        => array(
					'sanitize'  => 'sanitize_textarea_field',
					'translate' => '{key}',
				),
				'woo_shop_call_to_action'    => array( 'translate' => '{key}' ),
				'woo_shop_style'             => array(
					'enum' => array( '1', '2', '3', '3_1', '4', '5', '7', '7_1', '8', '99' ),
				),
				'woo_shop_layout_cart_btn'   => array(),
				'woo_shop_position_center'   => array(),
				'woo_shop_margin_top'        => array( 'sanitize' => 'ctc_sanitize_normalize_css_suffix' ),
				'woo_shop_margin_bottom'     => array( 'sanitize' => 'ctc_sanitize_normalize_css_suffix' ),
				'woo_shop_margin_left'       => array( 'sanitize' => 'ctc_sanitize_normalize_css_suffix' ),
				'woo_shop_margin_right'      => array( 'sanitize' => 'ctc_sanitize_normalize_css_suffix' ),
			);

			// Add-ons add their keys here (see the file header).
			$keys = apply_filters( 'ht_ctc_fh_settings_schema_keys_ht_ctc_woo_options', $keys );

			return $keys;
		}

		/**
		 * Schema for ht_ctc_group.
		 *
		 * @return array
		 */
		public function ht_ctc_group() {
			// Show / hide per page type.
			// A page type follows the global setting (g), or overrides it.
			$page = array( 'enum' => array( 'g', 'show', 'hide' ) );

			$display = array(
				'global_display'     => array(
					'enum'    => array( 'show', 'hide' ),
					'default' => 'show',
				),
				'home'               => $page,
				'posts'              => $page,
				'pages'              => $page,
				'archive'            => $page,
				'category'           => $page,
				'page_404'           => $page,
				'woo_product'        => $page,
				'woo_shop'           => $page,
				'woo_cart'           => $page,
				'woo_checkout'       => $page,
				'woo_order_received' => $page,
				'woo_account'        => $page,
				'list_hideon_pages'  => array(),
				'list_hideon_cat'    => array(),
				'list_showon_pages'  => array(),
				'list_showon_cat'    => array(),
			);

			// One show / hide key per public custom post type (its slug).
			$display += array_fill_keys( self::get_display_custom_post_type_keys(), $page );

			$keys = array(
				'group_id'             => array(
					'default'   => '',
					'translate' => '{key}__group',
				),
				'call_to_action'       => array(
					'sanitize'  => 'ctc_sanitize_emoji_text',
					'default'   => 'WhatsApp Group',
					'translate' => '{key}__group',
				),
				'style_desktop'        => array( 'default' => '4' ),
				'position_type'        => array(),
				'side_1'               => array(
					'enum'    => array( 'top', 'bottom' ),
					'default' => 'bottom',
				),
				'side_1_value'         => array(
					'sanitize' => 'ctc_sanitize_normalize_css_suffix',
					'default'  => '10px',
				),
				'side_2'               => array(
					'enum'    => array( 'left', 'right' ),
					'default' => 'left',
				),
				'side_2_value'         => array(
					'sanitize' => 'ctc_sanitize_normalize_css_suffix',
					'default'  => '10px',
				),
				'same_settings'        => array( 'default' => '1' ),
				'style_mobile'         => array( 'default' => '2' ),
				'position_type_mobile' => array(),
				'mobile_side_1'        => array(
					'enum'    => array( 'top', 'bottom' ),
					'default' => 'bottom',
				),
				'mobile_side_1_value'  => array(
					'sanitize' => 'ctc_sanitize_normalize_css_suffix',
					'default'  => '10px',
				),
				'mobile_side_2'        => array(
					'enum'    => array( 'left', 'right' ),
					'default' => 'left',
				),
				'mobile_side_2_value'  => array(
					'sanitize' => 'ctc_sanitize_normalize_css_suffix',
					'default'  => '10px',
				),
				'select_styles_issue'  => array(),
				'display_desktop'      => array(
					'enum'    => array( 'show', 'hide' ),
					'default' => 'show',
				),
				'display_mobile'       => array(
					'enum'    => array( 'show', 'hide' ),
					'default' => 'show',
				),
				'display'              => array( 'keys' => $display ),
			);

			// Add-ons add their keys here (see the file header).
			$keys = apply_filters( 'ht_ctc_fh_settings_schema_keys_ht_ctc_group', $keys );

			return $keys;
		}

		/**
		 * Schema for ht_ctc_share.
		 *
		 * @return array
		 */
		public function ht_ctc_share() {
			// Show / hide per page type.
			// A page type follows the global setting (g), or overrides it.
			$page = array( 'enum' => array( 'g', 'show', 'hide' ) );

			$display = array(
				'global_display'     => array(
					'enum'    => array( 'show', 'hide' ),
					'default' => 'show',
				),
				'home'               => $page,
				'posts'              => $page,
				'pages'              => $page,
				'archive'            => $page,
				'category'           => $page,
				'page_404'           => $page,
				'woo_product'        => $page,
				'woo_shop'           => $page,
				'woo_cart'           => $page,
				'woo_checkout'       => $page,
				'woo_order_received' => $page,
				'woo_account'        => $page,
				'list_hideon_pages'  => array(),
				'list_hideon_cat'    => array(),
				'list_showon_pages'  => array(),
				'list_showon_cat'    => array(),
			);

			// One show / hide key per public custom post type (its slug).
			$display += array_fill_keys( self::get_display_custom_post_type_keys(), $page );

			$keys = array(
				'share_text'           => array(
					'default'   => 'Checkout this Awesome page {{url}}',
					'translate' => '{key}__share',
				),
				'webandapi'            => array(),
				'call_to_action'       => array(
					'sanitize'  => 'ctc_sanitize_emoji_text',
					'default'   => 'WhatsApp Share',
					'translate' => '{key}__share',
				),
				'style_desktop'        => array( 'default' => '1' ),
				'position_type'        => array(),
				'side_1'               => array(
					'enum'    => array( 'top', 'bottom' ),
					'default' => 'top',
				),
				'side_1_value'         => array(
					'sanitize' => 'ctc_sanitize_normalize_css_suffix',
					'default'  => '10px',
				),
				'side_2'               => array(
					'enum'    => array( 'left', 'right' ),
					'default' => 'right',
				),
				'side_2_value'         => array(
					'sanitize' => 'ctc_sanitize_normalize_css_suffix',
					'default'  => '10px',
				),
				'same_settings'        => array( 'default' => '1' ),
				'style_mobile'         => array( 'default' => '2' ),
				'position_type_mobile' => array(),
				'mobile_side_1'        => array(
					'enum'    => array( 'top', 'bottom' ),
					'default' => 'top',
				),
				'mobile_side_1_value'  => array(
					'sanitize' => 'ctc_sanitize_normalize_css_suffix',
					'default'  => '10px',
				),
				'mobile_side_2'        => array(
					'enum'    => array( 'left', 'right' ),
					'default' => 'right',
				),
				'mobile_side_2_value'  => array(
					'sanitize' => 'ctc_sanitize_normalize_css_suffix',
					'default'  => '10px',
				),
				'select_styles_issue'  => array(),
				'display_desktop'      => array(
					'enum'    => array( 'show', 'hide' ),
					'default' => 'show',
				),
				'display_mobile'       => array(
					'enum'    => array( 'show', 'hide' ),
					'default' => 'show',
				),
				'display'              => array( 'keys' => $display ),
			);

			// Add-ons add their keys here (see the file header).
			$keys = apply_filters( 'ht_ctc_fh_settings_schema_keys_ht_ctc_share', $keys );

			return $keys;
		}

		/**
		 * Helper: Get custom post type slugs used as display setting keys.
		 *
		 * @return array
		 */
		private static function get_display_custom_post_type_keys() {
			if ( ! function_exists( 'get_post_types' ) ) {
				return array();
			}

			$custom_post_types = get_post_types(
				array(
					'public'   => true,
					'_builtin' => false,
				)
			);

			// WooCommerce product works through the WooCommerce-specific display key.
			if ( is_array( $custom_post_types ) ) {
				unset( $custom_post_types['product'] );
				return array_values( $custom_post_types );
			}

			return array();
		}
	}

} // END class_exists check
