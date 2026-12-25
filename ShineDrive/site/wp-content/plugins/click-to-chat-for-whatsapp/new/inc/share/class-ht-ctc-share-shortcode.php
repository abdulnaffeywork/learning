<?php
/**
 * Share shortcode handler.
 *
 * Provides the [ht-ctc-share] shortcode and its supported attributes.
 *
 * @package Click_To_Chat
 * @subpackage Shortcodes
 * @since 2.0
 */

if ( ! defined( 'ABSPATH' ) ) {
	exit;
}

if ( ! class_exists( 'HT_CTC_Share_Shortcode' ) ) {

	/**
	 * Generates the Share shortcode output.
	 */
	class HT_CTC_Share_Shortcode {

		/**
		 * Hook shortcode registration to init.
		 *
		 * @return void
		 */
		public function __construct() {
			add_action( 'init', array( $this, 'shortcodes_init' ) );
		}

		/**
		 * Register the Share shortcode with WordPress.
		 *
		 * @return void
		 */
		public function shortcodes_init() {
			add_shortcode( 'ht-ctc-share', array( $this, 'shortcode' ) );
		}

		/**
		 * Render the Share shortcode.
		 *
		 * @param array       $atts      Shortcode attributes.
		 * @param string|null $content   Enclosed content (unused).
		 * @param string      $shortcode Shortcode tag.
		 * @return string Rendered markup or empty string when hidden.
		 */
		public function shortcode( $atts = array(), $content = null, $shortcode = '' ) {

			$options   = HT_CTC_Utils::get_option( 'ht_ctc_share' );
			$ht_ctc_os = array();

			$share_text     = esc_attr( $options['share_text'] );
			$call_to_action = esc_attr( $options['call_to_action'] );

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

			// $content = do_shortcode($content);

			// $ccw_options_cs = get_option('ccw_options_cs');
			// use like  $ccw_options_cs['']

			$a = shortcode_atts(
				array(
					'share_text'       => $share_text,
					'call_to_action'   => $call_to_action,
					'style'            => $style,

					'position'         => '',
					'top'              => '',
					'right'            => '',
					'bottom'           => '',
					'left'             => '',
					'home'             => '',  // home -  to hide on experts ..
					'hide_mobile'      => '',
					'hide_desktop'     => '',
					// 'inline_issue' => '',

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

			// share_text
			$share_text = esc_attr( $a['share_text'] );

			$page_url   = get_permalink();
			$post_title = esc_html( get_the_title() );

			$share_text = str_replace( array( '{{url}}', '{url}', '{{title}}', '{title}', '{{site}}', '{site}' ), array( esc_url( $page_url ), esc_url( $page_url ), $post_title, $post_title, esc_attr( HT_CTC_BLOG_NAME ), esc_attr( HT_CTC_BLOG_NAME ) ), $share_text );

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

			// to hide styles in home page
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

			$web_api = 'api';

			// if web.whatsapp checked (admin part webandapi)
			if ( isset( $options['webandapi'] ) ) {
				// mobile
				if ( 'yes' === $is_mobile ) {
					$web_api = 'api';
				} else {
					$web_api = 'web';
				}
			}

			$link        = "https://$web_api.whatsapp.com/send?text=$share_text";
			$return_type = 'share';

			// call to action
			$call_to_action = esc_attr( $a['call_to_action'] );

			$style = sanitize_file_name( esc_attr( $a['style'] ) );

			$type        = 'share-sc';
			$class_names = "ht-ctc-sc ht-ctc-sc-share sc-style-$style";

			// analytics
			$ht_ctc_os['is_ga_enable']    = 'yes';
			$ht_ctc_os['is_fb_pixel']     = 'yes';
			$ht_ctc_os['ga_ads']          = 'no';
			$ht_ctc_os['data-attributes'] = '';
			$ht_ctc_os['class_names']     = '';

			// Hooks
			$ht_ctc_os = apply_filters( 'ht_ctc_fh_os', $ht_ctc_os );

			$o = '';

			// shortcode template file path
			$sc_path = plugin_dir_path( HT_CTC_PLUGIN_FILE ) . 'new/inc/styles-shortcode/sc-style-' . $style . '.php';

			if ( is_file( $sc_path ) ) {
				$o .= '<div data-ctc-link="' . $link . '" data-return_type="' . $return_type . '" data-share_text="' . $share_text . '" data-is_ga_enable="' . $ht_ctc_os['is_ga_enable'] . '" data-is_fb_pixel="' . $ht_ctc_os['is_fb_pixel'] . '" data-ga_ads="' . $ht_ctc_os['ga_ads'] . '" style="display: inline; cursor: pointer; z-index: 99999999; ' . $css . '" class="' . $class_names . ' ht-ctc-inline">';
				include $sc_path;
				$o .= '</div>';
			} else {
				// if style is not in the list..
				$img_link = plugins_url( './new/inc/assets/img/whatsapp-logo.svg', HT_CTC_PLUGIN_FILE );
				$o       .= '<div data-ctc-link="' . $link . '" data-return_type="' . $return_type . '" data-is_ga_enable="' . $ht_ctc_os['is_ga_enable'] . '" data-is_fb_pixel="' . $ht_ctc_os['is_fb_pixel'] . '" data-ga_ads="' . $ht_ctc_os['ga_ads'] . '" style="display: inline; cursor: pointer; z-index: 99999999; ' . $css . '" class="' . $class_names . ' ht-ctc-inline">';
				$o       .= '<img class="img-icon-sc sc_item pointer style-3-sc" src="' . $img_link . '" alt="' . $call_to_action . '" style="height: 50px; ' . $css . ' " >';
				$o       .= '</div>';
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


	new HT_CTC_Share_Shortcode();

} // END class_exists check
