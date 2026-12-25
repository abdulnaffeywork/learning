<?php
/**
 * Shortcode handler for Click to Chat buttons.
 *
 * Provides the [ht-ctc-chat] shortcode and its supported attributes.
 *
 * @package Click_To_Chat
 * @subpackage Chat
 * @since 2.0
 */

if ( ! defined( 'ABSPATH' ) ) {
	exit;
}

if ( ! class_exists( 'HT_CTC_Chat_Shortcode' ) ) {

	/**
	 * Generates chat shortcode output.
	 */
	class HT_CTC_Chat_Shortcode {

		/**
		 * Hook shortcode registration to init.
		 *
		 * @return void
		 */
		public function __construct() {
			add_action( 'init', array( $this, 'shortcodes_init' ) );
		}

		/**
		 * Register the chat shortcode with WordPress.
		 *
		 * @return void
		 */
		public function shortcodes_init() {
			add_shortcode( 'ht-ctc-chat', array( $this, 'shortcode' ) );

			$this->legacy_shortcodes_init();
		}

		/**
		 * Sites moved over from the previous (legacy) interface: register its
		 * shortcode name ([chat] by default, ccw_options['shortcode']), unless
		 * something else owns it.
		 *
		 * @since 4.48
		 * @return void
		 */
		private function legacy_shortcodes_init() {

			// Only sites the DB update moved over (HT_CTC_Legacy_Migration::legacy_interface_update()).
			$switch = get_option( 'ht_ctc_switch' );

			if ( ! isset( $switch['auto_migrated'] ) ) {
				return;
			}

			$ccw = get_option( 'ccw_options' );

			$name = isset( $ccw['shortcode'] ) ? preg_replace( '/[^A-Za-z0-9_\-]/', '', (string) $ccw['shortcode'] ) : '';
			if ( '' === $name ) {
				$name = 'chat';
			}

			if ( 0 === strpos( $name, 'ht-ctc-' ) || shortcode_exists( $name ) ) {
				return;
			}

			add_shortcode( $name, array( $this, 'legacy_shortcode' ) );
		}

		/**
		 * Render a legacy shortcode as [ht-ctc-chat].
		 *
		 * Not carried over: the per-shortcode colour attributes (s1_*, s6_color, ...)
		 * and inline_issue; type="group_chat" / group_id are ignored and render a
		 * chat button.
		 *
		 * @since 4.48
		 * @param array|string $atts    Legacy shortcode attributes.
		 * @param string|null  $content Enclosed content (unused).
		 * @return string
		 */
		public function legacy_shortcode( $atts = array(), $content = null ) {

			$ccw  = get_option( 'ccw_options', array() );
			$atts = is_array( $atts ) ? $atts : array();

			// Legacy "Enable shortcodes" off: the shortcode printed nothing.
			if ( isset( $ccw['enable_sc'] ) && '1' === (string) $ccw['enable_sc'] ) {
				return '';
			}

			$new = array();

			foreach ( array( 'position', 'top', 'right', 'bottom', 'left', 'home' ) as $key ) {
				if ( isset( $atts[ $key ] ) ) {
					$new[ $key ] = $atts[ $key ];
				}
			}

			// Legacy hid on "true"; the new shortcode hides on "yes".
			foreach ( array( 'hide_mobile', 'hide_desktop' ) as $key ) {
				if ( isset( $atts[ $key ] ) && 'true' === $atts[ $key ] ) {
					$new[ $key ] = 'yes';
				}
			}

			// Legacy style → new style.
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

			// No style: legacy used the site's (desktop) style on every device.
			// An unknown style falls to the new shortcode's style for the device.
			$style = isset( $atts['style'] ) ? $atts['style'] : ( isset( $ccw['style'] ) ? $ccw['style'] : '' );
			$style = trim( (string) $style );
			if ( isset( $styles[ $style ] ) ) {
				$new['style'] = $styles[ $style ];
			}

			// No num: the new shortcode uses the number from the settings.
			if ( isset( $atts['num'] ) ) {
				$new['number'] = $atts['num'];
			}
			if ( isset( $atts['val'] ) ) {
				$new['call_to_action'] = $atts['val'];
			}
			if ( isset( $atts['text'] ) ) {
				$new['pre_filled'] = $atts['text'];
			}

			return $this->shortcode( $new, $content, 'ht-ctc-chat' );
		}

		/**
		 * Render the chat shortcode.
		 *
		 * @param array       $atts      Shortcode attributes.
		 * @param string|null $content   Enclosed content (unused).
		 * @param string      $shortcode Shortcode tag.
		 * @return string Rendered markup or an empty string when hidden.
		 */
		public function shortcode( $atts = array(), $content = null, $shortcode = '' ) {

			$options     = HT_CTC_Utils::get_option( 'ht_ctc_chat_options' );
			$woo_options = HT_CTC_Utils::get_option( 'ht_ctc_woo_options' );
			$ht_ctc_os   = array();

			$call_to_action = esc_attr( $options['call_to_action'] );
			$pre_filled     = esc_attr( $options['pre_filled'] );

			// phpcs:ignore WordPress.NamingConventions.PrefixAllGlobals.NonPrefixedHooknameFound -- WPML / Polylang hook, not ours.
			$call_to_action = apply_filters( 'wpml_translate_single_string', $call_to_action, 'Click to Chat for WhatsApp', 'call_to_action' );
			// phpcs:ignore WordPress.NamingConventions.PrefixAllGlobals.NonPrefixedHooknameFound -- WPML / Polylang hook, not ours.
			$pre_filled = apply_filters( 'wpml_translate_single_string', $pre_filled, 'Click to Chat for WhatsApp', 'pre_filled' );

			// @since 4.3 if shortcode number attribute is not added, global number will be used at js.
			// $number = (isset($options['number'])) ? esc_attr($options['number']) : '';
			// if woocommerce single product page
			$style_desktop = ( isset( $options['style_desktop'] ) ) ? esc_attr( $options['style_desktop'] ) : '2';
			if ( isset( $options['same_settings'] ) ) {
				$style_mobile = $style_desktop;
			} else {
				$style_mobile = ( isset( $options['style_mobile'] ) ) ? esc_attr( $options['style_mobile'] ) : '2';
			}

			$is_mobile = ht_ctc()->device_type->is_mobile();

			$style = $style_desktop;
			if ( 'yes' === $is_mobile ) {
				$style = $style_mobile;
			}

			if ( function_exists( 'is_product' ) && function_exists( 'wc_get_product' ) ) {
				if ( is_product() ) {

					// $product = wc_get_product();

					// $name = $product->get_name();
					// // $title = $product->get_title();
					// $price         = $product->get_price();
					// $regular_price = $product->get_regular_price();
					// $sku           = $product->get_sku();

					// pre-filled
					if ( isset( $woo_options['woo_pre_filled'] ) && '' !== $woo_options['woo_pre_filled'] ) {
						$pre_filled = esc_attr( $woo_options['woo_pre_filled'] );
						// phpcs:ignore WordPress.NamingConventions.PrefixAllGlobals.NonPrefixedHooknameFound -- WPML / Polylang hook, not ours.
						$pre_filled = apply_filters( 'wpml_translate_single_string', $pre_filled, 'Click to Chat for WhatsApp', 'woo_pre_filled' );
					}
					// variables now works in default pre_filled also
					// $pre_filled = str_replace( array( '{product}', '{price}', '{regular_price}', '{sku}' ), array( $name, $price, $regular_price, $sku ), $pre_filled );

					// call to action
					if ( isset( $woo_options['woo_call_to_action'] ) && '' !== $woo_options['woo_call_to_action'] ) {
						$call_to_action = esc_attr( $woo_options['woo_call_to_action'] );
						// phpcs:ignore WordPress.NamingConventions.PrefixAllGlobals.NonPrefixedHooknameFound -- WPML / Polylang hook, not ours.
						$call_to_action = apply_filters( 'wpml_translate_single_string', $call_to_action, 'Click to Chat for WhatsApp', 'woo_call_to_action' );
						// $call_to_action = str_replace( array( '{product}', '{price}', '{regular_price}', '{sku}' ), array( $name, $price, $regular_price, $sku ), $call_to_action );
					}
				}
			}

			// $content = do_shortcode($content);

			// $ccw_options_cs = get_option('ccw_options_cs');
			// use like  $ccw_options_cs['']

			$a = shortcode_atts(
				array(
					// If the shortcode doesn't explicitly define a number, the frontend JS app.dev.js
					// will automatically fall back to the global number (ctc.number) defined in settings.
					'number'           => '',
					'call_to_action'   => $call_to_action,
					'pre_filled'       => $pre_filled,
					'style'            => $style,

					'position'         => '',
					'top'              => '',
					'right'            => '',
					'bottom'           => '',
					'left'             => '',
					'home'             => '',  // home -  to hide on experts ..
					'hide_mobile'      => '',
					'hide_desktop'     => '',

					's5_img_position'  => '',  // left, right
					's5_img_url'       => '',
					's5_line_2'        => '',

					's8_width'         => '',
					's8_icon_position' => '',  // left, right, hide

				),
				$atts,
				$shortcode
			);
			// use like -  '.esc_attr($a["title"]).'

			// number: digits only; multiple numbers are not supported here.
			$number = preg_replace( '/\D/', '', $a['number'] );
			$number = ltrim( $number, '0' );

			// pre-filled text
			$page_url   = get_permalink();
			$post_title = esc_html( get_the_title() );

			$pre_filled = esc_attr( $a['pre_filled'] );
			$pre_filled = str_replace( array( '{{url}}', '{url}', '{{title}}', '{title}', '{{site}}', '{site}' ), array( $page_url, $page_url, $post_title, $post_title, HT_CTC_BLOG_NAME, HT_CTC_BLOG_NAME ), $pre_filled );

			// call to action
			$call_to_action = esc_attr( $a['call_to_action'] );

			if ( function_exists( 'is_product' ) && function_exists( 'wc_get_product' ) ) {
				if ( is_product() ) {

					$product = wc_get_product();

					if ( $product ) {
						$name = $product->get_name();
						// $title = $product->get_title();
						$price         = $product->get_price();
						$regular_price = $product->get_regular_price();
						$sku           = $product->get_sku();

						// variables now works in default pre_filled also
						$pre_filled = str_replace( array( '{product}', '{price}', '{regular_price}', '{sku}' ), array( $name, $price, $regular_price, $sku ), $pre_filled );
						// call to action: escape product values since templates output $call_to_action directly.
						$call_to_action = str_replace(
							array( '{product}', '{price}', '{regular_price}', '{sku}' ),
							array( esc_attr( $name ), esc_attr( $price ), esc_attr( $regular_price ), esc_attr( $sku ) ),
							$call_to_action
						);
					}
				}
			}

			// output: is throwing '1', '4', '6, '8' in string only
			if ( '' === $call_to_action ) {
				if ( '1' === $style || '4' === $style || '6' === $style || '8' === $style ) {
					$call_to_action = 'WhatsApp us';
				}
			}

			// hide on devices
			// if 'yes' then hide
			$hide_mobile  = esc_attr( $a['hide_mobile'] );
			$hide_desktop = esc_attr( $a['hide_desktop'] );

			if ( 'yes' === $is_mobile ) {
				if ( 'yes' === $hide_mobile ) {
					return '';
				}
			} elseif ( 'yes' === $hide_desktop ) {
					return '';
			}

			$position = '';
			if ( isset( $a['position'] ) && '' !== $a['position'] && is_string( $a['position'] ) ) {
				$allowed_positions = array( 'fixed', 'relative', 'absolute', 'static', 'sticky' );
				$position_raw      = strtolower( trim( $a['position'] ) );
				$position          = in_array( $position_raw, $allowed_positions, true ) ? $position_raw : '';
			}

			$top    = ( '' !== $a['top'] ) ? $this->ctc_sanitize_css_offset( $a['top'] ) : '';
			$right  = ( '' !== $a['right'] ) ? $this->ctc_sanitize_css_offset( $a['right'] ) : '';
			$bottom = ( '' !== $a['bottom'] ) ? $this->ctc_sanitize_css_offset( $a['bottom'] ) : '';
			$left   = ( '' !== $a['left'] ) ? $this->ctc_sanitize_css_offset( $a['left'] ) : '';

			// style-8 width: same rule as the offsets (no ; or :), so it can only set the width.
			$a['s8_width'] = ( '' !== $a['s8_width'] ) ? $this->ctc_sanitize_css_offset( $a['s8_width'] ) : '';

			$css = '';

			if ( '' !== $position ) {
				$css .= 'position:' . $position . ';';
			}
			if ( '' !== $top ) {
				$css .= 'top:' . $top . ';';
			}
			if ( '' !== $right ) {
				$css .= 'right:' . $right . ';';
			}
			if ( '' !== $bottom ) {
				$css .= 'bottom:' . $bottom . ';';
			}
			if ( '' !== $left ) {
				$css .= 'left:' . $left . ';';
			}

			// to hide styles in home, archive, category pages
			$home = esc_attr( $a['home'] );
			// $position !== 'fixed' why !== to avoid double time adding display: none ..
			if ( 'fixed' !== $position && 'hide' === $home && ( is_home() || is_category() || is_archive() ) ) {
				$css .= 'display:none;';
			}
			// By default position: fixed style hide on home screen,
			// if plan to show, then add hide='show' ( actually something not equal to 'hide' )
			if ( 'fixed' === $position && 'show' !== $home && ( is_home() || is_category() || is_archive() ) ) {
				$css .= 'display:none;';
			}

			$return_type = 'chat';

			$style = esc_attr( $a['style'] );
			$style = sanitize_file_name( $style );

			$type        = 'chat-sc';
			$class_names = "ht-ctc-sc ht-ctc-sc-chat sc-style-$style";

			// analytics
			$ht_ctc_os['data-attributes'] = '';
			$ht_ctc_os['class_names']     = '';

			// Hooks
			$ht_ctc_os = apply_filters( 'ht_ctc_fh_os', $ht_ctc_os );

			$data_number = '';
			// if number not null, then add data-number attribute
			if ( '' !== $number ) {
				$data_number .= ' data-number="' . esc_attr( $number ) . '"';
			}

			$o = '';

			// shortcode template file path
			$sc_path = plugin_dir_path( HT_CTC_PLUGIN_FILE ) . 'new/inc/styles-shortcode/sc-style-' . $style . '.php';

			if ( is_file( $sc_path ) ) {
				$o .= '<div ' . $data_number . ' data-pre_filled="' . esc_attr( $pre_filled ) . '" data-style="' . $style . '" style="display: inline; cursor: pointer; z-index: 99999999; ' . $css . '" class="' . $class_names . ' ht-ctc-inline">';
				include $sc_path;
				$o .= '</div>';
			}

			return $o;
		}

		/**
		 * Sanitize a single CSS value from a shortcode attribute.
		 *
		 * Used for the offsets (`top`, `right`, `bottom`, `left`) and for `s8_width`.
		 *
		 * Checks characters only, not units: letters, digits, space and . % + - ( ) , !
		 * are allowed, so `20px`, `50%`, `auto` and `calc(100% - 20px)` pass. Anything with
		 * `;`, `:`, quotes or `<` is rejected, so the value can never add a second CSS
		 * property or leave the style attribute. A value that is not valid CSS (e.g. `abc`)
		 * can pass, but the browser just ignores it. Trailing `;` are trimmed.
		 *
		 * @param mixed $val Raw shortcode attribute value.
		 * @return string Sanitized CSS value or empty string.
		 */
		private function ctc_sanitize_css_offset( $val ) {
			if ( ! is_scalar( $val ) || is_bool( $val ) || '' === $val ) {
				return '';
			}
			$val = trim( rtrim( trim( (string) $val ), ';' ) );
			if ( '' === $val || ! preg_match( '/^[a-zA-Z0-9.%+\-\s(),!]+$/', $val ) ) {
				return '';
			}
			return esc_attr( $val );
		}
	}


	new HT_CTC_Chat_Shortcode();

} // END class_exists check
