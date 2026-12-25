<?php
/**
 * Style 99 own image.
 *
 * @package Click_To_Chat
 */

// phpcs:disable WordPress.NamingConventions.PrefixAllGlobals.NonPrefixedVariableFound -- Included inside a method: these variables are local to it, not globals.

if ( ! defined( 'ABSPATH' ) ) {
	exit;
}

$s_99_options = HT_CTC_Utils::get_option( 'ht_ctc_s99' );

$s_99_desktop_img_height = ( isset( $s_99_options['s99_desktop_img_height'] ) ) ? esc_attr( $s_99_options['s99_desktop_img_height'] ) : '50px';
$s_99_desktop_img_width  = ( isset( $s_99_options['s99_desktop_img_width'] ) ) ? esc_attr( $s_99_options['s99_desktop_img_width'] ) : '';
$s_99_mobile_img_height  = ( isset( $s_99_options['s99_mobile_img_height'] ) ) ? esc_attr( $s_99_options['s99_mobile_img_height'] ) : '50px';
$s_99_mobile_img_width   = ( isset( $s_99_options['s99_mobile_img_width'] ) ) ? esc_attr( $s_99_options['s99_mobile_img_width'] ) : '';

// img url
// image - width, height based on device
$s_99_img_css = '';


if ( 'yes' === $is_mobile ) {

	// esc_url() validates scheme (allowing only http/https/ftp/etc.) and rejects
	// javascript:/data: URIs, unlike esc_html() which only HTML-encodes chars.
	$s_99_own_image = ( isset( $s_99_options['s99_mobile_img_url'] ) ) ? esc_url( $s_99_options['s99_mobile_img_url'] ) : '';

	if ( '' !== $s_99_mobile_img_height ) {
		$s_99_img_css .= "height: $s_99_mobile_img_height; ";
	} else {
		$s_99_img_css .= 'height: 40px; ';
	}

	if ( '' !== $s_99_mobile_img_width ) {
		$s_99_img_css .= "width: $s_99_mobile_img_width; ";
	}
} else {
	// esc_url() validates scheme to block javascript:/data: URIs.
	$s_99_own_image = ( isset( $s_99_options['s99_dekstop_img_url'] ) ) ? esc_url( $s_99_options['s99_dekstop_img_url'] ) : '';

	if ( '' !== $s_99_desktop_img_height ) {
		$s_99_img_css .= "height: $s_99_desktop_img_height; ";
	} else {
		$s_99_img_css .= 'height: 50px; ';
	}

	if ( '' !== $s_99_desktop_img_width ) {
		$s_99_img_css .= "width: $s_99_desktop_img_width; ";
	}
}

// fallback image
if ( '' === $s_99_own_image ) {
	$s_99_own_image = plugins_url( './new/inc/assets/img/whatsapp-logo.svg', HT_CTC_PLUGIN_FILE );
}


$o .= '
    <img class="own-img ctc-analytics ctc_cta" title="' . $call_to_action . '" id="style-99" src="' . $s_99_own_image . '" style="' . $s_99_img_css . '" alt="' . $call_to_action . '">
';
