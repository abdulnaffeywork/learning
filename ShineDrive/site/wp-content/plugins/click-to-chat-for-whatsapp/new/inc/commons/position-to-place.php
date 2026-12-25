<?php
/**
 * Deprecated: the position code now lives inside each feature
 * (HT_CTC_Chat::chat(), HT_CTC_Group::group(), HT_CTC_Share::share()).
 *
 * Nothing in this version includes this file. It is kept so code that still does
 * keeps working: an add-on or custom snippet, or a class-ht-ctc-chat.php cached
 * from 4.48 or older (opcache without timestamp checks, or a half-copied update).
 * The logic below is the 4.48 file unchanged.
 *
 * todo(4.51): remove in a later release.
 *
 * @deprecated 4.49
 * @package Click_To_Chat
 */

// phpcs:disable WordPress.NamingConventions.PrefixAllGlobals.NonPrefixedVariableFound -- Included inside a method: these variables are local to it, not globals.

if ( ! defined( 'ABSPATH' ) ) {
	exit; // Exit if accessed directly.
}

_deprecated_file( 'new/inc/commons/position-to-place.php', '4.49' );

// If $options not already set (from parent), load default fallback — in this case, chat options
if ( ! isset( $options ) ) {
	$options = get_option( 'ht_ctc_chat_options', array() );
}

// position hooks
$position_type        = apply_filters( 'ht_ctc_fh_position_type', 'fixed', $options );
$position_type_mobile = apply_filters( 'ht_ctc_fh_position_type_mobile', 'fixed', $options );

// desktop position
$side_1       = isset( $options['side_1'] ) ? esc_attr( $options['side_1'] ) : 'bottom';
$side_1_value = isset( $options['side_1_value'] ) ? esc_attr( $options['side_1_value'] ) : '15px';
$side_2       = isset( $options['side_2'] ) ? esc_attr( $options['side_2'] ) : 'right';
$side_2       = apply_filters( 'ht_ctc_fh_side_2', $side_2 );
$side_2_value = isset( $options['side_2_value'] ) ? esc_attr( $options['side_2_value'] ) : '15px';

$position = "position: $position_type; $side_1: $side_1_value; $side_2: $side_2_value;";

$side_d = $side_2;
$side_m = $side_d;

if ( isset( $options['same_settings'] ) ) {
	$position_mobile = $position;
} else {
	// Mobile position
	$mobile_side_1       = isset( $options['mobile_side_1'] ) ? esc_attr( $options['mobile_side_1'] ) : $side_1;
	$mobile_side_1_value = isset( $options['mobile_side_1_value'] ) ? esc_attr( $options['mobile_side_1_value'] ) : $side_1_value;
	$mobile_side_2       = isset( $options['mobile_side_2'] ) ? esc_attr( $options['mobile_side_2'] ) : $side_2;
	$mobile_side_2       = apply_filters( 'ht_ctc_fh_mobile_side_2', $mobile_side_2 );
	$mobile_side_2_value = isset( $options['mobile_side_2_value'] ) ? esc_attr( $options['mobile_side_2_value'] ) : $side_2_value;

	$position_mobile = "position: $position_type_mobile; $mobile_side_1: $mobile_side_1_value; $mobile_side_2: $mobile_side_2_value;";
	$side_m          = $mobile_side_2;
}

// wp_is_mobile way of position (amp may need this)
// js will overwrite this based on screen size
$default_position = $position;
if ( isset( $is_mobile ) && 'yes' === $is_mobile ) {
	$default_position = $position_mobile;
}
