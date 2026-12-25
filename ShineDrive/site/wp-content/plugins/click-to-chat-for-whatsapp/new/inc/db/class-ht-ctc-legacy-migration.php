<?php
/**
 * Previous (legacy, pre-2.0) interface → new interface, once per site.
 *
 * Called from HT_CTC_DB::db() for a site that still has ccw_options['number'] and
 * has not switched. Kept apart from the version upgrades (class-ht-ctc-update-db.php):
 * it runs on a condition, not a version marker. It stays now that prev/ is removed
 * (4.49): a site can update from 4.47 or older straight to any later version.
 * Design and maps: dev/docs/legacy-migration-plan.md.
 *
 * @package Click_To_Chat
 * @since 4.48
 */

if ( ! defined( 'ABSPATH' ) ) {
	exit;
}

if ( ! class_exists( 'HT_CTC_Legacy_Migration' ) ) {

	/**
	 * Converts the legacy options into the new interface's options.
	 */
	class HT_CTC_Legacy_Migration {

		/**
		 * Previous (legacy, pre-2.0) interface → new interface.
		 *
		 * Called once from HT_CTC_DB::db() for a site with ccw_options['number']
		 * that has not switched yet, after the defaults are written. Reads
		 * ccw_options, ccw_options_cs and ht_ccw_ga (never changed or deleted) and
		 * writes the new options so the widget looks and behaves as before. Sets
		 * ht_ctc_switch['auto_migrated'] last, which marks it done.
		 *
		 * @since 4.48
		 * @return void
		 */
		public static function legacy_interface_update() {

			$ccw = get_option( 'ccw_options', array() );
			$cs  = get_option( 'ccw_options_cs', array() );
			$ga  = get_option( 'ht_ccw_ga', array() );

			$legacy = array_merge( self::legacy_defaults(), is_array( $ccw ) ? $ccw : array() );
			$cs     = is_array( $cs ) ? $cs : array();
			$ga     = is_array( $ga ) ? $ga : array();

			$options = array();
			$remove  = array();

			$legacy_style_desktop = self::legacy_val( $legacy, 'style', '9' );
			$legacy_style_mobile  = self::legacy_val( $legacy, 'stylemobile', '3' );
			$style_desktop        = self::legacy_map_style( $legacy_style_desktop );
			$style_mobile         = self::legacy_map_style( $legacy_style_mobile );

			// Widget-level fields shared by the chat and group rows.
			$widget = array_merge(
				self::legacy_map_position( $legacy ),
				array(
					'style_desktop'   => ( '' === $style_desktop ) ? '2' : $style_desktop,
					'style_mobile'    => ( '' === $style_mobile ) ? '2' : $style_mobile,
					'display_desktop' => ( '' === $style_desktop ) ? 'hide' : 'show',
					'display_mobile'  => ( '' === $style_mobile ) ? 'hide' : 'show',
				)
			);

			$same_settings = ( $style_desktop === $style_mobile );
			if ( $same_settings ) {
				$widget['same_settings'] = '1';
			}

			$display = self::legacy_map_display( $legacy );

			$is_group_mode = ( 'group_chat' === self::legacy_val( $legacy, 'return_type', 'chat' ) );
			$group_id      = preg_replace( '/[^A-Za-z0-9]/', '', self::legacy_val( $legacy, 'group_id', '' ) );

			// Chat.
			$chat = array_merge(
				$widget,
				array(
					// The legacy front end used exactly this at render time.
					'number'          => preg_replace( '/[^0-9+]/', '', self::legacy_val( $legacy, 'number', '' ) ),
					'pre_filled'      => self::legacy_val( $legacy, 'initial', '' ),
					'call_to_action'  => self::legacy_val( $legacy, 'input_placeholder', 'WhatsApp us' ),
					'display'         => $display,
					// Legacy desktop opened web.whatsapp.com unless "App First" was on.
					'url_structure_d' => isset( $legacy['app_first'] ) ? '' : 'web',
				)
			);

			if ( $is_group_mode ) {
				// The floating widget was the group button; the chat widget stays off.
				$chat['display'] = array( 'global_display' => 'hide' );
			}

			$options['ht_ctc_chat_options'] = $chat;
			if ( ! $same_settings ) {
				$remove['ht_ctc_chat_options'] = array( 'same_settings' );
			}

			// Group. Also set up in chat mode when a group id is saved, so legacy
			// group shortcodes keep working; the floating group widget stays hidden there.
			$othersettings = array();

			if ( $is_group_mode || '' !== $group_id ) {
				$options['ht_ctc_group'] = array_merge(
					$widget,
					array(
						'group_id'       => $group_id,
						'call_to_action' => self::legacy_val( $legacy, 'input_placeholder', 'WhatsApp us' ),
						'display'        => ( $is_group_mode ) ? $display : array( 'global_display' => 'hide' ),
					)
				);
				if ( ! $same_settings ) {
					$remove['ht_ctc_group'] = array( 'same_settings' );
				}

				$othersettings['enable_group'] = '1';
			}

			// Animation on load. Only names the new interface offers carry over.
			// The legacy hover animation has no equivalent.
			$an_on_load               = self::legacy_val( $cs, 'an_on_load', 'no-animation' );
			$othersettings['an_type'] = in_array( $an_on_load, array( 'bounce', 'flash', 'pulse', 'heartBeat', 'flip', 'tada' ), true ) ? $an_on_load : 'no-animation';

			// Analytics: legacy only had Google Analytics. Keep its state; GTM and
			// Pixel stay off. Also on a site that tried the new interface and went
			// back: its leftover analytics (and the upgrade that turns gtm on) must
			// not start tracking on a legacy site.
			$remove['ht_ctc_othersettings'] = array( 'gtm', 'fb_pixel' );

			if ( isset( $legacy['google_analytics'] ) ) {
				$othersettings['g_an']            = 'ga4';
				$othersettings['g_an_event_name'] = self::legacy_map_ga_value( $ga, 'ga_action', 'Click' );
				$othersettings['g_an_params']     = array(
					array(
						'key'   => 'event_category',
						'value' => self::legacy_map_ga_value( $ga, 'ga_category', 'Click to Chat for WhatsApp' ),
					),
					array(
						'key'   => 'event_label',
						'value' => self::legacy_map_ga_value( $ga, 'ga_label', '{url}' ),
					),
				);
			} else {
				$remove['ht_ctc_othersettings'][] = 'g_an';
			}

			// Legacy had no entry effect: the widget just appeared.
			$othersettings['show_effect'] = 'no-show-effects';

			$options['ht_ctc_othersettings'] = $othersettings;

			// Per-style appearance, for every legacy style: legacy shortcodes could
			// use any style and followed these settings. Where legacy styles share
			// a new style (5, 6, 7 → 7) the last one wins, so the selected styles
			// come last: mobile, then desktop.
			$legacy_styles = array( '2', '3', '4', '5', '6', '7', '8', '9', '99', $legacy_style_mobile, $legacy_style_desktop );

			foreach ( $legacy_styles as $legacy_style ) {
				foreach ( self::legacy_map_customize_styles( $legacy_style, $cs ) as $option_name => $values ) {
					$options[ $option_name ] = isset( $options[ $option_name ] ) ? array_merge( $options[ $option_name ], $values ) : $values;
				}
			}

			// Legacy style 1 was a text-only button, also in shortcodes; new style 1
			// adds an icon by default.
			$remove['ht_ctc_s1'] = array( 's1_add_icon' );

			// Write.
			$groups = array_unique( array_merge( array_keys( $options ), array_keys( $remove ) ) );

			foreach ( $groups as $option_name ) {
				// The stored row as is, or its schema defaults when it doesn't
				// exist yet. Never merge defaults under a stored row: an unchecked
				// toggle is a missing key.
				$current = HT_CTC_Utils::get_option( $option_name, array() );
				if ( ! is_array( $current ) ) {
					$current = array();
				}

				$updated = array_merge( $current, isset( $options[ $option_name ] ) ? $options[ $option_name ] : array() );

				if ( isset( $remove[ $option_name ] ) ) {
					foreach ( $remove[ $option_name ] as $key ) {
						unset( $updated[ $key ] );
					}
				}

				update_option( $option_name, $updated );
			}

			$switch = get_option( 'ht_ctc_switch', array() );
			$switch = is_array( $switch ) ? $switch : array();

			// 'interface' is left as it was: a site downgraded to 4.47 or older then
			// loads that version's prev/ again with its untouched legacy options.
			$switch['auto_migrated']         = (string) time();
			$switch['auto_migrated_version'] = HT_CTC_VERSION;
			update_option( 'ht_ctc_switch', $switch );
		}

		/**
		 * Legacy defaults, as prev/admin/default-values.php wrote them (prev/ removed in 4.49).
		 *
		 * @return array
		 */
		private static function legacy_defaults() {
			return array(
				'enable'            => '2',
				'number'            => '',
				'initial'           => '',
				'input_placeholder' => 'WhatsApp us',
				'position'          => '1',
				'style'             => '9',
				'stylemobile'       => '3',
				'position-1_bottom' => '10px',
				'position-1_right'  => '10px',
				'position-2_bottom' => '10px',
				'position-2_left'   => '10px',
				'position-3_top'    => '10px',
				'position-3_left'   => '10px',
				'position-4_top'    => '10px',
				'position-4_right'  => '10px',
				'list_hideon_pages' => '',
				'list_hideon_cat'   => '',
				'return_type'       => 'chat',
				'group_id'          => '',
			);
		}

		/**
		 * Legacy style id → new style id. '' means the legacy site rendered
		 * nothing (style 0 = hidden on that device, or an unknown id).
		 *
		 * 4.1 and 8.1 are shortcode-only legacy variants.
		 *
		 * @param string $legacy Legacy style id.
		 * @return string
		 */
		private static function legacy_map_style( $legacy ) {
			// phpcs:disable Universal.Arrays.MixedArrayKeyTypes -- legacy ids 4.1 / 8.1 stay string keys, the rest become ints.
			$styles = array(
				'1'   => '1',
				'2'   => '6',
				'3'   => '3',
				'4'   => '4',
				'4.1' => '4',
				'5'   => '7',
				'6'   => '7',
				'7'   => '7',
				'8'   => '8',
				'8.1' => '8',
				'9'   => '2',
				'99'  => '99',
			);
			// phpcs:enable Universal.Arrays.MixedArrayKeyTypes -- end of the legacy style map.

			$legacy = trim( (string) $legacy );

			return isset( $styles[ $legacy ] ) ? $styles[ $legacy ] : '';
		}

		/**
		 * Legacy position 1-4 → side_1 / side_2, the same on mobile (legacy had one position).
		 *
		 * @param array $legacy Legacy options.
		 * @return array
		 */
		private static function legacy_map_position( $legacy ) {
			$corners = array(
				'1' => array( 'bottom', 'right' ),
				'2' => array( 'bottom', 'left' ),
				'3' => array( 'top', 'left' ),
				'4' => array( 'top', 'right' ),
			);

			$position = self::legacy_val( $legacy, 'position', '1' );
			if ( ! isset( $corners[ $position ] ) ) {
				$position = '1';
			}

			$side_1 = $corners[ $position ][0];
			$side_2 = $corners[ $position ][1];

			$side_1_value = self::legacy_map_offset( self::legacy_val( $legacy, "position-{$position}_{$side_1}", '10px' ) );
			$side_2_value = self::legacy_map_offset( self::legacy_val( $legacy, "position-{$position}_{$side_2}", '10px' ) );

			return array(
				'side_1'              => $side_1,
				'side_1_value'        => $side_1_value,
				'side_2'              => $side_2,
				'side_2_value'        => $side_2_value,
				'mobile_side_1'       => $side_1,
				'mobile_side_1_value' => $side_1_value,
				'mobile_side_2'       => $side_2,
				'mobile_side_2_value' => $side_2_value,
			);
		}

		/**
		 * A bare number gets "px"; empty falls back to the legacy default.
		 *
		 * @param string $value Legacy offset.
		 * @return string
		 */
		private static function legacy_map_offset( $value ) {
			if ( '' === $value ) {
				return '10px';
			}
			return is_numeric( $value ) ? $value . 'px' : $value;
		}

		/**
		 * Legacy hide rules → the new display sub-array (global "show" + hides).
		 *
		 * @param array $legacy Legacy options.
		 * @return array
		 */
		private static function legacy_map_display( $legacy ) {

			$display = array(
				'global_display' => ( '1' === self::legacy_val( $legacy, 'enable', '2' ) ) ? 'hide' : 'show',
			);

			// Legacy "posts" was is_single(): every single post type except pages,
			// which includes WooCommerce products.
			if ( isset( $legacy['hideon_posts'] ) ) {
				$display['posts']       = 'hide';
				$display['woo_product'] = 'hide';
			}
			if ( isset( $legacy['hideon_page'] ) ) {
				$display['pages'] = 'hide';
			}
			// The new interface treats the blog home and the front page as one.
			if ( isset( $legacy['hideon_homepage'] ) || isset( $legacy['hideon_frontpage'] ) ) {
				$display['home'] = 'hide';
			}
			if ( isset( $legacy['hideon_category'] ) ) {
				$display['category'] = 'hide';
			}
			if ( isset( $legacy['hideon_archive'] ) ) {
				$display['archive'] = 'hide';
			}
			if ( isset( $legacy['hideon_404'] ) ) {
				$display['page_404'] = 'hide';
			}

			$pages = self::legacy_clean_csv( self::legacy_val( $legacy, 'list_hideon_pages', '' ) );
			if ( '' !== $pages ) {
				$display['list_hideon_pages'] = $pages;
			}

			// Category names on both sides, matched case-insensitively.
			$cats = self::legacy_clean_csv( self::legacy_val( $legacy, 'list_hideon_cat', '' ) );
			if ( '' !== $cats ) {
				$display['list_hideon_cat'] = $cats;
			}

			return $display;
		}

		/**
		 * Legacy customize styles (ccw_options_cs) of one legacy style → the new
		 * style's option row. Legacy floating icons had no call-to-action label,
		 * so the icon styles get cta_type "hide".
		 *
		 * @param string $legacy_style Legacy style id.
		 * @param array  $cs           ccw_options_cs.
		 * @return array Option name => values.
		 */
		private static function legacy_map_customize_styles( $legacy_style, $cs ) {

			switch ( trim( (string) $legacy_style ) ) {

				case '2':
					return array(
						'ht_ctc_s6' => array(
							's6_txt_color'               => self::legacy_map_color( self::legacy_val( $cs, 's2_text_color', 'initial' ) ),
							's6_txt_color_on_hover'      => self::legacy_map_color( self::legacy_val( $cs, 's2_text_color_onhover', 'initial' ) ),
							's6_txt_decoration'          => self::legacy_val( $cs, 's2_decoration', 'initial' ),
							's6_txt_decoration_on_hover' => self::legacy_val( $cs, 's2_decoration_onhover', 'initial' ),
						),
					);

				case '3':
					return array(
						'ht_ctc_s3' => array(
							's3_img_size' => self::legacy_val( $cs, 's3_icon_size', '34px' ),
							'cta_type'    => 'hide',
						),
					);

				case '4':
					return array(
						'ht_ctc_s4' => array(
							's4_text_color' => self::legacy_val( $cs, 's4_text_color', 'rgba(0, 0, 0, 0.6)' ),
							's4_bg_color'   => self::legacy_val( $cs, 's4_background_color', '#e4e4e4' ),
						),
					);

				case '5':
					// Plain icon in its own colour: style 7 with no background and no padding.
					// An empty background colour is ignored by the browser (no fill).
					return array(
						'ht_ctc_s7' => array(
							's7_icon_size'          => self::legacy_val( $cs, 's5_icon_size', '24px' ),
							's7_icon_color'         => self::legacy_val( $cs, 's5_color', '#25D366' ),
							's7_icon_color_hover'   => self::legacy_val( $cs, 's5_hover_color', '#00e51e' ),
							's7_border_size'        => '0px',
							's7_border_color'       => '',
							's7_border_color_hover' => '',
							's7_border_radius'      => '0px',
							'cta_type'              => 'hide',
						),
					);

				case '6':
					return array(
						'ht_ctc_s7' => array(
							's7_icon_size'          => self::legacy_val( $cs, 's6_icon_size', '24px' ),
							's7_icon_color'         => self::legacy_val( $cs, 's6_color', '#ffffff' ),
							's7_icon_color_hover'   => self::legacy_val( $cs, 's6_hover_color', '#000' ),
							's7_border_size'        => self::legacy_icon_padding( self::legacy_val( $cs, 's6_circle_height', '48px' ), self::legacy_val( $cs, 's6_icon_size', '24px' ) ),
							's7_border_color'       => self::legacy_val( $cs, 's6_circle_background_color', '#25D366' ),
							's7_border_color_hover' => self::legacy_val( $cs, 's6_circle_background_hover_color', '#00e51e' ),
							's7_border_radius'      => '50%',
							'cta_type'              => 'hide',
						),
					);

				case '7':
					return array(
						'ht_ctc_s7' => array(
							's7_icon_size'          => self::legacy_val( $cs, 's7_icon_size', '24px' ),
							's7_icon_color'         => self::legacy_val( $cs, 's7_color', '#ffffff' ),
							's7_icon_color_hover'   => self::legacy_val( $cs, 's7_hover_color', '#000' ),
							's7_border_size'        => self::legacy_icon_padding( self::legacy_val( $cs, 's7_box_height', '48px' ), self::legacy_val( $cs, 's7_icon_size', '24px' ) ),
							's7_border_color'       => self::legacy_val( $cs, 's7_box_background_color', '#25D366' ),
							's7_border_color_hover' => self::legacy_val( $cs, 's7_box_background_hover_color', '#00e51e' ),
							's7_border_radius'      => '0px',
							'cta_type'              => 'hide',
						),
					);

				case '8':
					return array(
						'ht_ctc_s8' => array(
							's8_txt_color'           => self::legacy_val( $cs, 's8_text_color', '#ffffff' ),
							's8_bg_color'            => self::legacy_val( $cs, 's8_background_color', '#26a69a' ),
							's8_icon_color'          => self::legacy_val( $cs, 's8_icon_color', '#ffffff' ),
							's8_txt_color_on_hover'  => self::legacy_val( $cs, 's8_text_color_onhover', '#ffffff' ),
							's8_bg_color_on_hover'   => self::legacy_val( $cs, 's8_background_color_onhover', '#26a69a' ),
							's8_icon_color_on_hover' => self::legacy_val( $cs, 's8_icon_color_onhover', '#ffffff' ),
							's8_icon_position'       => self::legacy_val( $cs, 's8_icon_float', 'right' ),
						),
					);

				case '9':
					return array(
						'ht_ctc_s2' => array(
							's2_img_size' => self::legacy_val( $cs, 's9_icon_size', '48px' ),
							'cta_type'    => 'hide',
						),
					);

				case '99':
					// Empty width = auto, as in legacy. An empty image falls back to
					// the fallback image in both interfaces.
					return array(
						'ht_ctc_s99' => array(
							's99_dekstop_img_url'    => self::legacy_val( $cs, 's99_desktop_img', '' ),
							's99_mobile_img_url'     => self::legacy_val( $cs, 's99_mobile_img', '' ),
							's99_desktop_img_height' => self::legacy_val( $cs, 's99_img_height_desktop', '99px' ),
							's99_desktop_img_width'  => self::legacy_val( $cs, 's99_img_width_desktop', '' ),
							's99_mobile_img_height'  => self::legacy_val( $cs, 's99_img_height_mobile', '50px' ),
							's99_mobile_img_width'   => self::legacy_val( $cs, 's99_img_width_mobile', '' ),
						),
					);
			}

			return array();
		}

		/**
		 * Padding that keeps the icon centred in a legacy circle/box of $box.
		 *
		 * @param string $box  Box height, e.g. "48px".
		 * @param string $icon Icon size, e.g. "24px".
		 * @return string
		 */
		private static function legacy_icon_padding( $box, $icon ) {
			if ( preg_match( '/^(\d+(?:\.\d+)?)px$/', $box, $b ) && preg_match( '/^(\d+(?:\.\d+)?)px$/', $icon, $i ) && (float) $b[1] > (float) $i[1] ) {
				return ( ( (float) $b[1] - (float) $i[1] ) / 2 ) . 'px';
			}
			return '12px';
		}

		/**
		 * Legacy "initial" colour = inherit from theme = empty in the new interface.
		 *
		 * @param string $value Colour.
		 * @return string
		 */
		private static function legacy_map_color( $value ) {
			return ( 'initial' === $value ) ? '' : $value;
		}

		/**
		 * Legacy GA fields used {{url}} and {{title}}; the new params use {url} and {title}.
		 *
		 * @param array  $ga       ht_ccw_ga.
		 * @param string $key      Key.
		 * @param string $fallback Fallback.
		 * @return string
		 */
		private static function legacy_map_ga_value( $ga, $key, $fallback ) {
			return str_replace( array( '{{url}}', '{{title}}' ), array( '{url}', '{title}' ), self::legacy_val( $ga, $key, $fallback ) );
		}

		/**
		 * Normalise a comma list: trimmed, empties dropped, ", " separated.
		 *
		 * @param string $value Comma-separated values.
		 * @return string
		 */
		private static function legacy_clean_csv( $value ) {
			if ( '' === $value ) {
				return '';
			}

			return implode( ', ', array_filter( array_map( 'trim', explode( ',', $value ) ), 'strlen' ) );
		}

		/**
		 * Trimmed string value, or $fallback when missing or not a scalar.
		 *
		 * @param array  $arr      Source.
		 * @param string $key      Key.
		 * @param string $fallback Fallback.
		 * @return string
		 */
		private static function legacy_val( $arr, $key, $fallback ) {
			if ( ! isset( $arr[ $key ] ) || ! is_scalar( $arr[ $key ] ) ) {
				return $fallback;
			}
			return trim( (string) $arr[ $key ] );
		}
	}

} // END class_exists check
