<?php
/**
 * Plugin Name: ShineDrive Store Tweaks
 * Description: Small Pakistan-specific store adjustments. Everything visible to customers is still edited from the dashboard (see notes below).
 *
 * WHAT THIS FILE DOES (you normally never need to touch it):
 * 1. Shows prices as "Rs" instead of the "₨" symbol.
 * 2. Makes postcode optional and renames "State / County" to "Province" for Pakistan.
 * 3. Delivery options by city: if the customer's city contains "Lahore", only rates whose
 *    name contains "Lahore" are shown; for any other city, rates containing "Lahore" are hidden.
 *    -> Edit rate names/prices in WooCommerce > Settings > Shipping. Keep the word "Lahore" in
 *       Lahore-only rate names.
 *    When free delivery is available, the paid delivery options are hidden.
 * 4. Adds a "Delivery & Returns" tab to every product. Its text comes from the page
 *    "Product Delivery & Returns Info" (Pages > edit that page to change it).
 * 5. Emails are logged (Tools > WP Mail Logging) instead of sent, because this PC has no mail server.
 * 6. Online link support: links saved as http://localhost/shinedrive are shown with the address
 *    the visitor used (e.g. the Cloudflare link), and saved back in localhost form.
 */

defined( 'ABSPATH' ) || exit;

// 1. Currency symbol.
add_filter( 'woocommerce_currency_symbol', function ( $symbol, $currency ) {
	return ( 'PKR' === $currency ) ? 'Rs' : $symbol;
}, 10, 2 );

// 2. Pakistan address format.
add_filter( 'woocommerce_get_country_locale', function ( $locale ) {
	$locale['PK']['postcode'] = array( 'required' => false, 'hidden' => false, 'label' => 'Postal code (optional)' );
	$locale['PK']['state']    = array( 'required' => true, 'label' => 'Province' );
	$locale['PK']['city']     = array( 'required' => true, 'label' => 'City' );
	return $locale;
} );

// 3. Delivery options by city.
add_filter( 'woocommerce_package_rates', function ( $rates, $package ) {
	$city = isset( $package['destination']['city'] ) ? strtolower( trim( $package['destination']['city'] ) ) : '';
	if ( '' === $city ) {
		return $rates; // No city yet: show everything so the customer sees the options.
	}
	$is_lahore = ( false !== strpos( $city, 'lahore' ) );
	foreach ( $rates as $id => $rate ) {
		$is_lahore_rate = ( false !== stripos( $rate->get_label(), 'lahore' ) );
		if ( $is_lahore !== $is_lahore_rate ) {
			unset( $rates[ $id ] );
		}
	}
	// If a free option remains, hide the paid ones.
	$free = array_filter( $rates, function ( $r ) { return 'free_shipping' === $r->get_method_id(); } );
	return $free ? $free : $rates;
}, 100, 2 );

// 4. "Delivery & Returns" product tab, content from an editable page.
add_filter( 'woocommerce_product_tabs', function ( $tabs ) {
	$page = get_page_by_path( 'product-delivery-returns-info' );
	if ( $page && 'publish' === $page->post_status ) {
		$tabs['shinedrive_delivery'] = array(
			'title'    => 'Delivery & Returns',
			'priority' => 30,
			'callback' => function () use ( $page ) {
				echo apply_filters( 'the_content', $page->post_content ); // phpcs:ignore
			},
		);
	}
	return $tabs;
} );

// 5. No mail server on this PC: pretend emails were sent (they are still recorded by
//    WP Mail Logging, which runs before this). To send real email later (e.g. after installing
//    an SMTP plugin), add  define( 'SHINEDRIVE_REAL_EMAIL', true );  to wp-config.php.
add_filter( 'pre_wp_mail', function ( $return ) {
	return defined( 'SHINEDRIVE_REAL_EMAIL' ) ? $return : true;
}, 100 );

// 6. Online link support.
function shinedrive_url_pairs() {
	if ( ! defined( 'SHINEDRIVE_DB_URL' ) ) {
		return array();
	}
	$from = untrailingslashit( SHINEDRIVE_DB_URL );
	$to   = untrailingslashit( home_url() );
	if ( $from === $to ) {
		return array();
	}
	return array(
		$from                           => $to,
		str_replace( '/', '\/', $from ) => str_replace( '/', '\/', $to ),
		rawurlencode( $from )           => rawurlencode( $to ),
	);
}

// Show: rewrite saved localhost links in everything the site outputs (pages, REST, AJAX).
add_action( 'plugins_loaded', function () {
	if ( ( defined( 'WP_CLI' ) && WP_CLI ) || ! shinedrive_url_pairs() ) {
		return;
	}
	ob_start( function ( $html ) {
		return strtr( $html, shinedrive_url_pairs() );
	} );
}, 0 );

// Save: store links in localhost form so the site keeps working at any address.
function shinedrive_to_db_form( $value ) {
	$pairs = shinedrive_url_pairs();
	if ( ! $pairs ) {
		return $value;
	}
	if ( is_string( $value ) ) {
		return strtr( $value, array_flip( $pairs ) );
	}
	if ( is_array( $value ) ) {
		foreach ( $value as $k => $v ) {
			$value[ $k ] = shinedrive_to_db_form( $v );
		}
	}
	return $value;
}
add_filter( 'wp_insert_post_data', function ( $data ) {
	foreach ( array( 'post_content', 'post_excerpt', 'guid' ) as $f ) {
		if ( isset( $data[ $f ] ) ) {
			$data[ $f ] = shinedrive_to_db_form( $data[ $f ] );
		}
	}
	return $data;
}, 99 );
add_filter( 'pre_update_option', function ( $value, $option ) {
	if ( in_array( $option, array( 'home', 'siteurl' ), true ) ) {
		return $value;
	}
	return shinedrive_to_db_form( $value );
}, 99, 2 );

// Keep the helper page out of search results.
add_action( 'pre_get_posts', function ( $q ) {
	if ( ! is_admin() && $q->is_main_query() && $q->is_search() ) {
		$page = get_page_by_path( 'product-delivery-returns-info' );
		if ( $page ) {
			$q->set( 'post__not_in', array( $page->ID ) );
		}
	}
} );
