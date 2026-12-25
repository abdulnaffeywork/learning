<?php
/**
 * Admin Settings Panels View (Main Content)
 *
 * @package Click_To_Chat
 * @subpackage Administration
 * @since 4.46
 */

if ( ! defined( 'ABSPATH' ) ) {
	exit;
}

if ( ! class_exists( 'HT_CTC_Admin_Panels' ) ) {

	/**
	 * Admin Settings Panels Class.
	 *
	 * Renders the main content area: one `<section class="settings-panel">` per
	 * tab, with the General panel's fields inlined.
	 */
	class HT_CTC_Admin_Panels {

		/**
		 * Render the main content area (settings panel sections + skeleton placeholders).
		 *
		 * The `general-settings` panel is hydrated inline via window.ht_ctc_fields_general_settings;
		 * other panels fetch their field definitions on first tab activation.
		 *
		 * @return void
		 */
		public static function display() {

			HT_CTC_Utils::load_file( 'new/admin2/views/class-ht-ctc-admin-settings-fields.php' );

			// Initially load general settings fields. Remaining tabs load dynamically via REST API.
			$general_settings_fields = HT_CTC_Admin_Settings_Fields::general_settings();
			$settings_panels         = self::build_settings_panels();
			?>
			<!-- Main Content -->
			<main class="main-content">

				<?php
				settings_errors();
				self::pro_update_banner();

				/**
				 * Fires at the top of the settings page, above all panels (every tab).
				 *
				 * For add-on information, e.g. when PRO needs a newer version of this plugin.
				 * Don't use the "notice" class in the output: wp.css hides it on this page.
				 *
				 * @since 4.49
				 */
				do_action( 'ht_ctc_ah_admin_before_settings_panels' );
				?>

				<script>
					window.ht_ctc_fields_general_settings = <?php echo wp_json_encode( $general_settings_fields ); ?>;
				</script>

				<?php
				// Remaining panels are hydrated dynamically by App.loadTabSettings().
				foreach ( $settings_panels as $panel ) {
					$active_class = ! empty( $panel['active'] ) ? ' active' : '';

					// Comma-separated auxiliary / contextual field groups to preload alongside the tab.
					$extra_groups = ! empty( $panel['groups'] ) ? (string) $panel['groups'] : '';
					?>
					<section id="<?php echo esc_attr( $panel['id'] ); ?>" class="settings-panel<?php echo esc_attr( $active_class ); ?>" data-group="<?php echo esc_attr( $panel['group'] ); ?>" data-groups="<?php echo esc_attr( $extra_groups ); ?>" data-loaded="false">
						<div class="panel-header">
							<div class="panel-title"><?php echo esc_html( $panel['title'] ); ?></div>
							<p><?php echo esc_html( $panel['desc'] ); ?></p>
						</div>
						<div class="fields-container">
							<div class="ctc-loading-skeleton">
								<div class="ctc-skeleton-row"></div>
								<div class="ctc-skeleton-row"></div>
								<div class="ctc-skeleton-row"></div>
							</div>
						</div>
					</section>
					<?php
				}
				?>

				<?php if ( ! defined( 'HT_CTC_PRO_VERSION' ) ) { ?>
				<section id="pro-features" class="settings-panel" data-group="pro_features" data-loaded="false">
					<div class="fields-container ctc-pro-features-wrapper" style="padding:0;">
						<!-- Loading placeholder -->
						<div class="ctc-loading-skeleton" style="padding: 30px;">
							<div class="ctc-skeleton-header"></div>
							<div class="ctc-skeleton-row" style="height: 120px; margin-top: 20px;"></div>
							<div class="ctc-skeleton-row" style="height: 120px;"></div>
							<div class="ctc-skeleton-row" style="height: 120px;"></div>
						</div>
					</div>
				</section>
				<?php } ?>
			</main>
			<?php
		}

		/**
		 * Banner for sites running a PRO older than 2.29.
		 *
		 * PRO older than 2.20 adds nothing to these settings, so its fields are missing here.
		 * PRO 2.20 to 2.28 shows its fields, but its changes are not saved: 2.29 is the
		 * first PRO that gives its keys through this plugin's schema (keys / tree filters)
		 * and declares its lists (list_path).
		 * The front end is not affected: PRO keeps working from the values already saved.
		 *
		 * @return void
		 */
		private static function pro_update_banner() {
			if ( ! defined( 'HT_CTC_PRO_VERSION' ) || version_compare( HT_CTC_PRO_VERSION, '2.29', '>=' ) ) {
				return;
			}

			$can_update_plugins = current_user_can( 'update_plugins' );

			/*
			 * The banner's own styles, printed only when it shows.
			 *
			 * Keep the banner in view below the header while the page scrolls.
			 * .main-content is a scroll container (overflow-y: auto), which stops sticky from
			 * working, so that is lifted here.
			 * Only where there is room: on phones and small laptop windows the banner would cover
			 * too much, so there it scrolls with the page.
			 */
			?>
			<style>
				.ctc-admin-pro-update {
					max-width: 860px;
					padding: 0.875rem;
				}
				.ctc-admin-pro-update,
				.ctc-admin-pro-update:hover {
					transform: none;
				}
				/* As tall as the icon, so the two line up. */
				.ctc-admin-pro-update .info-box-title {
					display: flex;
					align-items: center;
					min-height: 2rem;
					margin: 0 0 0.125rem;
					font-size: 1rem;
					line-height: 1.35;
				}
				.ctc-admin-pro-update p {
					margin: 0;
				}
				.ctc-admin-pro-update .ctc-pro-update-ok {
					display: flex;
					align-items: flex-start;
					gap: 0.375rem;
					margin-top: 0.5rem;
					color: var(--text);
				}
				.ctc-admin-pro-update .ctc-pro-update-ok .dashicons {
					flex-shrink: 0;
					color: var(--success-strong);
				}
				.ctc-admin-pro-update .ctc-pro-update-actions {
					display: flex;
					flex-wrap: wrap;
					align-items: center;
					gap: 0.625rem 1rem;
					margin-top: 1rem;
					font-size: 0.8125rem;
				}
				/* Text only, when the user can't update plugins. */
				.ctc-admin-pro-update p.ctc-pro-update-actions {
					margin-top: 0.5rem;
				}
				.ctc-admin-pro-update .button {
					padding-inline: 1.25rem;
					border-radius: var(--radius-pill);
					font-weight: 600;
				}
				@media (min-width: 783px) {
					.ctc-admin-pro-update {
						padding: 1.125rem 1.25rem;
					}
				}
				/* Room to stick: a wide window (shorter banner), or a tall one. */
				@media (min-width: 1440px) and (min-height: 600px), (min-width: 783px) and (min-height: 800px) {
					.main-content {
						min-width: 0;
						overflow-x: clip;
						overflow-y: visible;
						/* Room for the banner, so a field scrolled to is not hidden behind it. */
						--ctc-scroll-offset: calc(var(--ctc-sticky-top) + 20rem);
					}
					.ctc-admin-pro-update {
						position: sticky;
						top: calc(var(--ctc-sticky-top) + 1rem);
						z-index: 30;
						-webkit-backdrop-filter: blur(var(--prism-blur));
						backdrop-filter: blur(var(--prism-blur));
					}
				}
				/* The banner is wider here, so shorter. */
				@media (min-width: 1440px) and (min-height: 600px) {
					.main-content {
						--ctc-scroll-offset: calc(var(--ctc-sticky-top) + 15rem);
					}
				}
			</style>
			<div class="info-box warning ctc-admin-pro-update" role="status">
				<div class="info-box-inner">
					<div class="info-box-icon" aria-hidden="true">
						<span class="dashicons dashicons-warning"></span>
					</div>
					<div class="info-box-content">
						<div class="info-box-title">Update Click to Chat PRO to manage all PRO admin settings</div>
						<div class="info-box-text">
							<p>
								Some PRO settings may not show or save on this page until Click to Chat PRO is 2.29 or newer. You have <?php echo esc_html( HT_CTC_PRO_VERSION ); ?>.
							</p>
							<p class="ctc-pro-update-ok">
								<span class="dashicons dashicons-yes-alt" aria-hidden="true"></span>
								<span><strong>Your live site keeps working as before.</strong> Visitors see the same chat widget and PRO features, with your saved settings.</span>
							</p>
							<?php if ( $can_update_plugins ) { ?>
								<div class="ctc-pro-update-actions">
									<a class="button button-primary" href="<?php echo esc_url( self_admin_url( 'plugins.php' ) ); ?>">Update Click to Chat PRO</a>
									<span>
										Can't update?
										<a class="external-link" href="<?php echo esc_url( HT_CTC_Utils::doc_url( 'https://holithemes.com/shop/download-click-to-chat-pro-compatible-version/' ) ); ?>" target="_blank" rel="noopener">
											Download PRO 2.29
											<span class="dashicons dashicons-external" aria-hidden="true"></span>
										</a>
									</span>
								</div>
							<?php } else { ?>
								<p class="ctc-pro-update-actions">Ask whoever manages plugin updates on this site to update Click to Chat PRO.</p>
							<?php } ?>
						</div>
					</div>
				</div>
			</div>
			<?php
		}

		/**
		 * Build the settings-panel definitions rendered in the main content area.
		 *
		 * Each panel is rendered as a `<section class="settings-panel">` container.
		 * Field definitions are dynamically rendered by App.js either from the inline
		 * general settings payload or fetched on demand/preloaded via REST API.
		 *
		 * Array keys:
		 *   'id'     - Section element ID (e.g. 'general-settings').
		 *   'group'  - Primary settings group (renders as data-group).
		 *   'groups' - (Optional) Comma-separated auxiliary/contextual groups to preload (data-groups).
		 *   'title'  - Heading text.
		 *   'desc'   - Description text.
		 *   'active' - (Optional) Set true if panel is active on initial load.
		 *
		 * @return array
		 */
		private static function build_settings_panels() {
			$settings_panels = array(
				array(
					'id'     => 'general-settings',
					'group'  => 'general_settings',
					'groups' => 'contextual_styles',
					'title'  => 'General ' . __( 'Settings', 'click-to-chat-for-whatsapp' ),
					'desc'   => 'Your ' . __( 'WhatsApp Number', 'click-to-chat-for-whatsapp' ) . ' and ' . __( 'Pre-filled Message', 'click-to-chat-for-whatsapp' ),
					'active' => true,
				),
				array(
					'id'     => 'greetings-settings',
					'group'  => 'greetings_settings',
					'groups' => 'contextual_greetings,contextual_styles',
					'title'  => 'Greetings ' . __( 'Settings', 'click-to-chat-for-whatsapp' ),
					'desc'   => 'Add a popup dialog that engages visitors before they start chatting',
				),
				array(
					'id'    => 'display-settings',
					'group' => 'display_settings',
					'title' => __( 'Display Settings', 'click-to-chat-for-whatsapp' ),
					'desc'  => 'Control where and when the chat widget appears',
				),
				array(
					'id'    => 'analytics-settings',
					'group' => 'analytics_settings',
					'title' => sprintf( '%1$s %2$s', __( 'Analytics', 'click-to-chat-for-whatsapp' ), __( 'Settings', 'click-to-chat-for-whatsapp' ) ),
					'desc'  => 'Track chat interactions in Google Analytics and Meta Pixel',
				),
			);

			if ( class_exists( 'WooCommerce' ) ) {
				$settings_panels[] = array(
					'id'     => 'woo-add-whatsapp-settings',
					'group'  => 'woo_add_whatsapp_settings',
					'groups' => 'contextual_styles',
					'title'  => __( 'Add WhatsApp', 'click-to-chat-for-whatsapp' ),
					'desc'   => 'Add WhatsApp in WooCommerce Pages (single product, Shop)',
				);
				$settings_panels[] = array(
					'id'     => 'woo-overwrite-settings',
					'group'  => 'woo_overwrite_settings',
					'groups' => 'contextual_styles',
					'title'  => 'WooCommerce Overwrite Settings',
					'desc'   => 'Overwrite Settings for WooCommerce Pages',
				);
			}

			$settings_panels[] = array(
				'id'    => 'advanced-settings',
				'group' => 'advanced_settings',
				'title' => sprintf( '%1$s %2$s', __( 'Advanced', 'click-to-chat-for-whatsapp' ), __( 'Settings', 'click-to-chat-for-whatsapp' ) ),
				'desc'  => vsprintf( '%1$s, %2$s, and %3$s options', array( __( 'Animations', 'click-to-chat-for-whatsapp' ), __( 'Entry Effects', 'click-to-chat-for-whatsapp' ), __( 'Notification Badge', 'click-to-chat-for-whatsapp' ) ) ),
			);
			$settings_panels[] = array(
				'id'    => 'support-settings',
				'group' => 'support_settings',
				'title' => sprintf( '%1$s & %2$s', str_replace( 'Contact ', '', __( 'Contact Support', 'click-to-chat-for-whatsapp' ) ), __( 'FAQ', 'click-to-chat-for-whatsapp' ) ),
				'desc'  => 'Find answers to common questions, and troubleshoot issues',
			);

			$settings_panels[] = array(
				'id'    => 'group-settings',
				'group' => 'group_settings',
				'title' => __( 'Group Settings', 'click-to-chat-for-whatsapp' ),
				'desc'  => 'Configure the WhatsApp group widget for your site',
			);

			$settings_panels[] = array(
				'id'    => 'share-settings',
				'group' => 'share_settings',
				'title' => sprintf( '%1$s %2$s', __( 'Share', 'click-to-chat-for-whatsapp' ), __( 'Settings', 'click-to-chat-for-whatsapp' ) ),
				'desc'  => 'Let visitors share your page directly via WhatsApp',
			);

			return apply_filters( 'ht_ctc_fh_admin_settings_panels', $settings_panels );
		}
	}
}
