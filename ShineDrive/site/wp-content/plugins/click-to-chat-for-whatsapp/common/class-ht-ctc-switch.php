<?php
/**
 * Deprecated location. This file moved to new/class-ht-ctc-switch.php in 4.49.
 *
 * Kept so a click-to-chat.php cached from 4.48 or older (opcache without timestamp
 * checks, or an update copied over FTP or a deploy tool) still boots: that file
 * require_once's this path, so without it the site would fatal. Nothing in this
 * version includes it. If the new file is not there yet (a half-copied update),
 * this loads nothing and the site renders without the widget.
 *
 * todo(4.51): remove this file and the common/ folder, and drop `common` from
 * dev/scripts/bundle.sh, bundle-verify.sh and phpcs.xml. Keep it in package.json
 * versionDiff.production and SHIP_ROOTS (CLAUDE.md, "What Ships").
 *
 * @deprecated 4.49
 * @package ClickToChat
 */

if ( ! defined( 'ABSPATH' ) ) {
	exit;
}

if ( is_readable( HT_CTC_PLUGIN_DIR . 'new/class-ht-ctc-switch.php' ) ) {
	require_once HT_CTC_PLUGIN_DIR . 'new/class-ht-ctc-switch.php';
}
