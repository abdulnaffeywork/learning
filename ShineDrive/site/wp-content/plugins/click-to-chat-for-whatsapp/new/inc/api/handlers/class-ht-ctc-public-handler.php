<?php
/**
 * Public REST API Handler for Click to Chat
 *
 * @package Click_To_Chat
 * @subpackage API\Handlers
 * @since 4.23
 */

if ( ! defined( 'ABSPATH' ) ) {
	exit;
}

if ( ! class_exists( 'HT_CTC_Public_Handler' ) ) {

	/**
	 * Public REST API handler class.
	 *
	 * Placeholder — no endpoints are registered. Kept for future public
	 * endpoints (e.g. omni: data to build a form); register them in
	 * HT_CTC_Rest_API::register_public_routes(). Not for the chat settings:
	 * the front end reads those from the page itself.
	 *
	 * Rules for a public endpoint (anyone can call it): returns only what a
	 * visitor sees, published content only, no nonce for visitors.
	 * Full list: dev/docs/developer-reference/public-rest-endpoints.md
	 */
	class HT_CTC_Public_Handler {
	}

}
