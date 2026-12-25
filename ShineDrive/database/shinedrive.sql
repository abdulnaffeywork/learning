-- MariaDB dump 10.19  Distrib 10.4.32-MariaDB, for Win64 (AMD64)
--
-- Host: 127.0.0.1    Database: shinedrive
-- ------------------------------------------------------
-- Server version	10.4.32-MariaDB

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `wp_actionscheduler_actions`
--

DROP TABLE IF EXISTS `wp_actionscheduler_actions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `wp_actionscheduler_actions` (
  `action_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `hook` varchar(191) NOT NULL,
  `status` varchar(20) NOT NULL,
  `scheduled_date_gmt` datetime DEFAULT '0000-00-00 00:00:00',
  `scheduled_date_local` datetime DEFAULT '0000-00-00 00:00:00',
  `priority` tinyint(3) unsigned NOT NULL DEFAULT 10,
  `args` varchar(191) DEFAULT NULL,
  `schedule` longtext DEFAULT NULL,
  `group_id` bigint(20) unsigned NOT NULL DEFAULT 0,
  `attempts` int(11) NOT NULL DEFAULT 0,
  `last_attempt_gmt` datetime DEFAULT '0000-00-00 00:00:00',
  `last_attempt_local` datetime DEFAULT '0000-00-00 00:00:00',
  `claim_id` bigint(20) unsigned NOT NULL DEFAULT 0,
  `extended_args` varchar(8000) DEFAULT NULL,
  `unique_key` varchar(191) DEFAULT NULL,
  PRIMARY KEY (`action_id`),
  UNIQUE KEY `unique_key` (`unique_key`),
  KEY `hook_status_scheduled_date_gmt` (`hook`(163),`status`,`scheduled_date_gmt`),
  KEY `status_scheduled_date_gmt` (`status`,`scheduled_date_gmt`),
  KEY `scheduled_date_gmt` (`scheduled_date_gmt`),
  KEY `args` (`args`),
  KEY `group_id` (`group_id`),
  KEY `last_attempt_gmt` (`last_attempt_gmt`),
  KEY `claim_id_status_priority_scheduled_date_gmt` (`claim_id`,`status`,`priority`,`scheduled_date_gmt`),
  KEY `status_last_attempt_gmt` (`status`,`last_attempt_gmt`),
  KEY `status_claim_id` (`status`,`claim_id`)
) ENGINE=InnoDB AUTO_INCREMENT=34 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `wp_actionscheduler_claims`
--

DROP TABLE IF EXISTS `wp_actionscheduler_claims`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `wp_actionscheduler_claims` (
  `claim_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `date_created_gmt` datetime DEFAULT '0000-00-00 00:00:00',
  PRIMARY KEY (`claim_id`),
  KEY `date_created_gmt` (`date_created_gmt`)
) ENGINE=InnoDB AUTO_INCREMENT=44 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `wp_actionscheduler_groups`
--

DROP TABLE IF EXISTS `wp_actionscheduler_groups`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `wp_actionscheduler_groups` (
  `group_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `slug` varchar(255) NOT NULL,
  PRIMARY KEY (`group_id`),
  KEY `slug` (`slug`(191))
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `wp_actionscheduler_logs`
--

DROP TABLE IF EXISTS `wp_actionscheduler_logs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `wp_actionscheduler_logs` (
  `log_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `action_id` bigint(20) unsigned NOT NULL,
  `message` text NOT NULL,
  `log_date_gmt` datetime DEFAULT '0000-00-00 00:00:00',
  `log_date_local` datetime DEFAULT '0000-00-00 00:00:00',
  PRIMARY KEY (`log_id`),
  KEY `action_id` (`action_id`),
  KEY `log_date_gmt` (`log_date_gmt`)
) ENGINE=InnoDB AUTO_INCREMENT=79 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `wp_commentmeta`
--

DROP TABLE IF EXISTS `wp_commentmeta`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `wp_commentmeta` (
  `meta_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `comment_id` bigint(20) unsigned NOT NULL DEFAULT 0,
  `meta_key` varchar(255) DEFAULT NULL,
  `meta_value` longtext DEFAULT NULL,
  PRIMARY KEY (`meta_id`),
  KEY `comment_id` (`comment_id`),
  KEY `meta_key` (`meta_key`(191))
) ENGINE=InnoDB AUTO_INCREMENT=19 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `wp_comments`
--

DROP TABLE IF EXISTS `wp_comments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `wp_comments` (
  `comment_ID` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `comment_post_ID` bigint(20) unsigned NOT NULL DEFAULT 0,
  `comment_author` tinytext NOT NULL,
  `comment_author_email` varchar(100) NOT NULL DEFAULT '',
  `comment_author_url` varchar(200) NOT NULL DEFAULT '',
  `comment_author_IP` varchar(100) NOT NULL DEFAULT '',
  `comment_date` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `comment_date_gmt` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `comment_content` text NOT NULL,
  `comment_karma` int(11) NOT NULL DEFAULT 0,
  `comment_approved` varchar(20) NOT NULL DEFAULT '1',
  `comment_agent` varchar(255) NOT NULL DEFAULT '',
  `comment_type` varchar(20) NOT NULL DEFAULT 'comment',
  `comment_parent` bigint(20) unsigned NOT NULL DEFAULT 0,
  `user_id` bigint(20) unsigned NOT NULL DEFAULT 0,
  PRIMARY KEY (`comment_ID`),
  KEY `comment_post_ID` (`comment_post_ID`),
  KEY `comment_approved_date_gmt` (`comment_approved`,`comment_date_gmt`),
  KEY `comment_date_gmt` (`comment_date_gmt`),
  KEY `comment_parent` (`comment_parent`),
  KEY `comment_author_email` (`comment_author_email`(10)),
  KEY `woo_idx_comment_type` (`comment_type`),
  KEY `woo_idx_comment_date_type` (`comment_date_gmt`,`comment_type`,`comment_approved`,`comment_post_ID`),
  KEY `woo_idx_comment_approved_type` (`comment_approved`,`comment_type`,`comment_post_ID`)
) ENGINE=InnoDB AUTO_INCREMENT=20 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `wp_kb_design_tokens`
--

DROP TABLE IF EXISTS `wp_kb_design_tokens`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `wp_kb_design_tokens` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT 'Primary key',
  `slug` varchar(191) NOT NULL COMMENT 'Token library identifier, e.g. "default". Unique per library to allow future multi-brand support',
  `title` varchar(191) NOT NULL DEFAULT '' COMMENT 'Human-readable label for the token library',
  `document` longtext NOT NULL COMMENT 'The overrides-only DTCG JSON document. Empty means render entirely from baseline',
  `version` varchar(64) NOT NULL DEFAULT '' COMMENT 'Per-write cache-busting hash, regenerated on every write',
  `updated_at` datetime NOT NULL COMMENT 'UTC timestamp of the last write',
  PRIMARY KEY (`id`),
  UNIQUE KEY `slug` (`slug`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `wp_kb_design_tokens_history`
--

DROP TABLE IF EXISTS `wp_kb_design_tokens_history`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `wp_kb_design_tokens_history` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT 'Primary key',
  `slug` varchar(191) NOT NULL COMMENT 'Token library this snapshot belongs to, matching kb_design_tokens.slug',
  `document` longtext NOT NULL COMMENT 'The previous overrides-only DTCG JSON document, captured before it was overwritten',
  `version` varchar(64) NOT NULL DEFAULT '' COMMENT 'The cache-busting version hash the snapshot had when it was current',
  `created_at` datetime NOT NULL COMMENT 'UTC timestamp the snapshot was archived (i.e. when the superseding save happened)',
  PRIMARY KEY (`id`),
  KEY `slug` (`slug`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `wp_kb_optimizer`
--

DROP TABLE IF EXISTS `wp_kb_optimizer`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `wp_kb_optimizer` (
  `path_hash` char(64) NOT NULL COMMENT 'SHA-256 hash of the relative path of the URL used as a unique key for fast lookups',
  `path` text NOT NULL COMMENT 'The relative path of the URL, stored for reference and debugging',
  `analysis` longtext NOT NULL COMMENT 'Serialized or JSON-encoded analysis data associated with the path',
  PRIMARY KEY (`path_hash`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `wp_kb_optimizer_viewport_hashes`
--

DROP TABLE IF EXISTS `wp_kb_optimizer_viewport_hashes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `wp_kb_optimizer_viewport_hashes` (
  `path_hash` char(64) NOT NULL COMMENT 'SHA-256 hash of the path (via $wp->request), identifies the URL',
  `viewport` enum('desktop','mobile') NOT NULL COMMENT 'The viewport/device identifier',
  `html_hash` varchar(191) NOT NULL COMMENT 'A composite of hashes separated by | in a key:MD5 value of the HTML markup for this viewport',
  PRIMARY KEY (`path_hash`,`viewport`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `wp_links`
--

DROP TABLE IF EXISTS `wp_links`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `wp_links` (
  `link_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `link_url` varchar(255) NOT NULL DEFAULT '',
  `link_name` varchar(255) NOT NULL DEFAULT '',
  `link_image` varchar(255) NOT NULL DEFAULT '',
  `link_target` varchar(25) NOT NULL DEFAULT '',
  `link_description` varchar(255) NOT NULL DEFAULT '',
  `link_visible` varchar(20) NOT NULL DEFAULT 'Y',
  `link_owner` bigint(20) unsigned NOT NULL DEFAULT 1,
  `link_rating` int(11) NOT NULL DEFAULT 0,
  `link_updated` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `link_rel` varchar(255) NOT NULL DEFAULT '',
  `link_notes` mediumtext NOT NULL,
  `link_rss` varchar(255) NOT NULL DEFAULT '',
  PRIMARY KEY (`link_id`),
  KEY `link_visible` (`link_visible`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `wp_options`
--

DROP TABLE IF EXISTS `wp_options`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `wp_options` (
  `option_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `option_name` varchar(191) NOT NULL DEFAULT '',
  `option_value` longtext NOT NULL,
  `autoload` varchar(20) NOT NULL DEFAULT 'yes',
  PRIMARY KEY (`option_id`),
  UNIQUE KEY `option_name` (`option_name`),
  KEY `autoload` (`autoload`)
) ENGINE=InnoDB AUTO_INCREMENT=784 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `wp_postmeta`
--

DROP TABLE IF EXISTS `wp_postmeta`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `wp_postmeta` (
  `meta_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `post_id` bigint(20) unsigned NOT NULL DEFAULT 0,
  `meta_key` varchar(255) DEFAULT NULL,
  `meta_value` longtext DEFAULT NULL,
  PRIMARY KEY (`meta_id`),
  KEY `post_id` (`post_id`),
  KEY `meta_key` (`meta_key`(191))
) ENGINE=InnoDB AUTO_INCREMENT=780 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `wp_posts`
--

DROP TABLE IF EXISTS `wp_posts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `wp_posts` (
  `ID` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `post_author` bigint(20) unsigned NOT NULL DEFAULT 0,
  `post_date` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `post_date_gmt` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `post_content` longtext NOT NULL,
  `post_title` text NOT NULL,
  `post_excerpt` text NOT NULL,
  `post_status` varchar(20) NOT NULL DEFAULT 'publish',
  `comment_status` varchar(20) NOT NULL DEFAULT 'open',
  `ping_status` varchar(20) NOT NULL DEFAULT 'open',
  `post_password` varchar(255) NOT NULL DEFAULT '',
  `post_name` varchar(200) NOT NULL DEFAULT '',
  `to_ping` text NOT NULL,
  `pinged` text NOT NULL,
  `post_modified` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `post_modified_gmt` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `post_content_filtered` longtext NOT NULL,
  `post_parent` bigint(20) unsigned NOT NULL DEFAULT 0,
  `guid` varchar(255) NOT NULL DEFAULT '',
  `menu_order` int(11) NOT NULL DEFAULT 0,
  `post_type` varchar(20) NOT NULL DEFAULT 'post',
  `post_mime_type` varchar(100) NOT NULL DEFAULT '',
  `comment_count` bigint(20) NOT NULL DEFAULT 0,
  PRIMARY KEY (`ID`),
  KEY `post_name` (`post_name`(191)),
  KEY `type_status_date` (`post_type`,`post_status`,`post_date`,`ID`),
  KEY `post_parent` (`post_parent`),
  KEY `post_author` (`post_author`),
  KEY `type_status_author` (`post_type`,`post_status`,`post_author`)
) ENGINE=InnoDB AUTO_INCREMENT=109 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `wp_rank_math_internal_links`
--

DROP TABLE IF EXISTS `wp_rank_math_internal_links`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `wp_rank_math_internal_links` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `url` varchar(255) NOT NULL,
  `post_id` bigint(20) unsigned NOT NULL,
  `target_post_id` bigint(20) unsigned NOT NULL,
  `type` varchar(8) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `link_direction` (`post_id`,`type`),
  KEY `target_post_id` (`target_post_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `wp_rank_math_internal_meta`
--

DROP TABLE IF EXISTS `wp_rank_math_internal_meta`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `wp_rank_math_internal_meta` (
  `object_id` bigint(20) unsigned NOT NULL,
  `internal_link_count` int(10) unsigned DEFAULT 0,
  `external_link_count` int(10) unsigned DEFAULT 0,
  `incoming_link_count` int(10) unsigned DEFAULT 0,
  PRIMARY KEY (`object_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `wp_term_relationships`
--

DROP TABLE IF EXISTS `wp_term_relationships`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `wp_term_relationships` (
  `object_id` bigint(20) unsigned NOT NULL DEFAULT 0,
  `term_taxonomy_id` bigint(20) unsigned NOT NULL DEFAULT 0,
  `term_order` int(11) NOT NULL DEFAULT 0,
  PRIMARY KEY (`object_id`,`term_taxonomy_id`),
  KEY `term_taxonomy_id` (`term_taxonomy_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `wp_term_taxonomy`
--

DROP TABLE IF EXISTS `wp_term_taxonomy`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `wp_term_taxonomy` (
  `term_taxonomy_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `term_id` bigint(20) unsigned NOT NULL DEFAULT 0,
  `taxonomy` varchar(32) NOT NULL DEFAULT '',
  `description` longtext NOT NULL,
  `parent` bigint(20) unsigned NOT NULL DEFAULT 0,
  `count` bigint(20) NOT NULL DEFAULT 0,
  PRIMARY KEY (`term_taxonomy_id`),
  UNIQUE KEY `term_id_taxonomy` (`term_id`,`taxonomy`),
  KEY `taxonomy` (`taxonomy`)
) ENGINE=InnoDB AUTO_INCREMENT=31 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `wp_termmeta`
--

DROP TABLE IF EXISTS `wp_termmeta`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `wp_termmeta` (
  `meta_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `term_id` bigint(20) unsigned NOT NULL DEFAULT 0,
  `meta_key` varchar(255) DEFAULT NULL,
  `meta_value` longtext DEFAULT NULL,
  PRIMARY KEY (`meta_id`),
  KEY `term_id` (`term_id`),
  KEY `meta_key` (`meta_key`(191))
) ENGINE=InnoDB AUTO_INCREMENT=24 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `wp_terms`
--

DROP TABLE IF EXISTS `wp_terms`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `wp_terms` (
  `term_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(200) NOT NULL DEFAULT '',
  `slug` varchar(200) NOT NULL DEFAULT '',
  `term_group` bigint(10) NOT NULL DEFAULT 0,
  PRIMARY KEY (`term_id`),
  KEY `slug` (`slug`(191)),
  KEY `name` (`name`(191))
) ENGINE=InnoDB AUTO_INCREMENT=31 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `wp_usermeta`
--

DROP TABLE IF EXISTS `wp_usermeta`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `wp_usermeta` (
  `umeta_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint(20) unsigned NOT NULL DEFAULT 0,
  `meta_key` varchar(255) DEFAULT NULL,
  `meta_value` longtext DEFAULT NULL,
  PRIMARY KEY (`umeta_id`),
  KEY `user_id` (`user_id`),
  KEY `meta_key` (`meta_key`(191))
) ENGINE=InnoDB AUTO_INCREMENT=51 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `wp_users`
--

DROP TABLE IF EXISTS `wp_users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `wp_users` (
  `ID` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `user_login` varchar(60) NOT NULL DEFAULT '',
  `user_pass` varchar(255) NOT NULL DEFAULT '',
  `user_nicename` varchar(50) NOT NULL DEFAULT '',
  `user_email` varchar(100) NOT NULL DEFAULT '',
  `user_url` varchar(100) NOT NULL DEFAULT '',
  `user_registered` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `user_activation_key` varchar(255) NOT NULL DEFAULT '',
  `user_status` int(11) NOT NULL DEFAULT 0,
  `display_name` varchar(250) NOT NULL DEFAULT '',
  PRIMARY KEY (`ID`),
  KEY `user_login_key` (`user_login`),
  KEY `user_nicename` (`user_nicename`),
  KEY `user_email` (`user_email`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `wp_wc_admin_note_actions`
--

DROP TABLE IF EXISTS `wp_wc_admin_note_actions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `wp_wc_admin_note_actions` (
  `action_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `note_id` bigint(20) unsigned NOT NULL,
  `name` varchar(255) NOT NULL,
  `label` varchar(255) NOT NULL,
  `query` longtext NOT NULL,
  `status` varchar(255) NOT NULL,
  `actioned_text` varchar(255) NOT NULL,
  `nonce_action` varchar(255) DEFAULT NULL,
  `nonce_name` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`action_id`),
  KEY `note_id` (`note_id`)
) ENGINE=InnoDB AUTO_INCREMENT=169 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `wp_wc_admin_notes`
--

DROP TABLE IF EXISTS `wp_wc_admin_notes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `wp_wc_admin_notes` (
  `note_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `type` varchar(20) NOT NULL,
  `locale` varchar(20) NOT NULL,
  `title` longtext NOT NULL,
  `content` longtext NOT NULL,
  `content_data` longtext DEFAULT NULL,
  `status` varchar(200) NOT NULL,
  `source` varchar(200) NOT NULL,
  `date_created` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `date_reminder` datetime DEFAULT NULL,
  `is_snoozable` tinyint(1) NOT NULL DEFAULT 0,
  `layout` varchar(20) NOT NULL DEFAULT '',
  `image` varchar(200) DEFAULT NULL,
  `is_deleted` tinyint(1) NOT NULL DEFAULT 0,
  `is_read` tinyint(1) NOT NULL DEFAULT 0,
  `icon` varchar(200) NOT NULL DEFAULT 'info',
  PRIMARY KEY (`note_id`)
) ENGINE=InnoDB AUTO_INCREMENT=61 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `wp_wc_category_lookup`
--

DROP TABLE IF EXISTS `wp_wc_category_lookup`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `wp_wc_category_lookup` (
  `category_tree_id` bigint(20) unsigned NOT NULL,
  `category_id` bigint(20) unsigned NOT NULL,
  PRIMARY KEY (`category_tree_id`,`category_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `wp_wc_customer_lookup`
--

DROP TABLE IF EXISTS `wp_wc_customer_lookup`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `wp_wc_customer_lookup` (
  `customer_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint(20) unsigned DEFAULT NULL,
  `username` varchar(60) NOT NULL DEFAULT '',
  `first_name` varchar(255) NOT NULL,
  `last_name` varchar(255) NOT NULL,
  `email` varchar(100) DEFAULT NULL,
  `date_last_active` timestamp NULL DEFAULT NULL,
  `date_registered` timestamp NULL DEFAULT NULL,
  `country` char(2) NOT NULL DEFAULT '',
  `postcode` varchar(20) NOT NULL DEFAULT '',
  `city` varchar(100) NOT NULL DEFAULT '',
  `state` varchar(100) NOT NULL DEFAULT '',
  `billing_phone` varchar(100) NOT NULL DEFAULT '',
  `shipping_phone` varchar(100) NOT NULL DEFAULT '',
  PRIMARY KEY (`customer_id`),
  UNIQUE KEY `user_id` (`user_id`),
  KEY `email` (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `wp_wc_download_log`
--

DROP TABLE IF EXISTS `wp_wc_download_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `wp_wc_download_log` (
  `download_log_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `timestamp` datetime NOT NULL,
  `permission_id` bigint(20) unsigned NOT NULL,
  `user_id` bigint(20) unsigned DEFAULT NULL,
  `user_ip_address` varchar(100) DEFAULT '',
  PRIMARY KEY (`download_log_id`),
  KEY `permission_id` (`permission_id`),
  KEY `timestamp` (`timestamp`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `wp_wc_order_addresses`
--

DROP TABLE IF EXISTS `wp_wc_order_addresses`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `wp_wc_order_addresses` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `order_id` bigint(20) unsigned NOT NULL,
  `address_type` varchar(20) DEFAULT NULL,
  `first_name` text DEFAULT NULL,
  `last_name` text DEFAULT NULL,
  `company` text DEFAULT NULL,
  `address_1` text DEFAULT NULL,
  `address_2` text DEFAULT NULL,
  `city` text DEFAULT NULL,
  `state` text DEFAULT NULL,
  `postcode` text DEFAULT NULL,
  `country` text DEFAULT NULL,
  `email` varchar(320) DEFAULT NULL,
  `phone` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `address_type_order_id` (`address_type`,`order_id`),
  KEY `order_id` (`order_id`),
  KEY `email` (`email`(191)),
  KEY `phone` (`phone`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `wp_wc_order_coupon_lookup`
--

DROP TABLE IF EXISTS `wp_wc_order_coupon_lookup`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `wp_wc_order_coupon_lookup` (
  `order_id` bigint(20) unsigned NOT NULL,
  `coupon_id` bigint(20) NOT NULL,
  `date_created` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `discount_amount` double NOT NULL DEFAULT 0,
  PRIMARY KEY (`order_id`,`coupon_id`),
  KEY `coupon_id` (`coupon_id`),
  KEY `date_created` (`date_created`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `wp_wc_order_operational_data`
--

DROP TABLE IF EXISTS `wp_wc_order_operational_data`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `wp_wc_order_operational_data` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `order_id` bigint(20) unsigned DEFAULT NULL,
  `created_via` varchar(100) DEFAULT NULL,
  `woocommerce_version` varchar(20) DEFAULT NULL,
  `prices_include_tax` tinyint(1) DEFAULT NULL,
  `coupon_usages_are_counted` tinyint(1) DEFAULT NULL,
  `download_permission_granted` tinyint(1) DEFAULT NULL,
  `cart_hash` varchar(100) DEFAULT NULL,
  `new_order_email_sent` tinyint(1) DEFAULT NULL,
  `order_key` varchar(100) DEFAULT NULL,
  `order_stock_reduced` tinyint(1) DEFAULT NULL,
  `date_paid_gmt` datetime DEFAULT NULL,
  `date_completed_gmt` datetime DEFAULT NULL,
  `shipping_tax_amount` decimal(26,8) DEFAULT NULL,
  `shipping_total_amount` decimal(26,8) DEFAULT NULL,
  `discount_tax_amount` decimal(26,8) DEFAULT NULL,
  `discount_total_amount` decimal(26,8) DEFAULT NULL,
  `recorded_sales` tinyint(1) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `order_id` (`order_id`),
  KEY `order_key` (`order_key`)
) ENGINE=InnoDB AUTO_INCREMENT=23 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `wp_wc_order_product_lookup`
--

DROP TABLE IF EXISTS `wp_wc_order_product_lookup`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `wp_wc_order_product_lookup` (
  `order_item_id` bigint(20) unsigned NOT NULL,
  `order_id` bigint(20) unsigned NOT NULL,
  `product_id` bigint(20) unsigned NOT NULL,
  `variation_id` bigint(20) unsigned NOT NULL,
  `customer_id` bigint(20) unsigned DEFAULT NULL,
  `date_created` datetime NOT NULL DEFAULT current_timestamp(),
  `product_qty` int(11) NOT NULL,
  `product_net_revenue` double NOT NULL DEFAULT 0,
  `product_gross_revenue` double NOT NULL DEFAULT 0,
  `coupon_amount` double NOT NULL DEFAULT 0,
  `tax_amount` double NOT NULL DEFAULT 0,
  `shipping_amount` double NOT NULL DEFAULT 0,
  `shipping_tax_amount` double NOT NULL DEFAULT 0,
  PRIMARY KEY (`order_item_id`,`order_id`),
  KEY `order_id` (`order_id`),
  KEY `product_id` (`product_id`),
  KEY `customer_id` (`customer_id`),
  KEY `date_created` (`date_created`),
  KEY `customer_product_date` (`customer_id`,`product_id`,`date_created`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `wp_wc_order_stats`
--

DROP TABLE IF EXISTS `wp_wc_order_stats`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `wp_wc_order_stats` (
  `order_id` bigint(20) unsigned NOT NULL,
  `parent_id` bigint(20) unsigned NOT NULL DEFAULT 0,
  `date_created` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `date_created_gmt` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `date_paid` datetime DEFAULT '0000-00-00 00:00:00',
  `date_completed` datetime DEFAULT '0000-00-00 00:00:00',
  `num_items_sold` int(11) NOT NULL DEFAULT 0,
  `total_sales` double NOT NULL DEFAULT 0,
  `tax_total` double NOT NULL DEFAULT 0,
  `shipping_total` double NOT NULL DEFAULT 0,
  `net_total` double NOT NULL DEFAULT 0,
  `returning_customer` tinyint(1) DEFAULT NULL,
  `status` varchar(20) NOT NULL,
  `customer_id` bigint(20) unsigned NOT NULL,
  `payment_method` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`order_id`),
  KEY `date_created` (`date_created`),
  KEY `customer_id` (`customer_id`),
  KEY `status` (`status`),
  KEY `idx_date_paid_status_parent` (`date_paid`,`status`,`parent_id`),
  KEY `idx_payment_method_date_paid_status` (`payment_method`,`date_paid`,`status`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `wp_wc_order_tax_lookup`
--

DROP TABLE IF EXISTS `wp_wc_order_tax_lookup`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `wp_wc_order_tax_lookup` (
  `order_id` bigint(20) unsigned NOT NULL,
  `tax_rate_id` bigint(20) unsigned NOT NULL,
  `order_item_id` bigint(20) unsigned NOT NULL DEFAULT 0,
  `date_created` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `shipping_tax` double NOT NULL DEFAULT 0,
  `order_tax` double NOT NULL DEFAULT 0,
  `total_tax` double NOT NULL DEFAULT 0,
  `taxable_amount` double NOT NULL DEFAULT 0,
  `order_taxable_amount` double DEFAULT NULL,
  `shipping_taxable_amount` double DEFAULT NULL,
  PRIMARY KEY (`order_id`,`tax_rate_id`,`order_item_id`),
  KEY `tax_rate_id` (`tax_rate_id`),
  KEY `date_created` (`date_created`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `wp_wc_orders`
--

DROP TABLE IF EXISTS `wp_wc_orders`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `wp_wc_orders` (
  `id` bigint(20) unsigned NOT NULL,
  `status` varchar(20) DEFAULT NULL,
  `currency` varchar(10) DEFAULT NULL,
  `type` varchar(20) DEFAULT NULL,
  `tax_amount` decimal(26,8) DEFAULT NULL,
  `total_amount` decimal(26,8) DEFAULT NULL,
  `customer_id` bigint(20) unsigned DEFAULT NULL,
  `billing_email` varchar(320) DEFAULT NULL,
  `date_created_gmt` datetime DEFAULT NULL,
  `date_updated_gmt` datetime DEFAULT NULL,
  `parent_order_id` bigint(20) unsigned DEFAULT NULL,
  `payment_method` varchar(100) DEFAULT NULL,
  `payment_method_title` text DEFAULT NULL,
  `transaction_id` varchar(100) DEFAULT NULL,
  `ip_address` varchar(100) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `customer_note` text DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `status` (`status`),
  KEY `date_created` (`date_created_gmt`),
  KEY `customer_id_billing_email` (`customer_id`,`billing_email`(171)),
  KEY `customer_id_status` (`customer_id`,`status`),
  KEY `billing_email` (`billing_email`(191)),
  KEY `transaction_id` (`transaction_id`(20)),
  KEY `type_status_date` (`type`,`status`,`date_created_gmt`),
  KEY `parent_order_id` (`parent_order_id`),
  KEY `date_updated` (`date_updated_gmt`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `wp_wc_orders_meta`
--

DROP TABLE IF EXISTS `wp_wc_orders_meta`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `wp_wc_orders_meta` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `order_id` bigint(20) unsigned DEFAULT NULL,
  `meta_key` varchar(255) DEFAULT NULL,
  `meta_value` text DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `meta_key_value` (`meta_key`(50),`meta_value`(20)),
  KEY `order_id_meta_key_meta_value` (`order_id`,`meta_key`(100),`meta_value`(82))
) ENGINE=InnoDB AUTO_INCREMENT=33 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `wp_wc_product_attributes_lookup`
--

DROP TABLE IF EXISTS `wp_wc_product_attributes_lookup`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `wp_wc_product_attributes_lookup` (
  `product_id` bigint(20) NOT NULL,
  `product_or_parent_id` bigint(20) NOT NULL,
  `taxonomy` varchar(32) NOT NULL,
  `term_id` bigint(20) NOT NULL,
  `is_variation_attribute` tinyint(1) NOT NULL,
  `in_stock` tinyint(1) NOT NULL,
  PRIMARY KEY (`product_or_parent_id`,`term_id`,`product_id`,`taxonomy`),
  KEY `is_variation_attribute_term_id` (`is_variation_attribute`,`term_id`),
  KEY `taxonomy_term_id_in_stock_product_or_parent_id` (`taxonomy`,`term_id`,`in_stock`,`product_or_parent_id`),
  KEY `product_id` (`product_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `wp_wc_product_download_directories`
--

DROP TABLE IF EXISTS `wp_wc_product_download_directories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `wp_wc_product_download_directories` (
  `url_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `url` varchar(256) NOT NULL,
  `enabled` tinyint(1) NOT NULL DEFAULT 0,
  PRIMARY KEY (`url_id`),
  KEY `url` (`url`(191))
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `wp_wc_product_meta_lookup`
--

DROP TABLE IF EXISTS `wp_wc_product_meta_lookup`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `wp_wc_product_meta_lookup` (
  `product_id` bigint(20) NOT NULL,
  `sku` varchar(100) DEFAULT '',
  `global_unique_id` varchar(100) DEFAULT '',
  `mpn` varchar(100) NOT NULL DEFAULT '',
  `virtual` tinyint(1) DEFAULT 0,
  `downloadable` tinyint(1) DEFAULT 0,
  `min_price` decimal(19,4) DEFAULT NULL,
  `max_price` decimal(19,4) DEFAULT NULL,
  `onsale` tinyint(1) DEFAULT 0,
  `stock_quantity` double DEFAULT NULL,
  `stock_status` varchar(100) DEFAULT 'instock',
  `rating_count` bigint(20) DEFAULT 0,
  `average_rating` decimal(3,2) DEFAULT 0.00,
  `total_sales` bigint(20) DEFAULT 0,
  `tax_status` varchar(100) DEFAULT 'taxable',
  `tax_class` varchar(100) DEFAULT '',
  PRIMARY KEY (`product_id`),
  KEY `virtual` (`virtual`),
  KEY `downloadable` (`downloadable`),
  KEY `stock_status` (`stock_status`),
  KEY `stock_quantity` (`stock_quantity`),
  KEY `onsale` (`onsale`),
  KEY `min_max_price` (`min_price`,`max_price`),
  KEY `sku` (`sku`(50)),
  KEY `global_unique_id` (`global_unique_id`(50)),
  KEY `mpn` (`mpn`(50))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `wp_wc_rate_limits`
--

DROP TABLE IF EXISTS `wp_wc_rate_limits`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `wp_wc_rate_limits` (
  `rate_limit_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `rate_limit_key` varchar(200) NOT NULL,
  `rate_limit_expiry` bigint(20) unsigned NOT NULL,
  `rate_limit_remaining` smallint(10) NOT NULL DEFAULT 0,
  PRIMARY KEY (`rate_limit_id`),
  UNIQUE KEY `rate_limit_key` (`rate_limit_key`(191))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `wp_wc_reserved_stock`
--

DROP TABLE IF EXISTS `wp_wc_reserved_stock`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `wp_wc_reserved_stock` (
  `order_id` bigint(20) NOT NULL,
  `product_id` bigint(20) NOT NULL,
  `stock_quantity` double NOT NULL DEFAULT 0,
  `timestamp` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `expires` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  PRIMARY KEY (`order_id`,`product_id`),
  KEY `product_id_expires` (`product_id`,`expires`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `wp_wc_stock_notificationmeta`
--

DROP TABLE IF EXISTS `wp_wc_stock_notificationmeta`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `wp_wc_stock_notificationmeta` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `notification_id` bigint(20) unsigned NOT NULL,
  `meta_key` varchar(255) DEFAULT NULL,
  `meta_value` longtext DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `notification_id` (`notification_id`),
  KEY `meta_key` (`meta_key`(191))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `wp_wc_stock_notifications`
--

DROP TABLE IF EXISTS `wp_wc_stock_notifications`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `wp_wc_stock_notifications` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `product_id` bigint(20) unsigned NOT NULL,
  `user_id` bigint(20) unsigned NOT NULL,
  `user_email` varchar(100) NOT NULL,
  `status` varchar(20) NOT NULL DEFAULT 'pending',
  `date_created_gmt` datetime DEFAULT NULL,
  `date_modified_gmt` datetime DEFAULT NULL,
  `date_confirmed_gmt` datetime DEFAULT NULL,
  `date_last_attempt_gmt` datetime DEFAULT NULL,
  `date_notified_gmt` datetime DEFAULT NULL,
  `date_cancelled_gmt` datetime DEFAULT NULL,
  `cancellation_source` varchar(30) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `product_status_attempt` (`product_id`,`status`,`date_last_attempt_gmt`,`id`),
  KEY `user_lookup` (`user_id`,`product_id`,`status`),
  KEY `email_lookup` (`user_email`,`product_id`,`status`),
  KEY `date_created` (`date_created_gmt`),
  KEY `date_notified` (`date_notified_gmt`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `wp_wc_tax_rate_classes`
--

DROP TABLE IF EXISTS `wp_wc_tax_rate_classes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `wp_wc_tax_rate_classes` (
  `tax_rate_class_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(200) NOT NULL DEFAULT '',
  `slug` varchar(200) NOT NULL DEFAULT '',
  PRIMARY KEY (`tax_rate_class_id`),
  UNIQUE KEY `slug` (`slug`(191))
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `wp_wc_ucp_idempotency_keys`
--

DROP TABLE IF EXISTS `wp_wc_ucp_idempotency_keys`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `wp_wc_ucp_idempotency_keys` (
  `idempotency_key_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `idempotency_key` varchar(191) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  `request_fingerprint` char(64) NOT NULL,
  `state` varchar(16) NOT NULL DEFAULT 'in_progress',
  `response_status` smallint(5) unsigned DEFAULT NULL,
  `response_body` longtext DEFAULT NULL,
  `created_at` datetime NOT NULL,
  `completed_at` datetime DEFAULT NULL,
  PRIMARY KEY (`idempotency_key_id`),
  UNIQUE KEY `idempotency_key` (`idempotency_key`),
  KEY `created_at` (`created_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `wp_wc_webhooks`
--

DROP TABLE IF EXISTS `wp_wc_webhooks`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `wp_wc_webhooks` (
  `webhook_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `status` varchar(200) NOT NULL,
  `name` text NOT NULL,
  `user_id` bigint(20) unsigned NOT NULL,
  `delivery_url` text NOT NULL,
  `secret` text NOT NULL,
  `topic` varchar(200) NOT NULL,
  `date_created` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `date_created_gmt` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `date_modified` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `date_modified_gmt` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `api_version` smallint(4) NOT NULL,
  `failure_count` smallint(10) NOT NULL DEFAULT 0,
  `pending_delivery` tinyint(1) NOT NULL DEFAULT 0,
  PRIMARY KEY (`webhook_id`),
  KEY `user_id` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `wp_wfauditevents`
--

DROP TABLE IF EXISTS `wp_wfauditevents`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `wp_wfauditevents` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `type` varchar(255) NOT NULL DEFAULT '',
  `data` text NOT NULL,
  `event_time` double(14,4) NOT NULL,
  `request_id` bigint(20) unsigned NOT NULL,
  `state` enum('new','sending','sent') NOT NULL DEFAULT 'new',
  `state_timestamp` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `wp_wfblockediplog`
--

DROP TABLE IF EXISTS `wp_wfblockediplog`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `wp_wfblockediplog` (
  `IP` binary(16) NOT NULL DEFAULT '\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0',
  `countryCode` varchar(2) NOT NULL,
  `blockCount` int(10) unsigned NOT NULL DEFAULT 0,
  `unixday` int(10) unsigned NOT NULL,
  `blockType` varchar(50) NOT NULL DEFAULT 'generic',
  PRIMARY KEY (`IP`,`unixday`,`blockType`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `wp_wfblocks7`
--

DROP TABLE IF EXISTS `wp_wfblocks7`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `wp_wfblocks7` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `type` int(10) unsigned NOT NULL DEFAULT 0,
  `IP` binary(16) NOT NULL DEFAULT '\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0',
  `blockedTime` bigint(20) NOT NULL,
  `reason` varchar(255) NOT NULL,
  `lastAttempt` int(10) unsigned DEFAULT 0,
  `blockedHits` int(10) unsigned DEFAULT 0,
  `expiration` bigint(20) unsigned NOT NULL DEFAULT 0,
  `parameters` text DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `type` (`type`),
  KEY `IP` (`IP`),
  KEY `expiration` (`expiration`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `wp_wfconfig`
--

DROP TABLE IF EXISTS `wp_wfconfig`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `wp_wfconfig` (
  `name` varchar(100) NOT NULL,
  `val` longblob DEFAULT NULL,
  `autoload` enum('no','yes') NOT NULL DEFAULT 'yes',
  PRIMARY KEY (`name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `wp_wfcrawlers`
--

DROP TABLE IF EXISTS `wp_wfcrawlers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `wp_wfcrawlers` (
  `IP` binary(16) NOT NULL DEFAULT '\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0',
  `patternSig` binary(16) NOT NULL,
  `status` char(8) NOT NULL,
  `lastUpdate` int(10) unsigned NOT NULL,
  `PTR` varchar(255) DEFAULT '',
  PRIMARY KEY (`IP`,`patternSig`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `wp_wffilechanges`
--

DROP TABLE IF EXISTS `wp_wffilechanges`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `wp_wffilechanges` (
  `filenameHash` char(64) NOT NULL,
  `file` varchar(1000) NOT NULL,
  `md5` char(32) NOT NULL,
  PRIMARY KEY (`filenameHash`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `wp_wffilemods`
--

DROP TABLE IF EXISTS `wp_wffilemods`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `wp_wffilemods` (
  `filenameMD5` binary(16) NOT NULL,
  `filename` varchar(1000) NOT NULL,
  `real_path` text NOT NULL,
  `knownFile` tinyint(3) unsigned NOT NULL,
  `oldMD5` binary(16) NOT NULL DEFAULT '\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0',
  `newMD5` binary(16) NOT NULL,
  `SHAC` binary(32) NOT NULL DEFAULT '\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0',
  `stoppedOnSignature` varchar(255) NOT NULL DEFAULT '',
  `stoppedOnPosition` int(10) unsigned NOT NULL DEFAULT 0,
  `isSafeFile` varchar(1) NOT NULL DEFAULT '?',
  PRIMARY KEY (`filenameMD5`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `wp_wfhits`
--

DROP TABLE IF EXISTS `wp_wfhits`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `wp_wfhits` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `attackLogTime` double(17,6) unsigned NOT NULL,
  `ctime` double(17,6) unsigned NOT NULL,
  `IP` binary(16) DEFAULT NULL,
  `jsRun` tinyint(4) DEFAULT 0,
  `statusCode` int(11) NOT NULL DEFAULT 200,
  `isGoogle` tinyint(4) NOT NULL,
  `userID` int(10) unsigned NOT NULL,
  `newVisit` tinyint(3) unsigned NOT NULL,
  `URL` text DEFAULT NULL,
  `referer` text DEFAULT NULL,
  `UA` text DEFAULT NULL,
  `action` varchar(64) NOT NULL DEFAULT '',
  `actionDescription` text DEFAULT NULL,
  `actionData` text DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `k1` (`ctime`),
  KEY `k2` (`IP`,`ctime`),
  KEY `attackLogTime` (`attackLogTime`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `wp_wfhoover`
--

DROP TABLE IF EXISTS `wp_wfhoover`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `wp_wfhoover` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `owner` text DEFAULT NULL,
  `host` text DEFAULT NULL,
  `path` text DEFAULT NULL,
  `hostKey` varbinary(124) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `k2` (`hostKey`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `wp_wfissues`
--

DROP TABLE IF EXISTS `wp_wfissues`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `wp_wfissues` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `time` int(10) unsigned NOT NULL,
  `lastUpdated` int(10) unsigned NOT NULL,
  `status` varchar(10) NOT NULL,
  `type` varchar(20) NOT NULL,
  `severity` tinyint(3) unsigned NOT NULL,
  `ignoreP` char(32) NOT NULL,
  `ignoreC` char(32) NOT NULL,
  `shortMsg` varchar(255) NOT NULL,
  `longMsg` text DEFAULT NULL,
  `data` text DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `lastUpdated` (`lastUpdated`),
  KEY `status` (`status`),
  KEY `ignoreP` (`ignoreP`),
  KEY `ignoreC` (`ignoreC`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `wp_wfknownfilelist`
--

DROP TABLE IF EXISTS `wp_wfknownfilelist`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `wp_wfknownfilelist` (
  `id` int(11) unsigned NOT NULL AUTO_INCREMENT,
  `path` text NOT NULL,
  `wordpress_path` text NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `wp_wflivetraffichuman`
--

DROP TABLE IF EXISTS `wp_wflivetraffichuman`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `wp_wflivetraffichuman` (
  `IP` binary(16) NOT NULL DEFAULT '\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0',
  `identifier` binary(32) NOT NULL DEFAULT '\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0',
  `expiration` int(10) unsigned NOT NULL,
  PRIMARY KEY (`IP`,`identifier`),
  KEY `expiration` (`expiration`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `wp_wflocs`
--

DROP TABLE IF EXISTS `wp_wflocs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `wp_wflocs` (
  `IP` binary(16) NOT NULL DEFAULT '\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0',
  `ctime` int(10) unsigned NOT NULL,
  `failed` tinyint(3) unsigned NOT NULL,
  `city` varchar(255) DEFAULT '',
  `region` varchar(255) DEFAULT '',
  `countryName` varchar(255) DEFAULT '',
  `countryCode` char(2) DEFAULT '',
  `lat` float(10,7) DEFAULT 0.0000000,
  `lon` float(10,7) DEFAULT 0.0000000,
  PRIMARY KEY (`IP`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `wp_wflogins`
--

DROP TABLE IF EXISTS `wp_wflogins`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `wp_wflogins` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `hitID` int(11) DEFAULT NULL,
  `ctime` double(17,6) unsigned NOT NULL,
  `fail` tinyint(3) unsigned NOT NULL,
  `action` varchar(40) NOT NULL,
  `username` varchar(255) NOT NULL,
  `userID` int(10) unsigned NOT NULL,
  `IP` binary(16) DEFAULT NULL,
  `UA` text DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `k1` (`IP`,`fail`),
  KEY `hitID` (`hitID`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `wp_wfls_2fa_secrets`
--

DROP TABLE IF EXISTS `wp_wfls_2fa_secrets`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `wp_wfls_2fa_secrets` (
  `id` int(11) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint(20) unsigned NOT NULL,
  `secret` tinyblob NOT NULL,
  `recovery` blob NOT NULL,
  `ctime` int(10) unsigned NOT NULL,
  `vtime` int(10) unsigned NOT NULL,
  `mode` enum('authenticator') NOT NULL DEFAULT 'authenticator',
  PRIMARY KEY (`id`),
  KEY `user_id` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `wp_wfls_passkeys`
--

DROP TABLE IF EXISTS `wp_wfls_passkeys`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `wp_wfls_passkeys` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint(20) unsigned NOT NULL,
  `credential_id` varbinary(1023) NOT NULL,
  `credential_id_hash` binary(32) NOT NULL,
  `public_key` blob NOT NULL,
  `sign_count` bigint(20) unsigned NOT NULL DEFAULT 0,
  `transports` varchar(255) DEFAULT NULL,
  `label` varchar(255) DEFAULT NULL,
  `user_handle` varbinary(255) DEFAULT NULL,
  `ctime` int(10) unsigned NOT NULL,
  `mtime` int(10) unsigned NOT NULL,
  `last_used_at` int(10) unsigned DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `credential_id_hash` (`credential_id_hash`),
  KEY `user_id` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `wp_wfls_role_counts`
--

DROP TABLE IF EXISTS `wp_wfls_role_counts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `wp_wfls_role_counts` (
  `serialized_roles` varbinary(255) NOT NULL,
  `two_factor_inactive` tinyint(1) NOT NULL,
  `passkey_inactive` tinyint(1) NOT NULL,
  `user_count` bigint(20) unsigned NOT NULL DEFAULT 0,
  PRIMARY KEY (`serialized_roles`,`two_factor_inactive`,`passkey_inactive`)
) ENGINE=MEMORY DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `wp_wfls_settings`
--

DROP TABLE IF EXISTS `wp_wfls_settings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `wp_wfls_settings` (
  `name` varchar(191) NOT NULL DEFAULT '',
  `value` longblob DEFAULT NULL,
  `autoload` enum('no','yes') NOT NULL DEFAULT 'yes',
  PRIMARY KEY (`name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `wp_wfnotifications`
--

DROP TABLE IF EXISTS `wp_wfnotifications`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `wp_wfnotifications` (
  `id` varchar(32) NOT NULL DEFAULT '',
  `new` tinyint(3) unsigned NOT NULL DEFAULT 1,
  `category` varchar(255) NOT NULL,
  `priority` int(11) NOT NULL DEFAULT 1000,
  `ctime` int(10) unsigned NOT NULL,
  `html` text NOT NULL,
  `links` text NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `wp_wfpendingissues`
--

DROP TABLE IF EXISTS `wp_wfpendingissues`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `wp_wfpendingissues` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `time` int(10) unsigned NOT NULL,
  `lastUpdated` int(10) unsigned NOT NULL,
  `status` varchar(10) NOT NULL,
  `type` varchar(20) NOT NULL,
  `severity` tinyint(3) unsigned NOT NULL,
  `ignoreP` char(32) NOT NULL,
  `ignoreC` char(32) NOT NULL,
  `shortMsg` varchar(255) NOT NULL,
  `longMsg` text DEFAULT NULL,
  `data` text DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `lastUpdated` (`lastUpdated`),
  KEY `status` (`status`),
  KEY `ignoreP` (`ignoreP`),
  KEY `ignoreC` (`ignoreC`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `wp_wfreversecache`
--

DROP TABLE IF EXISTS `wp_wfreversecache`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `wp_wfreversecache` (
  `IP` binary(16) NOT NULL DEFAULT '\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0',
  `host` varchar(255) NOT NULL,
  `lastUpdate` int(10) unsigned NOT NULL,
  PRIMARY KEY (`IP`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `wp_wfsecurityevents`
--

DROP TABLE IF EXISTS `wp_wfsecurityevents`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `wp_wfsecurityevents` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `type` varchar(255) NOT NULL DEFAULT '',
  `data` text NOT NULL,
  `event_time` double(14,4) NOT NULL,
  `state` enum('new','sending','sent') NOT NULL DEFAULT 'new',
  `state_timestamp` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `wp_wfsnipcache`
--

DROP TABLE IF EXISTS `wp_wfsnipcache`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `wp_wfsnipcache` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `IP` varchar(45) NOT NULL DEFAULT '',
  `expiration` timestamp NOT NULL DEFAULT current_timestamp(),
  `body` varchar(255) NOT NULL DEFAULT '',
  `count` int(10) unsigned NOT NULL DEFAULT 0,
  `type` int(10) unsigned NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`),
  KEY `expiration` (`expiration`),
  KEY `IP` (`IP`),
  KEY `type` (`type`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `wp_wfstatus`
--

DROP TABLE IF EXISTS `wp_wfstatus`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `wp_wfstatus` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `ctime` double(17,6) unsigned NOT NULL,
  `level` tinyint(3) unsigned NOT NULL,
  `type` char(5) NOT NULL,
  `msg` varchar(1000) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `k1` (`ctime`),
  KEY `k2` (`type`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `wp_wftrafficrates`
--

DROP TABLE IF EXISTS `wp_wftrafficrates`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `wp_wftrafficrates` (
  `eMin` int(10) unsigned NOT NULL,
  `IP` binary(16) NOT NULL DEFAULT '\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0',
  `hitType` enum('hit','404') NOT NULL DEFAULT 'hit',
  `hits` int(10) unsigned NOT NULL,
  PRIMARY KEY (`eMin`,`IP`,`hitType`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `wp_wfwaffailures`
--

DROP TABLE IF EXISTS `wp_wfwaffailures`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `wp_wfwaffailures` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `throwable` text NOT NULL,
  `rule_id` int(10) unsigned DEFAULT NULL,
  `timestamp` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `wp_woocommerce_api_keys`
--

DROP TABLE IF EXISTS `wp_woocommerce_api_keys`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `wp_woocommerce_api_keys` (
  `key_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint(20) unsigned NOT NULL,
  `description` varchar(200) DEFAULT NULL,
  `permissions` varchar(10) NOT NULL,
  `consumer_key` char(64) NOT NULL,
  `consumer_secret` char(43) NOT NULL,
  `nonces` longtext DEFAULT NULL,
  `truncated_key` char(7) NOT NULL,
  `last_access` datetime DEFAULT NULL,
  PRIMARY KEY (`key_id`),
  KEY `consumer_key` (`consumer_key`),
  KEY `consumer_secret` (`consumer_secret`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `wp_woocommerce_attribute_taxonomies`
--

DROP TABLE IF EXISTS `wp_woocommerce_attribute_taxonomies`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `wp_woocommerce_attribute_taxonomies` (
  `attribute_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `attribute_name` varchar(200) NOT NULL,
  `attribute_label` varchar(200) DEFAULT NULL,
  `attribute_type` varchar(20) NOT NULL,
  `attribute_orderby` varchar(20) NOT NULL,
  `attribute_public` int(1) NOT NULL DEFAULT 1,
  PRIMARY KEY (`attribute_id`),
  KEY `attribute_name` (`attribute_name`(20))
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `wp_woocommerce_downloadable_product_permissions`
--

DROP TABLE IF EXISTS `wp_woocommerce_downloadable_product_permissions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `wp_woocommerce_downloadable_product_permissions` (
  `permission_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `download_id` varchar(36) NOT NULL,
  `product_id` bigint(20) unsigned NOT NULL,
  `order_id` bigint(20) unsigned NOT NULL DEFAULT 0,
  `order_key` varchar(200) NOT NULL,
  `user_email` varchar(200) NOT NULL,
  `user_id` bigint(20) unsigned DEFAULT NULL,
  `downloads_remaining` varchar(9) DEFAULT NULL,
  `access_granted` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `access_expires` datetime DEFAULT NULL,
  `download_count` bigint(20) unsigned NOT NULL DEFAULT 0,
  PRIMARY KEY (`permission_id`),
  KEY `download_order_key_product` (`product_id`,`order_id`,`order_key`(16),`download_id`),
  KEY `download_order_product` (`download_id`,`order_id`,`product_id`),
  KEY `order_id` (`order_id`),
  KEY `user_order_remaining_expires` (`user_id`,`order_id`,`downloads_remaining`,`access_expires`),
  KEY `idx_user_email` (`user_email`(100))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `wp_woocommerce_log`
--

DROP TABLE IF EXISTS `wp_woocommerce_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `wp_woocommerce_log` (
  `log_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `timestamp` datetime NOT NULL,
  `level` smallint(4) NOT NULL,
  `source` varchar(200) NOT NULL,
  `message` longtext NOT NULL,
  `context` longtext DEFAULT NULL,
  PRIMARY KEY (`log_id`),
  KEY `level` (`level`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `wp_woocommerce_order_itemmeta`
--

DROP TABLE IF EXISTS `wp_woocommerce_order_itemmeta`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `wp_woocommerce_order_itemmeta` (
  `meta_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `order_item_id` bigint(20) unsigned NOT NULL,
  `meta_key` varchar(255) DEFAULT NULL,
  `meta_value` longtext DEFAULT NULL,
  PRIMARY KEY (`meta_id`),
  KEY `order_item_id` (`order_item_id`),
  KEY `meta_key` (`meta_key`(32))
) ENGINE=InnoDB AUTO_INCREMENT=63 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `wp_woocommerce_order_items`
--

DROP TABLE IF EXISTS `wp_woocommerce_order_items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `wp_woocommerce_order_items` (
  `order_item_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `order_item_name` text NOT NULL,
  `order_item_type` varchar(200) NOT NULL DEFAULT '',
  `order_id` bigint(20) unsigned NOT NULL,
  PRIMARY KEY (`order_item_id`),
  KEY `order_id` (`order_id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `wp_woocommerce_payment_tokenmeta`
--

DROP TABLE IF EXISTS `wp_woocommerce_payment_tokenmeta`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `wp_woocommerce_payment_tokenmeta` (
  `meta_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `payment_token_id` bigint(20) unsigned NOT NULL,
  `meta_key` varchar(255) DEFAULT NULL,
  `meta_value` longtext DEFAULT NULL,
  PRIMARY KEY (`meta_id`),
  KEY `payment_token_id` (`payment_token_id`),
  KEY `meta_key` (`meta_key`(32))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `wp_woocommerce_payment_tokens`
--

DROP TABLE IF EXISTS `wp_woocommerce_payment_tokens`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `wp_woocommerce_payment_tokens` (
  `token_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `gateway_id` varchar(200) NOT NULL,
  `token` text NOT NULL,
  `user_id` bigint(20) unsigned NOT NULL DEFAULT 0,
  `type` varchar(200) NOT NULL,
  `is_default` tinyint(1) NOT NULL DEFAULT 0,
  PRIMARY KEY (`token_id`),
  KEY `user_id` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `wp_woocommerce_sessions`
--

DROP TABLE IF EXISTS `wp_woocommerce_sessions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `wp_woocommerce_sessions` (
  `session_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `session_key` char(32) NOT NULL,
  `session_value` longtext NOT NULL,
  `session_expiry` bigint(20) unsigned NOT NULL,
  PRIMARY KEY (`session_id`),
  UNIQUE KEY `session_key` (`session_key`),
  KEY `session_expiry` (`session_expiry`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `wp_woocommerce_shipping_zone_locations`
--

DROP TABLE IF EXISTS `wp_woocommerce_shipping_zone_locations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `wp_woocommerce_shipping_zone_locations` (
  `location_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `zone_id` bigint(20) unsigned NOT NULL,
  `location_code` varchar(200) NOT NULL,
  `location_type` varchar(40) NOT NULL,
  PRIMARY KEY (`location_id`),
  KEY `zone_id` (`zone_id`),
  KEY `location_type_code` (`location_type`(10),`location_code`(20))
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `wp_woocommerce_shipping_zone_methods`
--

DROP TABLE IF EXISTS `wp_woocommerce_shipping_zone_methods`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `wp_woocommerce_shipping_zone_methods` (
  `zone_id` bigint(20) unsigned NOT NULL,
  `instance_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `method_id` varchar(200) NOT NULL,
  `method_order` bigint(20) unsigned NOT NULL,
  `is_enabled` tinyint(1) NOT NULL DEFAULT 1,
  PRIMARY KEY (`instance_id`),
  KEY `zone_id` (`zone_id`),
  KEY `method_id` (`method_id`(20))
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `wp_woocommerce_shipping_zones`
--

DROP TABLE IF EXISTS `wp_woocommerce_shipping_zones`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `wp_woocommerce_shipping_zones` (
  `zone_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `zone_name` varchar(200) NOT NULL,
  `zone_order` bigint(20) unsigned NOT NULL,
  PRIMARY KEY (`zone_id`),
  KEY `zone_order_id` (`zone_order`,`zone_id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `wp_woocommerce_tax_rate_locations`
--

DROP TABLE IF EXISTS `wp_woocommerce_tax_rate_locations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `wp_woocommerce_tax_rate_locations` (
  `location_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `location_code` varchar(200) NOT NULL,
  `tax_rate_id` bigint(20) unsigned NOT NULL,
  `location_type` varchar(40) NOT NULL,
  PRIMARY KEY (`location_id`),
  KEY `tax_rate_id` (`tax_rate_id`),
  KEY `location_type_code` (`location_type`(10),`location_code`(20))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `wp_woocommerce_tax_rates`
--

DROP TABLE IF EXISTS `wp_woocommerce_tax_rates`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `wp_woocommerce_tax_rates` (
  `tax_rate_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `tax_rate_country` varchar(2) NOT NULL DEFAULT '',
  `tax_rate_state` varchar(200) NOT NULL DEFAULT '',
  `tax_rate` varchar(8) NOT NULL DEFAULT '',
  `tax_rate_name` varchar(200) NOT NULL DEFAULT '',
  `tax_rate_priority` bigint(20) unsigned NOT NULL,
  `tax_rate_compound` int(1) NOT NULL DEFAULT 0,
  `tax_rate_shipping` int(1) NOT NULL DEFAULT 1,
  `tax_rate_order` bigint(20) unsigned NOT NULL,
  `tax_rate_class` varchar(200) NOT NULL DEFAULT '',
  PRIMARY KEY (`tax_rate_id`),
  KEY `tax_rate_country` (`tax_rate_country`),
  KEY `tax_rate_state` (`tax_rate_state`(2)),
  KEY `tax_rate_class` (`tax_rate_class`(10)),
  KEY `tax_rate_priority` (`tax_rate_priority`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `wp_wpml_mails`
--

DROP TABLE IF EXISTS `wp_wpml_mails`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `wp_wpml_mails` (
  `mail_id` int(11) NOT NULL AUTO_INCREMENT,
  `timestamp` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `host` varchar(200) NOT NULL DEFAULT '0',
  `receiver` varchar(200) NOT NULL DEFAULT '0',
  `subject` varchar(200) NOT NULL DEFAULT '0',
  `message` text DEFAULT NULL,
  `headers` text DEFAULT NULL,
  `attachments` varchar(800) NOT NULL DEFAULT '0',
  `error` varchar(400) DEFAULT '',
  `plugin_version` varchar(200) NOT NULL DEFAULT '0',
  PRIMARY KEY (`mail_id`),
  FULLTEXT KEY `idx_message` (`message`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping routines for database 'shinedrive'
--
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed
-- MariaDB dump 10.19  Distrib 10.4.32-MariaDB, for Win64 (AMD64)
--
-- Host: 127.0.0.1    Database: shinedrive
-- ------------------------------------------------------
-- Server version	10.4.32-MariaDB

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Dumping data for table `wp_actionscheduler_actions`
--

LOCK TABLES `wp_actionscheduler_actions` WRITE;
/*!40000 ALTER TABLE `wp_actionscheduler_actions` DISABLE KEYS */;
INSERT INTO `wp_actionscheduler_actions` VALUES (6,'action_scheduler_run_recurring_actions_schedule_hook','pending','2026-12-26 22:00:00','2026-12-27 03:00:00',20,'[]','O:32:\"ActionScheduler_IntervalSchedule\":5:{s:22:\"\0*\0scheduled_timestamp\";i:1798322400;s:18:\"\0*\0first_timestamp\";i:1798322400;s:13:\"\0*\0recurrence\";i:86400;s:49:\"\0ActionScheduler_IntervalSchedule\0start_timestamp\";i:1798322400;s:53:\"\0ActionScheduler_IntervalSchedule\0interval_in_seconds\";i:86400;}',1,0,'0000-00-00 00:00:00','0000-00-00 00:00:00',0,NULL,NULL);
INSERT INTO `wp_actionscheduler_actions` VALUES (7,'woocommerce_run_update_callback','complete','2026-12-25 19:01:51','2026-12-26 00:01:51',10,'{\"update_callback\":[\"Automattic\\\\WooCommerce\\\\Internal\\\\VariationGallery\\\\Migration\",\"run\"]}','O:30:\"ActionScheduler_SimpleSchedule\":2:{s:22:\"\0*\0scheduled_timestamp\";i:1798225311;s:41:\"\0ActionScheduler_SimpleSchedule\0timestamp\";i:1798225311;}',2,1,'2026-12-25 19:01:51','2026-12-26 00:01:51',1,NULL,NULL);
INSERT INTO `wp_actionscheduler_actions` VALUES (8,'action_scheduler/migration_hook','complete','2026-12-25 19:02:51','2026-12-26 00:02:51',10,'[]','O:30:\"ActionScheduler_SimpleSchedule\":2:{s:22:\"\0*\0scheduled_timestamp\";i:1798225371;s:41:\"\0ActionScheduler_SimpleSchedule\0timestamp\";i:1798225371;}',3,1,'2026-12-25 19:04:35','2026-12-26 00:04:35',3,NULL,NULL);
INSERT INTO `wp_actionscheduler_actions` VALUES (9,'wc-admin_process_pending_orders_batch','complete','2026-12-25 19:02:03','2026-12-26 00:02:03',10,'[]','O:32:\"ActionScheduler_IntervalSchedule\":5:{s:22:\"\0*\0scheduled_timestamp\";i:1798225323;s:18:\"\0*\0first_timestamp\";i:1798225323;s:13:\"\0*\0recurrence\";i:43200;s:49:\"\0ActionScheduler_IntervalSchedule\0start_timestamp\";i:1798225323;s:53:\"\0ActionScheduler_IntervalSchedule\0interval_in_seconds\";i:43200;}',4,1,'2026-12-25 19:04:35','2026-12-26 00:04:35',3,NULL,NULL);
INSERT INTO `wp_actionscheduler_actions` VALUES (10,'wc-admin_process_pending_orders_batch','pending','2026-12-26 07:04:35','2026-12-26 12:04:35',10,'[]','O:32:\"ActionScheduler_IntervalSchedule\":5:{s:22:\"\0*\0scheduled_timestamp\";i:1798268675;s:18:\"\0*\0first_timestamp\";i:1798225323;s:13:\"\0*\0recurrence\";i:43200;s:49:\"\0ActionScheduler_IntervalSchedule\0start_timestamp\";i:1798268675;s:53:\"\0ActionScheduler_IntervalSchedule\0interval_in_seconds\";i:43200;}',4,0,'0000-00-00 00:00:00','0000-00-00 00:00:00',0,NULL,NULL);
INSERT INTO `wp_actionscheduler_actions` VALUES (11,'woocommerce_run_product_attribute_lookup_update_callback','complete','2026-12-25 19:19:12','2026-12-26 00:19:12',10,'[47,1]','O:30:\"ActionScheduler_SimpleSchedule\":2:{s:22:\"\0*\0scheduled_timestamp\";i:1798226352;s:41:\"\0ActionScheduler_SimpleSchedule\0timestamp\";i:1798226352;}',2,1,'2026-12-25 19:19:17','2026-12-26 00:19:17',15,NULL,NULL);
INSERT INTO `wp_actionscheduler_actions` VALUES (12,'woocommerce_run_product_attribute_lookup_update_callback','complete','2026-12-25 19:19:13','2026-12-26 00:19:13',10,'[48,1]','O:30:\"ActionScheduler_SimpleSchedule\":2:{s:22:\"\0*\0scheduled_timestamp\";i:1798226353;s:41:\"\0ActionScheduler_SimpleSchedule\0timestamp\";i:1798226353;}',2,1,'2026-12-25 19:19:17','2026-12-26 00:19:17',15,NULL,NULL);
INSERT INTO `wp_actionscheduler_actions` VALUES (13,'woocommerce_run_product_attribute_lookup_update_callback','complete','2026-12-25 19:19:13','2026-12-26 00:19:13',10,'[49,1]','O:30:\"ActionScheduler_SimpleSchedule\":2:{s:22:\"\0*\0scheduled_timestamp\";i:1798226353;s:41:\"\0ActionScheduler_SimpleSchedule\0timestamp\";i:1798226353;}',2,1,'2026-12-25 19:19:17','2026-12-26 00:19:17',15,NULL,NULL);
INSERT INTO `wp_actionscheduler_actions` VALUES (14,'woocommerce_run_product_attribute_lookup_update_callback','complete','2026-12-25 19:19:13','2026-12-26 00:19:13',10,'[50,1]','O:30:\"ActionScheduler_SimpleSchedule\":2:{s:22:\"\0*\0scheduled_timestamp\";i:1798226353;s:41:\"\0ActionScheduler_SimpleSchedule\0timestamp\";i:1798226353;}',2,1,'2026-12-25 19:19:17','2026-12-26 00:19:17',15,NULL,NULL);
INSERT INTO `wp_actionscheduler_actions` VALUES (15,'woocommerce_run_product_attribute_lookup_update_callback','complete','2026-12-25 19:19:13','2026-12-26 00:19:13',10,'[51,1]','O:30:\"ActionScheduler_SimpleSchedule\":2:{s:22:\"\0*\0scheduled_timestamp\";i:1798226353;s:41:\"\0ActionScheduler_SimpleSchedule\0timestamp\";i:1798226353;}',2,1,'2026-12-25 19:19:17','2026-12-26 00:19:17',15,NULL,NULL);
INSERT INTO `wp_actionscheduler_actions` VALUES (16,'woocommerce_run_product_attribute_lookup_update_callback','complete','2026-12-25 19:19:13','2026-12-26 00:19:13',10,'[52,1]','O:30:\"ActionScheduler_SimpleSchedule\":2:{s:22:\"\0*\0scheduled_timestamp\";i:1798226353;s:41:\"\0ActionScheduler_SimpleSchedule\0timestamp\";i:1798226353;}',2,1,'2026-12-25 19:19:17','2026-12-26 00:19:17',15,NULL,NULL);
INSERT INTO `wp_actionscheduler_actions` VALUES (17,'woocommerce_run_product_attribute_lookup_update_callback','complete','2026-12-25 19:19:14','2026-12-26 00:19:14',10,'[53,1]','O:30:\"ActionScheduler_SimpleSchedule\":2:{s:22:\"\0*\0scheduled_timestamp\";i:1798226354;s:41:\"\0ActionScheduler_SimpleSchedule\0timestamp\";i:1798226354;}',2,1,'2026-12-25 19:19:17','2026-12-26 00:19:17',15,NULL,NULL);
INSERT INTO `wp_actionscheduler_actions` VALUES (18,'woocommerce_run_product_attribute_lookup_update_callback','complete','2026-12-25 19:19:14','2026-12-26 00:19:14',10,'[51,2]','O:30:\"ActionScheduler_SimpleSchedule\":2:{s:22:\"\0*\0scheduled_timestamp\";i:1798226354;s:41:\"\0ActionScheduler_SimpleSchedule\0timestamp\";i:1798226354;}',2,1,'2026-12-25 19:19:17','2026-12-26 00:19:17',15,NULL,NULL);
INSERT INTO `wp_actionscheduler_actions` VALUES (19,'woocommerce_run_product_attribute_lookup_update_callback','complete','2026-12-25 19:19:14','2026-12-26 00:19:14',10,'[54,1]','O:30:\"ActionScheduler_SimpleSchedule\":2:{s:22:\"\0*\0scheduled_timestamp\";i:1798226354;s:41:\"\0ActionScheduler_SimpleSchedule\0timestamp\";i:1798226354;}',2,1,'2026-12-25 19:19:17','2026-12-26 00:19:17',15,NULL,NULL);
INSERT INTO `wp_actionscheduler_actions` VALUES (20,'woocommerce_run_product_attribute_lookup_update_callback','complete','2026-12-25 19:19:14','2026-12-26 00:19:14',10,'[55,1]','O:30:\"ActionScheduler_SimpleSchedule\":2:{s:22:\"\0*\0scheduled_timestamp\";i:1798226354;s:41:\"\0ActionScheduler_SimpleSchedule\0timestamp\";i:1798226354;}',2,1,'2026-12-25 19:19:17','2026-12-26 00:19:17',15,NULL,NULL);
INSERT INTO `wp_actionscheduler_actions` VALUES (21,'woocommerce_run_product_attribute_lookup_update_callback','complete','2026-12-25 19:19:14','2026-12-26 00:19:14',10,'[56,1]','O:30:\"ActionScheduler_SimpleSchedule\":2:{s:22:\"\0*\0scheduled_timestamp\";i:1798226354;s:41:\"\0ActionScheduler_SimpleSchedule\0timestamp\";i:1798226354;}',2,1,'2026-12-25 19:19:17','2026-12-26 00:19:17',15,NULL,NULL);
INSERT INTO `wp_actionscheduler_actions` VALUES (22,'woocommerce_run_product_attribute_lookup_update_callback','complete','2026-12-25 19:19:15','2026-12-26 00:19:15',10,'[57,1]','O:30:\"ActionScheduler_SimpleSchedule\":2:{s:22:\"\0*\0scheduled_timestamp\";i:1798226355;s:41:\"\0ActionScheduler_SimpleSchedule\0timestamp\";i:1798226355;}',2,1,'2026-12-25 19:19:17','2026-12-26 00:19:17',15,NULL,NULL);
INSERT INTO `wp_actionscheduler_actions` VALUES (23,'woocommerce_run_product_attribute_lookup_update_callback','complete','2026-12-25 19:19:15','2026-12-26 00:19:15',10,'[54,2]','O:30:\"ActionScheduler_SimpleSchedule\":2:{s:22:\"\0*\0scheduled_timestamp\";i:1798226355;s:41:\"\0ActionScheduler_SimpleSchedule\0timestamp\";i:1798226355;}',2,1,'2026-12-25 19:19:17','2026-12-26 00:19:17',15,NULL,NULL);
INSERT INTO `wp_actionscheduler_actions` VALUES (24,'woocommerce_run_product_attribute_lookup_update_callback','complete','2026-12-25 19:19:15','2026-12-26 00:19:15',10,'[58,1]','O:30:\"ActionScheduler_SimpleSchedule\":2:{s:22:\"\0*\0scheduled_timestamp\";i:1798226355;s:41:\"\0ActionScheduler_SimpleSchedule\0timestamp\";i:1798226355;}',2,1,'2026-12-25 19:19:17','2026-12-26 00:19:17',15,NULL,NULL);
INSERT INTO `wp_actionscheduler_actions` VALUES (25,'woocommerce_run_product_attribute_lookup_update_callback','complete','2026-12-25 19:19:15','2026-12-26 00:19:15',10,'[59,1]','O:30:\"ActionScheduler_SimpleSchedule\":2:{s:22:\"\0*\0scheduled_timestamp\";i:1798226355;s:41:\"\0ActionScheduler_SimpleSchedule\0timestamp\";i:1798226355;}',2,1,'2026-12-25 19:19:17','2026-12-26 00:19:17',15,NULL,NULL);
INSERT INTO `wp_actionscheduler_actions` VALUES (26,'woocommerce_run_product_attribute_lookup_update_callback','complete','2026-12-25 19:19:15','2026-12-26 00:19:15',10,'[60,1]','O:30:\"ActionScheduler_SimpleSchedule\":2:{s:22:\"\0*\0scheduled_timestamp\";i:1798226355;s:41:\"\0ActionScheduler_SimpleSchedule\0timestamp\";i:1798226355;}',2,1,'2026-12-25 19:19:17','2026-12-26 00:19:17',15,NULL,NULL);
INSERT INTO `wp_actionscheduler_actions` VALUES (27,'woocommerce_delete_legacy_report_transients','complete','2026-12-25 19:30:10','2026-12-26 00:30:10',10,'[104,false]','O:30:\"ActionScheduler_SimpleSchedule\":2:{s:22:\"\0*\0scheduled_timestamp\";i:1798227010;s:41:\"\0ActionScheduler_SimpleSchedule\0timestamp\";i:1798227010;}',5,1,'2026-12-25 19:30:38','2026-12-26 00:30:38',27,NULL,NULL);
INSERT INTO `wp_actionscheduler_actions` VALUES (28,'wc_schedule_pending_batch_processes','complete','2026-12-25 19:29:11','2026-12-26 00:29:11',10,'[]','O:30:\"ActionScheduler_SimpleSchedule\":2:{s:22:\"\0*\0scheduled_timestamp\";i:1798226951;s:41:\"\0ActionScheduler_SimpleSchedule\0timestamp\";i:1798226951;}',6,1,'2026-12-25 19:29:31','2026-12-26 00:29:31',24,NULL,NULL);
INSERT INTO `wp_actionscheduler_actions` VALUES (29,'wc_run_batch_process','complete','2026-12-25 19:29:31','2026-12-26 00:29:31',10,'[\"Automattic\\\\WooCommerce\\\\Internal\\\\Logging\\\\OrderLogsDeletionProcessor\"]','O:30:\"ActionScheduler_SimpleSchedule\":2:{s:22:\"\0*\0scheduled_timestamp\";i:1798226971;s:41:\"\0ActionScheduler_SimpleSchedule\0timestamp\";i:1798226971;}',7,1,'2026-12-25 19:29:31','2026-12-26 00:29:31',25,NULL,NULL);
INSERT INTO `wp_actionscheduler_actions` VALUES (30,'woocommerce_delete_legacy_report_transients','complete','2026-12-25 20:03:36','2026-12-26 01:03:36',10,'[107,false]','O:30:\"ActionScheduler_SimpleSchedule\":2:{s:22:\"\0*\0scheduled_timestamp\";i:1798229016;s:41:\"\0ActionScheduler_SimpleSchedule\0timestamp\";i:1798229016;}',5,1,'2026-12-25 20:04:29','2026-12-26 01:04:29',40,NULL,NULL);
INSERT INTO `wp_actionscheduler_actions` VALUES (31,'wc_schedule_pending_batch_processes','complete','2026-12-25 20:02:36','2026-12-26 01:02:36',10,'[]','O:30:\"ActionScheduler_SimpleSchedule\":2:{s:22:\"\0*\0scheduled_timestamp\";i:1798228956;s:41:\"\0ActionScheduler_SimpleSchedule\0timestamp\";i:1798228956;}',6,1,'2026-12-25 20:04:29','2026-12-26 01:04:29',40,NULL,NULL);
INSERT INTO `wp_actionscheduler_actions` VALUES (32,'wc_run_batch_process','complete','2026-12-25 20:04:29','2026-12-26 01:04:29',10,'[\"Automattic\\\\WooCommerce\\\\Internal\\\\Logging\\\\OrderLogsDeletionProcessor\"]','O:30:\"ActionScheduler_SimpleSchedule\":2:{s:22:\"\0*\0scheduled_timestamp\";i:1798229069;s:41:\"\0ActionScheduler_SimpleSchedule\0timestamp\";i:1798229069;}',7,1,'2026-12-25 20:04:29','2026-12-26 01:04:29',41,NULL,NULL);
INSERT INTO `wp_actionscheduler_actions` VALUES (33,'woocommerce_delete_legacy_report_transients','pending','2026-12-25 20:55:55','2026-12-26 01:55:55',10,'[107,false]','O:30:\"ActionScheduler_SimpleSchedule\":2:{s:22:\"\0*\0scheduled_timestamp\";i:1798232155;s:41:\"\0ActionScheduler_SimpleSchedule\0timestamp\";i:1798232155;}',5,0,'0000-00-00 00:00:00','0000-00-00 00:00:00',0,NULL,NULL);
/*!40000 ALTER TABLE `wp_actionscheduler_actions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `wp_actionscheduler_claims`
--

LOCK TABLES `wp_actionscheduler_claims` WRITE;
/*!40000 ALTER TABLE `wp_actionscheduler_claims` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_actionscheduler_claims` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `wp_actionscheduler_groups`
--

LOCK TABLES `wp_actionscheduler_groups` WRITE;
/*!40000 ALTER TABLE `wp_actionscheduler_groups` DISABLE KEYS */;
INSERT INTO `wp_actionscheduler_groups` VALUES (1,'ActionScheduler');
INSERT INTO `wp_actionscheduler_groups` VALUES (2,'woocommerce-db-updates');
INSERT INTO `wp_actionscheduler_groups` VALUES (3,'action-scheduler-migration');
INSERT INTO `wp_actionscheduler_groups` VALUES (4,'wc-admin-data');
INSERT INTO `wp_actionscheduler_groups` VALUES (5,'woocommerce');
INSERT INTO `wp_actionscheduler_groups` VALUES (6,'wc_batch_processes');
INSERT INTO `wp_actionscheduler_groups` VALUES (7,'');
/*!40000 ALTER TABLE `wp_actionscheduler_groups` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `wp_commentmeta`
--

LOCK TABLES `wp_commentmeta` WRITE;
/*!40000 ALTER TABLE `wp_commentmeta` DISABLE KEYS */;
INSERT INTO `wp_commentmeta` VALUES (1,2,'note_group','product_stock');
INSERT INTO `wp_commentmeta` VALUES (2,3,'note_group','product_stock');
INSERT INTO `wp_commentmeta` VALUES (3,4,'note_group','order_update');
INSERT INTO `wp_commentmeta` VALUES (4,5,'note_group','email_notification');
INSERT INTO `wp_commentmeta` VALUES (5,6,'note_group','email_notification');
/*!40000 ALTER TABLE `wp_commentmeta` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `wp_comments`
--

LOCK TABLES `wp_comments` WRITE;
/*!40000 ALTER TABLE `wp_comments` DISABLE KEYS */;
INSERT INTO `wp_comments` VALUES (2,104,'WooCommerce','','','','2026-12-26 00:29:11','2026-12-25 19:29:11','Stock hold of 60 minutes applied to: <br>- Car Shampoo – Exterior - 1 Litre (SD-SHM-1000)<span class=\"description\"></span> &times; 2<br>- Glass Cleanser (SD-GLS-500) &times; 1',0,'1','WooCommerce','order_note',0,0);
INSERT INTO `wp_comments` VALUES (3,104,'WooCommerce','','','','2026-12-26 00:29:11','2026-12-25 19:29:11','Stock levels reduced: Car Shampoo – Exterior - 1 Litre (40&rarr;38), Glass Cleanser (50&rarr;49)',0,'1','WooCommerce','order_note',0,0);
INSERT INTO `wp_comments` VALUES (4,104,'WooCommerce','','','','2026-12-26 00:29:11','2026-12-25 19:29:11','Payment to be made upon delivery. Order status changed from Pending payment to Processing.',0,'1','WooCommerce','order_note',0,0);
INSERT INTO `wp_comments` VALUES (5,104,'WooCommerce','','','','2026-12-26 00:29:11','2026-12-25 19:29:11','Email \"New order\" sent.',0,'1','WooCommerce','order_note',0,0);
INSERT INTO `wp_comments` VALUES (6,104,'WooCommerce','','','','2026-12-26 00:29:11','2026-12-25 19:29:11','Email \"Processing order\" sent.',0,'1','WooCommerce','order_note',0,0);
/*!40000 ALTER TABLE `wp_comments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `wp_kb_design_tokens`
--

LOCK TABLES `wp_kb_design_tokens` WRITE;
/*!40000 ALTER TABLE `wp_kb_design_tokens` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_kb_design_tokens` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `wp_kb_design_tokens_history`
--

LOCK TABLES `wp_kb_design_tokens_history` WRITE;
/*!40000 ALTER TABLE `wp_kb_design_tokens_history` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_kb_design_tokens_history` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `wp_kb_optimizer`
--

LOCK TABLES `wp_kb_optimizer` WRITE;
/*!40000 ALTER TABLE `wp_kb_optimizer` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_kb_optimizer` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `wp_kb_optimizer_viewport_hashes`
--

LOCK TABLES `wp_kb_optimizer_viewport_hashes` WRITE;
/*!40000 ALTER TABLE `wp_kb_optimizer_viewport_hashes` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_kb_optimizer_viewport_hashes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `wp_links`
--

LOCK TABLES `wp_links` WRITE;
/*!40000 ALTER TABLE `wp_links` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_links` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `wp_options`
--

LOCK TABLES `wp_options` WRITE;
/*!40000 ALTER TABLE `wp_options` DISABLE KEYS */;
INSERT INTO `wp_options` VALUES (1,'cron','a:22:{i:1798232122;a:1:{s:26:\"action_scheduler_run_queue\";a:1:{s:32:\"0d04ed39571b55704c122d726248bbac\";a:3:{s:8:\"schedule\";s:12:\"every_minute\";s:4:\"args\";a:1:{i:0;s:7:\"WP Cron\";}s:8:\"interval\";i:60;}}}i:1798232340;a:1:{s:16:\"wp_update_themes\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:10:\"twicedaily\";s:4:\"args\";a:0:{}s:8:\"interval\";i:43200;}}}i:1798232341;a:1:{s:34:\"wp_privacy_delete_old_export_files\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:6:\"hourly\";s:4:\"args\";a:0:{}s:8:\"interval\";i:3600;}}}i:1798232510;a:2:{s:20:\"jetpack_clean_nonces\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:6:\"hourly\";s:4:\"args\";a:0:{}s:8:\"interval\";i:3600;}}s:33:\"wc_admin_process_orders_milestone\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:6:\"hourly\";s:4:\"args\";a:0:{}s:8:\"interval\";i:3600;}}}i:1798232528;a:1:{s:29:\"wc_admin_unsnooze_admin_notes\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:6:\"hourly\";s:4:\"args\";a:0:{}s:8:\"interval\";i:3600;}}}i:1798232699;a:1:{s:21:\"wordfence_ls_ntp_cron\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:6:\"hourly\";s:4:\"args\";a:0:{}s:8:\"interval\";i:3600;}}}i:1798232705;a:1:{s:21:\"wordfence_hourly_cron\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:6:\"hourly\";s:4:\"args\";a:0:{}s:8:\"interval\";i:3600;}}}i:1798243200;a:2:{s:35:\"rank_math/redirection/clean_trashed\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:5:\"daily\";s:4:\"args\";a:0:{}s:8:\"interval\";i:86400;}}s:30:\"rank_math/links/internal_links\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:5:\"daily\";s:4:\"args\";a:0:{}s:8:\"interval\";i:86400;}}}i:1798244407;a:1:{s:35:\"rank_math/content-ai/update_prompts\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:5:\"daily\";s:4:\"args\";a:0:{}s:8:\"interval\";i:86400;}}}i:1798268356;a:1:{s:21:\"wp_update_user_counts\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:10:\"twicedaily\";s:4:\"args\";a:0:{}s:8:\"interval\";i:43200;}}}i:1798270782;a:1:{s:45:\"woocommerce_marketplace_cron_fetch_promotions\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:10:\"twicedaily\";s:4:\"args\";a:0:{}s:8:\"interval\";i:43200;}}}i:1798271940;a:1:{s:16:\"wp_version_check\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:10:\"twicedaily\";s:4:\"args\";a:0:{}s:8:\"interval\";i:43200;}}}i:1798273740;a:1:{s:17:\"wp_update_plugins\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:10:\"twicedaily\";s:4:\"args\";a:0:{}s:8:\"interval\";i:43200;}}}i:1798311541;a:3:{s:30:\"wp_site_health_scheduled_check\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:6:\"weekly\";s:4:\"args\";a:0:{}s:8:\"interval\";i:604800;}}s:32:\"recovery_mode_clean_expired_keys\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:5:\"daily\";s:4:\"args\";a:0:{}s:8:\"interval\";i:86400;}}s:41:\"wp_privacy_personal_data_cleanup_requests\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:5:\"daily\";s:4:\"args\";a:0:{}s:8:\"interval\";i:86400;}}}i:1798311556;a:2:{s:19:\"wp_scheduled_delete\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:5:\"daily\";s:4:\"args\";a:0:{}s:8:\"interval\";i:86400;}}s:25:\"delete_expired_transients\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:5:\"daily\";s:4:\"args\";a:0:{}s:8:\"interval\";i:86400;}}}i:1798311710;a:1:{s:20:\"jetpack_v2_heartbeat\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:5:\"daily\";s:4:\"args\";a:0:{}s:8:\"interval\";i:86400;}}}i:1798311905;a:1:{s:20:\"wordfence_daily_cron\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:5:\"daily\";s:4:\"args\";a:0:{}s:8:\"interval\";i:86400;}}}i:1798314019;a:1:{s:30:\"wp_scheduled_auto_draft_delete\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:5:\"daily\";s:4:\"args\";a:0:{}s:8:\"interval\";i:86400;}}}i:1798455600;a:1:{s:31:\"wordfence_email_activity_report\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:2:{s:8:\"schedule\";b:0;s:4:\"args\";a:0:{}}}}i:1798829964;a:1:{s:30:\"wp_delete_temp_updater_backups\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:6:\"weekly\";s:4:\"args\";a:0:{}s:8:\"interval\";i:604800;}}}i:1800817309;a:1:{s:27:\"delete_block_library_folder\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:7:\"monthly\";s:4:\"args\";a:0:{}s:8:\"interval\";i:2592000;}}}s:7:\"version\";i:2;}','on');
INSERT INTO `wp_options` VALUES (2,'siteurl','http://localhost/shinedrive','on');
INSERT INTO `wp_options` VALUES (3,'home','http://localhost/shinedrive','on');
INSERT INTO `wp_options` VALUES (4,'blogname','ShineDrive','on');
INSERT INTO `wp_options` VALUES (5,'blogdescription','Clean car. Zero hassle.','on');
INSERT INTO `wp_options` VALUES (6,'users_can_register','0','on');
INSERT INTO `wp_options` VALUES (7,'admin_email','admin@shinedrive.local','on');
INSERT INTO `wp_options` VALUES (8,'start_of_week','1','on');
INSERT INTO `wp_options` VALUES (9,'use_balanceTags','0','on');
INSERT INTO `wp_options` VALUES (10,'use_smilies','1','on');
INSERT INTO `wp_options` VALUES (11,'require_name_email','1','on');
INSERT INTO `wp_options` VALUES (12,'comments_notify','1','on');
INSERT INTO `wp_options` VALUES (13,'posts_per_rss','10','on');
INSERT INTO `wp_options` VALUES (14,'rss_use_excerpt','0','on');
INSERT INTO `wp_options` VALUES (15,'mailserver_url','mail.example.com','on');
INSERT INTO `wp_options` VALUES (16,'mailserver_login','login@example.com','on');
INSERT INTO `wp_options` VALUES (17,'mailserver_pass','','on');
INSERT INTO `wp_options` VALUES (18,'mailserver_port','110','on');
INSERT INTO `wp_options` VALUES (19,'default_category','1','on');
INSERT INTO `wp_options` VALUES (20,'default_comment_status','closed','on');
INSERT INTO `wp_options` VALUES (21,'default_ping_status','closed','on');
INSERT INTO `wp_options` VALUES (22,'default_pingback_flag','1','on');
INSERT INTO `wp_options` VALUES (23,'posts_per_page','10','on');
INSERT INTO `wp_options` VALUES (24,'date_format','j F Y','on');
INSERT INTO `wp_options` VALUES (25,'time_format','g:i a','on');
INSERT INTO `wp_options` VALUES (26,'links_updated_date_format','F j, Y g:i a','on');
INSERT INTO `wp_options` VALUES (27,'comment_moderation','0','on');
INSERT INTO `wp_options` VALUES (28,'moderation_notify','1','on');
INSERT INTO `wp_options` VALUES (29,'permalink_structure','/C:/Program%20Files/Git/%postname%/','on');
INSERT INTO `wp_options` VALUES (30,'rewrite_rules','a:233:{s:24:\"^wc-auth/v([1]{1})/(.*)?\";s:63:\"index.php?wc-auth-version=$matches[1]&wc-auth-route=$matches[2]\";s:21:\"^wc/file/transient/?$\";s:33:\"index.php?wc-transient-file-name=\";s:24:\"^wc/file/transient/(.+)$\";s:44:\"index.php?wc-transient-file-name=$matches[1]\";s:22:\"^wc-api/v([1-3]{1})/?$\";s:51:\"index.php?wc-api-version=$matches[1]&wc-api-route=/\";s:24:\"^wc-api/v([1-3]{1})(.*)?\";s:61:\"index.php?wc-api-version=$matches[1]&wc-api-route=$matches[2]\";s:20:\"^\\.well-known/ucp/?$\";s:28:\"index.php?wc_ucp_discovery=1\";s:19:\"sitemap_index\\.xml$\";s:19:\"index.php?sitemap=1\";s:31:\"([^/]+?)-sitemap([0-9]+)?\\.xml$\";s:51:\"index.php?sitemap=$matches[1]&sitemap_n=$matches[2]\";s:24:\"([a-z]+)?-?sitemap\\.xsl$\";s:25:\"index.php?xsl=$matches[1]\";s:7:\"shop/?$\";s:27:\"index.php?post_type=product\";s:37:\"shop/feed/(feed|rdf|rss|rss2|atom)/?$\";s:44:\"index.php?post_type=product&feed=$matches[1]\";s:32:\"shop/(feed|rdf|rss|rss2|atom)/?$\";s:44:\"index.php?post_type=product&feed=$matches[1]\";s:24:\"shop/page/([0-9]{1,})/?$\";s:45:\"index.php?post_type=product&paged=$matches[1]\";s:11:\"^wp-json/?$\";s:22:\"index.php?rest_route=/\";s:14:\"^wp-json/(.*)?\";s:33:\"index.php?rest_route=/$matches[1]\";s:21:\"^index.php/wp-json/?$\";s:22:\"index.php?rest_route=/\";s:24:\"^index.php/wp-json/(.*)?\";s:33:\"index.php?rest_route=/$matches[1]\";s:17:\"^wp-sitemap\\.xml$\";s:23:\"index.php?sitemap=index\";s:48:\"^wp-sitemap-([a-z]+?)-([a-z\\d_-]+?)-(\\d+?)\\.xml$\";s:75:\"index.php?sitemap=$matches[1]&sitemap-subtype=$matches[2]&paged=$matches[3]\";s:34:\"^wp-sitemap-([a-z]+?)-(\\d+?)\\.xml$\";s:47:\"index.php?sitemap=$matches[1]&paged=$matches[2]\";s:15:\"^checkout-link$\";s:28:\"index.php?checkout-link=true\";s:57:\"C:/Programcategory/(.+?)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:52:\"index.php?category_name=$matches[1]&feed=$matches[2]\";s:52:\"C:/Programcategory/(.+?)/(feed|rdf|rss|rss2|atom)/?$\";s:52:\"index.php?category_name=$matches[1]&feed=$matches[2]\";s:33:\"C:/Programcategory/(.+?)/embed/?$\";s:46:\"index.php?category_name=$matches[1]&embed=true\";s:45:\"C:/Programcategory/(.+?)/page/?([0-9]{1,})/?$\";s:53:\"index.php?category_name=$matches[1]&paged=$matches[2]\";s:53:\"C:/Programcategory/(.+?)/wc/file/transient(/(.*))?/?$\";s:65:\"index.php?category_name=$matches[1]&wc/file/transient=$matches[3]\";s:42:\"C:/Programcategory/(.+?)/wc-api(/(.*))?/?$\";s:54:\"index.php?category_name=$matches[1]&wc-api=$matches[3]\";s:27:\"C:/Programcategory/(.+?)/?$\";s:35:\"index.php?category_name=$matches[1]\";s:54:\"C:/Programtag/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:42:\"index.php?tag=$matches[1]&feed=$matches[2]\";s:49:\"C:/Programtag/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:42:\"index.php?tag=$matches[1]&feed=$matches[2]\";s:30:\"C:/Programtag/([^/]+)/embed/?$\";s:36:\"index.php?tag=$matches[1]&embed=true\";s:42:\"C:/Programtag/([^/]+)/page/?([0-9]{1,})/?$\";s:43:\"index.php?tag=$matches[1]&paged=$matches[2]\";s:50:\"C:/Programtag/([^/]+)/wc/file/transient(/(.*))?/?$\";s:55:\"index.php?tag=$matches[1]&wc/file/transient=$matches[3]\";s:39:\"C:/Programtag/([^/]+)/wc-api(/(.*))?/?$\";s:44:\"index.php?tag=$matches[1]&wc-api=$matches[3]\";s:24:\"C:/Programtag/([^/]+)/?$\";s:25:\"index.php?tag=$matches[1]\";s:55:\"C:/Programtype/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:50:\"index.php?post_format=$matches[1]&feed=$matches[2]\";s:50:\"C:/Programtype/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:50:\"index.php?post_format=$matches[1]&feed=$matches[2]\";s:31:\"C:/Programtype/([^/]+)/embed/?$\";s:44:\"index.php?post_format=$matches[1]&embed=true\";s:43:\"C:/Programtype/([^/]+)/page/?([0-9]{1,})/?$\";s:51:\"index.php?post_format=$matches[1]&paged=$matches[2]\";s:25:\"C:/Programtype/([^/]+)/?$\";s:33:\"index.php?post_format=$matches[1]\";s:50:\"C:/Programkadence-form/[^/]+/attachment/([^/]+)/?$\";s:32:\"index.php?attachment=$matches[1]\";s:60:\"C:/Programkadence-form/[^/]+/attachment/([^/]+)/trackback/?$\";s:37:\"index.php?attachment=$matches[1]&tb=1\";s:80:\"C:/Programkadence-form/[^/]+/attachment/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:75:\"C:/Programkadence-form/[^/]+/attachment/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:75:\"C:/Programkadence-form/[^/]+/attachment/([^/]+)/comment-page-([0-9]{1,})/?$\";s:50:\"index.php?attachment=$matches[1]&cpage=$matches[2]\";s:56:\"C:/Programkadence-form/[^/]+/attachment/([^/]+)/embed/?$\";s:43:\"index.php?attachment=$matches[1]&embed=true\";s:39:\"C:/Programkadence-form/([^/]+)/embed/?$\";s:45:\"index.php?kadence_form=$matches[1]&embed=true\";s:43:\"C:/Programkadence-form/([^/]+)/trackback/?$\";s:39:\"index.php?kadence_form=$matches[1]&tb=1\";s:51:\"C:/Programkadence-form/([^/]+)/page/?([0-9]{1,})/?$\";s:52:\"index.php?kadence_form=$matches[1]&paged=$matches[2]\";s:58:\"C:/Programkadence-form/([^/]+)/comment-page-([0-9]{1,})/?$\";s:52:\"index.php?kadence_form=$matches[1]&cpage=$matches[2]\";s:59:\"C:/Programkadence-form/([^/]+)/wc/file/transient(/(.*))?/?$\";s:64:\"index.php?kadence_form=$matches[1]&wc/file/transient=$matches[3]\";s:48:\"C:/Programkadence-form/([^/]+)/wc-api(/(.*))?/?$\";s:53:\"index.php?kadence_form=$matches[1]&wc-api=$matches[3]\";s:65:\"C:/Programkadence-form/[^/]+/([^/]+)/wc/file/transient(/(.*))?/?$\";s:62:\"index.php?attachment=$matches[1]&wc/file/transient=$matches[3]\";s:76:\"C:/Programkadence-form/[^/]+/attachment/([^/]+)/wc/file/transient(/(.*))?/?$\";s:62:\"index.php?attachment=$matches[1]&wc/file/transient=$matches[3]\";s:54:\"C:/Programkadence-form/[^/]+/([^/]+)/wc-api(/(.*))?/?$\";s:51:\"index.php?attachment=$matches[1]&wc-api=$matches[3]\";s:65:\"C:/Programkadence-form/[^/]+/attachment/([^/]+)/wc-api(/(.*))?/?$\";s:51:\"index.php?attachment=$matches[1]&wc-api=$matches[3]\";s:47:\"C:/Programkadence-form/([^/]+)(?:/([0-9]+))?/?$\";s:51:\"index.php?kadence_form=$matches[1]&page=$matches[2]\";s:39:\"C:/Programkadence-form/[^/]+/([^/]+)/?$\";s:32:\"index.php?attachment=$matches[1]\";s:49:\"C:/Programkadence-form/[^/]+/([^/]+)/trackback/?$\";s:37:\"index.php?attachment=$matches[1]&tb=1\";s:69:\"C:/Programkadence-form/[^/]+/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:64:\"C:/Programkadence-form/[^/]+/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:64:\"C:/Programkadence-form/[^/]+/([^/]+)/comment-page-([0-9]{1,})/?$\";s:50:\"index.php?attachment=$matches[1]&cpage=$matches[2]\";s:45:\"C:/Programkadence-form/[^/]+/([^/]+)/embed/?$\";s:43:\"index.php?attachment=$matches[1]&embed=true\";s:44:\"brand/(.+?)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:52:\"index.php?product_brand=$matches[1]&feed=$matches[2]\";s:39:\"brand/(.+?)/(feed|rdf|rss|rss2|atom)/?$\";s:52:\"index.php?product_brand=$matches[1]&feed=$matches[2]\";s:20:\"brand/(.+?)/embed/?$\";s:46:\"index.php?product_brand=$matches[1]&embed=true\";s:32:\"brand/(.+?)/page/?([0-9]{1,})/?$\";s:53:\"index.php?product_brand=$matches[1]&paged=$matches[2]\";s:14:\"brand/(.+?)/?$\";s:35:\"index.php?product_brand=$matches[1]\";s:55:\"product-category/(.+?)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:50:\"index.php?product_cat=$matches[1]&feed=$matches[2]\";s:50:\"product-category/(.+?)/(feed|rdf|rss|rss2|atom)/?$\";s:50:\"index.php?product_cat=$matches[1]&feed=$matches[2]\";s:31:\"product-category/(.+?)/embed/?$\";s:44:\"index.php?product_cat=$matches[1]&embed=true\";s:43:\"product-category/(.+?)/page/?([0-9]{1,})/?$\";s:51:\"index.php?product_cat=$matches[1]&paged=$matches[2]\";s:25:\"product-category/(.+?)/?$\";s:33:\"index.php?product_cat=$matches[1]\";s:52:\"product-tag/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:50:\"index.php?product_tag=$matches[1]&feed=$matches[2]\";s:47:\"product-tag/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:50:\"index.php?product_tag=$matches[1]&feed=$matches[2]\";s:28:\"product-tag/([^/]+)/embed/?$\";s:44:\"index.php?product_tag=$matches[1]&embed=true\";s:40:\"product-tag/([^/]+)/page/?([0-9]{1,})/?$\";s:51:\"index.php?product_tag=$matches[1]&paged=$matches[2]\";s:22:\"product-tag/([^/]+)/?$\";s:33:\"index.php?product_tag=$matches[1]\";s:35:\"product/[^/]+/attachment/([^/]+)/?$\";s:32:\"index.php?attachment=$matches[1]\";s:45:\"product/[^/]+/attachment/([^/]+)/trackback/?$\";s:37:\"index.php?attachment=$matches[1]&tb=1\";s:65:\"product/[^/]+/attachment/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:60:\"product/[^/]+/attachment/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:60:\"product/[^/]+/attachment/([^/]+)/comment-page-([0-9]{1,})/?$\";s:50:\"index.php?attachment=$matches[1]&cpage=$matches[2]\";s:41:\"product/[^/]+/attachment/([^/]+)/embed/?$\";s:43:\"index.php?attachment=$matches[1]&embed=true\";s:24:\"product/([^/]+)/embed/?$\";s:40:\"index.php?product=$matches[1]&embed=true\";s:28:\"product/([^/]+)/trackback/?$\";s:34:\"index.php?product=$matches[1]&tb=1\";s:48:\"product/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:46:\"index.php?product=$matches[1]&feed=$matches[2]\";s:43:\"product/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:46:\"index.php?product=$matches[1]&feed=$matches[2]\";s:36:\"product/([^/]+)/page/?([0-9]{1,})/?$\";s:47:\"index.php?product=$matches[1]&paged=$matches[2]\";s:43:\"product/([^/]+)/comment-page-([0-9]{1,})/?$\";s:47:\"index.php?product=$matches[1]&cpage=$matches[2]\";s:44:\"product/([^/]+)/wc/file/transient(/(.*))?/?$\";s:59:\"index.php?product=$matches[1]&wc/file/transient=$matches[3]\";s:33:\"product/([^/]+)/wc-api(/(.*))?/?$\";s:48:\"index.php?product=$matches[1]&wc-api=$matches[3]\";s:50:\"product/[^/]+/([^/]+)/wc/file/transient(/(.*))?/?$\";s:62:\"index.php?attachment=$matches[1]&wc/file/transient=$matches[3]\";s:61:\"product/[^/]+/attachment/([^/]+)/wc/file/transient(/(.*))?/?$\";s:62:\"index.php?attachment=$matches[1]&wc/file/transient=$matches[3]\";s:39:\"product/[^/]+/([^/]+)/wc-api(/(.*))?/?$\";s:51:\"index.php?attachment=$matches[1]&wc-api=$matches[3]\";s:50:\"product/[^/]+/attachment/([^/]+)/wc-api(/(.*))?/?$\";s:51:\"index.php?attachment=$matches[1]&wc-api=$matches[3]\";s:32:\"product/([^/]+)(?:/([0-9]+))?/?$\";s:46:\"index.php?product=$matches[1]&page=$matches[2]\";s:24:\"product/[^/]+/([^/]+)/?$\";s:32:\"index.php?attachment=$matches[1]\";s:34:\"product/[^/]+/([^/]+)/trackback/?$\";s:37:\"index.php?attachment=$matches[1]&tb=1\";s:54:\"product/[^/]+/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:49:\"product/[^/]+/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:49:\"product/[^/]+/([^/]+)/comment-page-([0-9]{1,})/?$\";s:50:\"index.php?attachment=$matches[1]&cpage=$matches[2]\";s:30:\"product/[^/]+/([^/]+)/embed/?$\";s:43:\"index.php?attachment=$matches[1]&embed=true\";s:48:\".*wp-(atom|rdf|rss|rss2|feed|commentsrss2)\\.php$\";s:18:\"index.php?feed=old\";s:20:\".*wp-app\\.php(/.*)?$\";s:19:\"index.php?error=403\";s:18:\".*wp-register.php$\";s:23:\"index.php?register=true\";s:9:\"random/?$\";s:18:\"index.php?random=1\";s:24:\"random/author/([^/]+)/?$\";s:42:\"index.php?author_name=$matches[1]&random=1\";s:24:\"random/category/(.+?)/?$\";s:44:\"index.php?category_name=$matches[1]&random=1\";s:21:\"random/tag/([^/]+)/?$\";s:34:\"index.php?tag=$matches[1]&random=1\";s:22:\"random/type/([^/]+)/?$\";s:42:\"index.php?post_format=$matches[1]&random=1\";s:21:\"random/brand/(.+?)/?$\";s:44:\"index.php?product_brand=$matches[1]&random=1\";s:32:\"random/product-category/(.+?)/?$\";s:42:\"index.php?product_cat=$matches[1]&random=1\";s:29:\"random/product-tag/([^/]+)/?$\";s:42:\"index.php?product_tag=$matches[1]&random=1\";s:14:\"random/shop/?$\";s:36:\"index.php?post_type=product&random=1\";s:32:\"feed/(feed|rdf|rss|rss2|atom)/?$\";s:27:\"index.php?&feed=$matches[1]\";s:27:\"(feed|rdf|rss|rss2|atom)/?$\";s:27:\"index.php?&feed=$matches[1]\";s:8:\"embed/?$\";s:21:\"index.php?&embed=true\";s:20:\"page/?([0-9]{1,})/?$\";s:28:\"index.php?&paged=$matches[1]\";s:27:\"comment-page-([0-9]{1,})/?$\";s:39:\"index.php?&page_id=62&cpage=$matches[1]\";s:28:\"wc/file/transient(/(.*))?/?$\";s:40:\"index.php?&wc/file/transient=$matches[2]\";s:17:\"wc-api(/(.*))?/?$\";s:29:\"index.php?&wc-api=$matches[2]\";s:41:\"comments/feed/(feed|rdf|rss|rss2|atom)/?$\";s:42:\"index.php?&feed=$matches[1]&withcomments=1\";s:36:\"comments/(feed|rdf|rss|rss2|atom)/?$\";s:42:\"index.php?&feed=$matches[1]&withcomments=1\";s:17:\"comments/embed/?$\";s:21:\"index.php?&embed=true\";s:37:\"comments/wc/file/transient(/(.*))?/?$\";s:40:\"index.php?&wc/file/transient=$matches[2]\";s:26:\"comments/wc-api(/(.*))?/?$\";s:29:\"index.php?&wc-api=$matches[2]\";s:44:\"search/(.+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:40:\"index.php?s=$matches[1]&feed=$matches[2]\";s:39:\"search/(.+)/(feed|rdf|rss|rss2|atom)/?$\";s:40:\"index.php?s=$matches[1]&feed=$matches[2]\";s:20:\"search/(.+)/embed/?$\";s:34:\"index.php?s=$matches[1]&embed=true\";s:32:\"search/(.+)/page/?([0-9]{1,})/?$\";s:41:\"index.php?s=$matches[1]&paged=$matches[2]\";s:40:\"search/(.+)/wc/file/transient(/(.*))?/?$\";s:53:\"index.php?s=$matches[1]&wc/file/transient=$matches[3]\";s:29:\"search/(.+)/wc-api(/(.*))?/?$\";s:42:\"index.php?s=$matches[1]&wc-api=$matches[3]\";s:14:\"search/(.+)/?$\";s:23:\"index.php?s=$matches[1]\";s:47:\"author/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:50:\"index.php?author_name=$matches[1]&feed=$matches[2]\";s:42:\"author/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:50:\"index.php?author_name=$matches[1]&feed=$matches[2]\";s:23:\"author/([^/]+)/embed/?$\";s:44:\"index.php?author_name=$matches[1]&embed=true\";s:35:\"author/([^/]+)/page/?([0-9]{1,})/?$\";s:51:\"index.php?author_name=$matches[1]&paged=$matches[2]\";s:43:\"author/([^/]+)/wc/file/transient(/(.*))?/?$\";s:63:\"index.php?author_name=$matches[1]&wc/file/transient=$matches[3]\";s:32:\"author/([^/]+)/wc-api(/(.*))?/?$\";s:52:\"index.php?author_name=$matches[1]&wc-api=$matches[3]\";s:17:\"author/([^/]+)/?$\";s:33:\"index.php?author_name=$matches[1]\";s:79:\"C:/Program([0-9]{4})/([0-9]{1,2})/([0-9]{1,2})/feed/(feed|rdf|rss|rss2|atom)/?$\";s:80:\"index.php?year=$matches[1]&monthnum=$matches[2]&day=$matches[3]&feed=$matches[4]\";s:74:\"C:/Program([0-9]{4})/([0-9]{1,2})/([0-9]{1,2})/(feed|rdf|rss|rss2|atom)/?$\";s:80:\"index.php?year=$matches[1]&monthnum=$matches[2]&day=$matches[3]&feed=$matches[4]\";s:55:\"C:/Program([0-9]{4})/([0-9]{1,2})/([0-9]{1,2})/embed/?$\";s:74:\"index.php?year=$matches[1]&monthnum=$matches[2]&day=$matches[3]&embed=true\";s:67:\"C:/Program([0-9]{4})/([0-9]{1,2})/([0-9]{1,2})/page/?([0-9]{1,})/?$\";s:81:\"index.php?year=$matches[1]&monthnum=$matches[2]&day=$matches[3]&paged=$matches[4]\";s:75:\"C:/Program([0-9]{4})/([0-9]{1,2})/([0-9]{1,2})/wc/file/transient(/(.*))?/?$\";s:93:\"index.php?year=$matches[1]&monthnum=$matches[2]&day=$matches[3]&wc/file/transient=$matches[5]\";s:64:\"C:/Program([0-9]{4})/([0-9]{1,2})/([0-9]{1,2})/wc-api(/(.*))?/?$\";s:82:\"index.php?year=$matches[1]&monthnum=$matches[2]&day=$matches[3]&wc-api=$matches[5]\";s:49:\"C:/Program([0-9]{4})/([0-9]{1,2})/([0-9]{1,2})/?$\";s:63:\"index.php?year=$matches[1]&monthnum=$matches[2]&day=$matches[3]\";s:66:\"C:/Program([0-9]{4})/([0-9]{1,2})/feed/(feed|rdf|rss|rss2|atom)/?$\";s:64:\"index.php?year=$matches[1]&monthnum=$matches[2]&feed=$matches[3]\";s:61:\"C:/Program([0-9]{4})/([0-9]{1,2})/(feed|rdf|rss|rss2|atom)/?$\";s:64:\"index.php?year=$matches[1]&monthnum=$matches[2]&feed=$matches[3]\";s:42:\"C:/Program([0-9]{4})/([0-9]{1,2})/embed/?$\";s:58:\"index.php?year=$matches[1]&monthnum=$matches[2]&embed=true\";s:54:\"C:/Program([0-9]{4})/([0-9]{1,2})/page/?([0-9]{1,})/?$\";s:65:\"index.php?year=$matches[1]&monthnum=$matches[2]&paged=$matches[3]\";s:62:\"C:/Program([0-9]{4})/([0-9]{1,2})/wc/file/transient(/(.*))?/?$\";s:77:\"index.php?year=$matches[1]&monthnum=$matches[2]&wc/file/transient=$matches[4]\";s:51:\"C:/Program([0-9]{4})/([0-9]{1,2})/wc-api(/(.*))?/?$\";s:66:\"index.php?year=$matches[1]&monthnum=$matches[2]&wc-api=$matches[4]\";s:36:\"C:/Program([0-9]{4})/([0-9]{1,2})/?$\";s:47:\"index.php?year=$matches[1]&monthnum=$matches[2]\";s:53:\"C:/Program([0-9]{4})/feed/(feed|rdf|rss|rss2|atom)/?$\";s:43:\"index.php?year=$matches[1]&feed=$matches[2]\";s:48:\"C:/Program([0-9]{4})/(feed|rdf|rss|rss2|atom)/?$\";s:43:\"index.php?year=$matches[1]&feed=$matches[2]\";s:29:\"C:/Program([0-9]{4})/embed/?$\";s:37:\"index.php?year=$matches[1]&embed=true\";s:41:\"C:/Program([0-9]{4})/page/?([0-9]{1,})/?$\";s:44:\"index.php?year=$matches[1]&paged=$matches[2]\";s:49:\"C:/Program([0-9]{4})/wc/file/transient(/(.*))?/?$\";s:56:\"index.php?year=$matches[1]&wc/file/transient=$matches[3]\";s:38:\"C:/Program([0-9]{4})/wc-api(/(.*))?/?$\";s:45:\"index.php?year=$matches[1]&wc-api=$matches[3]\";s:23:\"C:/Program([0-9]{4})/?$\";s:26:\"index.php?year=$matches[1]\";s:50:\"C:/Program%20Files/Git/[^/]+/attachment/([^/]+)/?$\";s:32:\"index.php?attachment=$matches[1]\";s:60:\"C:/Program%20Files/Git/[^/]+/attachment/([^/]+)/trackback/?$\";s:37:\"index.php?attachment=$matches[1]&tb=1\";s:80:\"C:/Program%20Files/Git/[^/]+/attachment/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:75:\"C:/Program%20Files/Git/[^/]+/attachment/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:75:\"C:/Program%20Files/Git/[^/]+/attachment/([^/]+)/comment-page-([0-9]{1,})/?$\";s:50:\"index.php?attachment=$matches[1]&cpage=$matches[2]\";s:56:\"C:/Program%20Files/Git/[^/]+/attachment/([^/]+)/embed/?$\";s:43:\"index.php?attachment=$matches[1]&embed=true\";s:39:\"C:/Program%20Files/Git/([^/]+)/embed/?$\";s:46:\"index.php?%20Files/Git/%$matches[1]&embed=true\";s:43:\"C:/Program%20Files/Git/([^/]+)/trackback/?$\";s:40:\"index.php?%20Files/Git/%$matches[1]&tb=1\";s:63:\"C:/Program%20Files/Git/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:52:\"index.php?%20Files/Git/%$matches[1]&feed=$matches[2]\";s:58:\"C:/Program%20Files/Git/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:52:\"index.php?%20Files/Git/%$matches[1]&feed=$matches[2]\";s:51:\"C:/Program%20Files/Git/([^/]+)/page/?([0-9]{1,})/?$\";s:53:\"index.php?%20Files/Git/%$matches[1]&paged=$matches[2]\";s:58:\"C:/Program%20Files/Git/([^/]+)/comment-page-([0-9]{1,})/?$\";s:53:\"index.php?%20Files/Git/%$matches[1]&cpage=$matches[2]\";s:59:\"C:/Program%20Files/Git/([^/]+)/wc/file/transient(/(.*))?/?$\";s:65:\"index.php?%20Files/Git/%$matches[1]&wc/file/transient=$matches[3]\";s:48:\"C:/Program%20Files/Git/([^/]+)/wc-api(/(.*))?/?$\";s:54:\"index.php?%20Files/Git/%$matches[1]&wc-api=$matches[3]\";s:65:\"C:/Program%20Files/Git/[^/]+/([^/]+)/wc/file/transient(/(.*))?/?$\";s:62:\"index.php?attachment=$matches[1]&wc/file/transient=$matches[3]\";s:76:\"C:/Program%20Files/Git/[^/]+/attachment/([^/]+)/wc/file/transient(/(.*))?/?$\";s:62:\"index.php?attachment=$matches[1]&wc/file/transient=$matches[3]\";s:54:\"C:/Program%20Files/Git/[^/]+/([^/]+)/wc-api(/(.*))?/?$\";s:51:\"index.php?attachment=$matches[1]&wc-api=$matches[3]\";s:65:\"C:/Program%20Files/Git/[^/]+/attachment/([^/]+)/wc-api(/(.*))?/?$\";s:51:\"index.php?attachment=$matches[1]&wc-api=$matches[3]\";s:47:\"C:/Program%20Files/Git/([^/]+)(?:/([0-9]+))?/?$\";s:52:\"index.php?%20Files/Git/%$matches[1]&page=$matches[2]\";s:39:\"C:/Program%20Files/Git/[^/]+/([^/]+)/?$\";s:32:\"index.php?attachment=$matches[1]\";s:49:\"C:/Program%20Files/Git/[^/]+/([^/]+)/trackback/?$\";s:37:\"index.php?attachment=$matches[1]&tb=1\";s:69:\"C:/Program%20Files/Git/[^/]+/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:64:\"C:/Program%20Files/Git/[^/]+/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:64:\"C:/Program%20Files/Git/[^/]+/([^/]+)/comment-page-([0-9]{1,})/?$\";s:50:\"index.php?attachment=$matches[1]&cpage=$matches[2]\";s:45:\"C:/Program%20Files/Git/[^/]+/([^/]+)/embed/?$\";s:43:\"index.php?attachment=$matches[1]&embed=true\";s:55:\"C:/Program%20Files/Git/feed/(feed|rdf|rss|rss2|atom)/?$\";s:27:\"index.php?&feed=$matches[1]\";s:50:\"C:/Program%20Files/Git/(feed|rdf|rss|rss2|atom)/?$\";s:27:\"index.php?&feed=$matches[1]\";s:31:\"C:/Program%20Files/Git/embed/?$\";s:21:\"index.php?&embed=true\";s:43:\"C:/Program%20Files/Git/page/?([0-9]{1,})/?$\";s:28:\"index.php?&paged=$matches[1]\";s:50:\"C:/Program%20Files/Git/comment-page-([0-9]{1,})/?$\";s:28:\"index.php?&cpage=$matches[1]\";s:51:\"C:/Program%20Files/Git/wc/file/transient(/(.*))?/?$\";s:40:\"index.php?&wc/file/transient=$matches[2]\";s:40:\"C:/Program%20Files/Git/wc-api(/(.*))?/?$\";s:29:\"index.php?&wc-api=$matches[2]\";s:51:\"C:/Program%20Files/feed/(feed|rdf|rss|rss2|atom)/?$\";s:27:\"index.php?&feed=$matches[1]\";s:46:\"C:/Program%20Files/(feed|rdf|rss|rss2|atom)/?$\";s:27:\"index.php?&feed=$matches[1]\";s:27:\"C:/Program%20Files/embed/?$\";s:21:\"index.php?&embed=true\";s:39:\"C:/Program%20Files/page/?([0-9]{1,})/?$\";s:28:\"index.php?&paged=$matches[1]\";s:46:\"C:/Program%20Files/comment-page-([0-9]{1,})/?$\";s:28:\"index.php?&cpage=$matches[1]\";s:47:\"C:/Program%20Files/wc/file/transient(/(.*))?/?$\";s:40:\"index.php?&wc/file/transient=$matches[2]\";s:36:\"C:/Program%20Files/wc-api(/(.*))?/?$\";s:29:\"index.php?&wc-api=$matches[2]\";s:27:\".?.+?/attachment/([^/]+)/?$\";s:32:\"index.php?attachment=$matches[1]\";s:37:\".?.+?/attachment/([^/]+)/trackback/?$\";s:37:\"index.php?attachment=$matches[1]&tb=1\";s:57:\".?.+?/attachment/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:52:\".?.+?/attachment/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:52:\".?.+?/attachment/([^/]+)/comment-page-([0-9]{1,})/?$\";s:50:\"index.php?attachment=$matches[1]&cpage=$matches[2]\";s:33:\".?.+?/attachment/([^/]+)/embed/?$\";s:43:\"index.php?attachment=$matches[1]&embed=true\";s:16:\"(.?.+?)/embed/?$\";s:41:\"index.php?pagename=$matches[1]&embed=true\";s:20:\"(.?.+?)/trackback/?$\";s:35:\"index.php?pagename=$matches[1]&tb=1\";s:40:\"(.?.+?)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:47:\"index.php?pagename=$matches[1]&feed=$matches[2]\";s:35:\"(.?.+?)/(feed|rdf|rss|rss2|atom)/?$\";s:47:\"index.php?pagename=$matches[1]&feed=$matches[2]\";s:28:\"(.?.+?)/page/?([0-9]{1,})/?$\";s:48:\"index.php?pagename=$matches[1]&paged=$matches[2]\";s:35:\"(.?.+?)/comment-page-([0-9]{1,})/?$\";s:48:\"index.php?pagename=$matches[1]&cpage=$matches[2]\";s:36:\"(.?.+?)/wc/file/transient(/(.*))?/?$\";s:60:\"index.php?pagename=$matches[1]&wc/file/transient=$matches[3]\";s:25:\"(.?.+?)/wc-api(/(.*))?/?$\";s:49:\"index.php?pagename=$matches[1]&wc-api=$matches[3]\";s:28:\"(.?.+?)/order-pay(/(.*))?/?$\";s:52:\"index.php?pagename=$matches[1]&order-pay=$matches[3]\";s:33:\"(.?.+?)/order-received(/(.*))?/?$\";s:57:\"index.php?pagename=$matches[1]&order-received=$matches[3]\";s:25:\"(.?.+?)/orders(/(.*))?/?$\";s:49:\"index.php?pagename=$matches[1]&orders=$matches[3]\";s:29:\"(.?.+?)/view-order(/(.*))?/?$\";s:53:\"index.php?pagename=$matches[1]&view-order=$matches[3]\";s:28:\"(.?.+?)/downloads(/(.*))?/?$\";s:52:\"index.php?pagename=$matches[1]&downloads=$matches[3]\";s:31:\"(.?.+?)/edit-account(/(.*))?/?$\";s:55:\"index.php?pagename=$matches[1]&edit-account=$matches[3]\";s:31:\"(.?.+?)/edit-address(/(.*))?/?$\";s:55:\"index.php?pagename=$matches[1]&edit-address=$matches[3]\";s:34:\"(.?.+?)/payment-methods(/(.*))?/?$\";s:58:\"index.php?pagename=$matches[1]&payment-methods=$matches[3]\";s:32:\"(.?.+?)/lost-password(/(.*))?/?$\";s:56:\"index.php?pagename=$matches[1]&lost-password=$matches[3]\";s:34:\"(.?.+?)/customer-logout(/(.*))?/?$\";s:58:\"index.php?pagename=$matches[1]&customer-logout=$matches[3]\";s:37:\"(.?.+?)/add-payment-method(/(.*))?/?$\";s:61:\"index.php?pagename=$matches[1]&add-payment-method=$matches[3]\";s:40:\"(.?.+?)/delete-payment-method(/(.*))?/?$\";s:64:\"index.php?pagename=$matches[1]&delete-payment-method=$matches[3]\";s:45:\"(.?.+?)/set-default-payment-method(/(.*))?/?$\";s:69:\"index.php?pagename=$matches[1]&set-default-payment-method=$matches[3]\";s:42:\".?.+?/([^/]+)/wc/file/transient(/(.*))?/?$\";s:62:\"index.php?attachment=$matches[1]&wc/file/transient=$matches[3]\";s:53:\".?.+?/attachment/([^/]+)/wc/file/transient(/(.*))?/?$\";s:62:\"index.php?attachment=$matches[1]&wc/file/transient=$matches[3]\";s:31:\".?.+?/([^/]+)/wc-api(/(.*))?/?$\";s:51:\"index.php?attachment=$matches[1]&wc-api=$matches[3]\";s:42:\".?.+?/attachment/([^/]+)/wc-api(/(.*))?/?$\";s:51:\"index.php?attachment=$matches[1]&wc-api=$matches[3]\";s:24:\"(.?.+?)(?:/([0-9]+))?/?$\";s:47:\"index.php?pagename=$matches[1]&page=$matches[2]\";}','on');
INSERT INTO `wp_options` VALUES (31,'hack_file','0','on');
INSERT INTO `wp_options` VALUES (32,'blog_charset','UTF-8','on');
INSERT INTO `wp_options` VALUES (33,'moderation_keys','','off');
INSERT INTO `wp_options` VALUES (34,'active_plugins','a:8:{i:0;s:44:\"click-to-chat-for-whatsapp/click-to-chat.php\";i:1;s:36:\"contact-form-7/wp-contact-form-7.php\";i:2;s:33:\"kadence-blocks/kadence-blocks.php\";i:3;s:30:\"seo-by-rank-math/rank-math.php\";i:4;s:49:\"variation-swatches-woo/variation-swatches-woo.php\";i:5;s:27:\"woocommerce/woocommerce.php\";i:6;s:23:\"wordfence/wordfence.php\";i:7;s:35:\"wp-mail-logging/wp-mail-logging.php\";}','on');
INSERT INTO `wp_options` VALUES (35,'category_base','','on');
INSERT INTO `wp_options` VALUES (36,'ping_sites','https://rpc.pingomatic.com/','on');
INSERT INTO `wp_options` VALUES (37,'comment_max_links','2','on');
INSERT INTO `wp_options` VALUES (38,'gmt_offset','0','on');
INSERT INTO `wp_options` VALUES (39,'default_email_category','1','on');
INSERT INTO `wp_options` VALUES (40,'recently_edited','','off');
INSERT INTO `wp_options` VALUES (41,'template','kadence','on');
INSERT INTO `wp_options` VALUES (42,'stylesheet','kadence','on');
INSERT INTO `wp_options` VALUES (43,'comment_registration','0','on');
INSERT INTO `wp_options` VALUES (44,'html_type','text/html','on');
INSERT INTO `wp_options` VALUES (45,'use_trackback','0','on');
INSERT INTO `wp_options` VALUES (46,'default_role','subscriber','on');
INSERT INTO `wp_options` VALUES (47,'db_version','64486','on');
INSERT INTO `wp_options` VALUES (48,'uploads_use_yearmonth_folders','1','on');
INSERT INTO `wp_options` VALUES (49,'upload_path','','on');
INSERT INTO `wp_options` VALUES (50,'blog_public','1','on');
INSERT INTO `wp_options` VALUES (51,'default_link_category','2','on');
INSERT INTO `wp_options` VALUES (52,'show_on_front','page','on');
INSERT INTO `wp_options` VALUES (53,'tag_base','','on');
INSERT INTO `wp_options` VALUES (54,'show_avatars','1','on');
INSERT INTO `wp_options` VALUES (55,'avatar_rating','G','on');
INSERT INTO `wp_options` VALUES (56,'upload_url_path','','on');
INSERT INTO `wp_options` VALUES (57,'thumbnail_size_w','150','on');
INSERT INTO `wp_options` VALUES (58,'thumbnail_size_h','150','on');
INSERT INTO `wp_options` VALUES (59,'thumbnail_crop','1','on');
INSERT INTO `wp_options` VALUES (60,'medium_size_w','300','on');
INSERT INTO `wp_options` VALUES (61,'medium_size_h','300','on');
INSERT INTO `wp_options` VALUES (62,'avatar_default','mystery','on');
INSERT INTO `wp_options` VALUES (63,'large_size_w','1024','on');
INSERT INTO `wp_options` VALUES (64,'large_size_h','1024','on');
INSERT INTO `wp_options` VALUES (65,'image_default_link_type','none','on');
INSERT INTO `wp_options` VALUES (66,'image_default_size','','on');
INSERT INTO `wp_options` VALUES (67,'image_default_align','','on');
INSERT INTO `wp_options` VALUES (68,'close_comments_for_old_posts','0','on');
INSERT INTO `wp_options` VALUES (69,'close_comments_days_old','14','on');
INSERT INTO `wp_options` VALUES (70,'thread_comments','1','on');
INSERT INTO `wp_options` VALUES (71,'thread_comments_depth','5','on');
INSERT INTO `wp_options` VALUES (72,'page_comments','0','on');
INSERT INTO `wp_options` VALUES (73,'comments_per_page','50','on');
INSERT INTO `wp_options` VALUES (74,'default_comments_page','newest','on');
INSERT INTO `wp_options` VALUES (75,'comment_order','asc','on');
INSERT INTO `wp_options` VALUES (76,'sticky_posts','a:0:{}','on');
INSERT INTO `wp_options` VALUES (77,'widget_categories','a:0:{}','on');
INSERT INTO `wp_options` VALUES (78,'widget_text','a:0:{}','on');
INSERT INTO `wp_options` VALUES (79,'widget_rss','a:0:{}','on');
INSERT INTO `wp_options` VALUES (80,'uninstall_plugins','a:1:{s:44:\"click-to-chat-for-whatsapp/click-to-chat.php\";a:2:{i:0;s:15:\"HT_CTC_Register\";i:1;s:9:\"uninstall\";}}','off');
INSERT INTO `wp_options` VALUES (81,'timezone_string','Asia/Karachi','on');
INSERT INTO `wp_options` VALUES (82,'page_for_posts','72','on');
INSERT INTO `wp_options` VALUES (83,'page_on_front','62','on');
INSERT INTO `wp_options` VALUES (84,'default_post_format','0','on');
INSERT INTO `wp_options` VALUES (85,'link_manager_enabled','0','on');
INSERT INTO `wp_options` VALUES (86,'finished_splitting_shared_terms','1','on');
INSERT INTO `wp_options` VALUES (87,'site_icon','44','on');
INSERT INTO `wp_options` VALUES (88,'medium_large_size_w','768','on');
INSERT INTO `wp_options` VALUES (89,'medium_large_size_h','0','on');
INSERT INTO `wp_options` VALUES (90,'wp_page_for_privacy_policy','68','on');
INSERT INTO `wp_options` VALUES (91,'show_comments_cookies_opt_in','1','on');
INSERT INTO `wp_options` VALUES (92,'admin_email_lifespan','1813777140','on');
INSERT INTO `wp_options` VALUES (93,'disallowed_keys','','off');
INSERT INTO `wp_options` VALUES (94,'comment_previously_approved','1','on');
INSERT INTO `wp_options` VALUES (95,'auto_plugin_theme_update_emails','a:0:{}','off');
INSERT INTO `wp_options` VALUES (96,'auto_update_core_dev','enabled','on');
INSERT INTO `wp_options` VALUES (97,'auto_update_core_minor','enabled','on');
INSERT INTO `wp_options` VALUES (98,'auto_update_core_major','enabled','on');
INSERT INTO `wp_options` VALUES (99,'wp_force_deactivated_plugins','a:0:{}','on');
INSERT INTO `wp_options` VALUES (100,'wp_attachment_pages_enabled','0','on');
INSERT INTO `wp_options` VALUES (101,'wp_notes_notify','1','on');
INSERT INTO `wp_options` VALUES (102,'wp_random_base','','on');
INSERT INTO `wp_options` VALUES (103,'initial_db_version','64486','on');
INSERT INTO `wp_options` VALUES (104,'wp_user_roles','a:7:{s:13:\"administrator\";a:2:{s:4:\"name\";s:13:\"Administrator\";s:12:\"capabilities\";a:138:{s:13:\"switch_themes\";b:1;s:11:\"edit_themes\";b:1;s:16:\"activate_plugins\";b:1;s:12:\"edit_plugins\";b:1;s:10:\"edit_users\";b:1;s:10:\"edit_files\";b:1;s:14:\"manage_options\";b:1;s:17:\"moderate_comments\";b:1;s:17:\"manage_categories\";b:1;s:12:\"manage_links\";b:1;s:12:\"upload_files\";b:1;s:6:\"import\";b:1;s:15:\"unfiltered_html\";b:1;s:10:\"edit_posts\";b:1;s:17:\"edit_others_posts\";b:1;s:20:\"edit_published_posts\";b:1;s:13:\"publish_posts\";b:1;s:10:\"edit_pages\";b:1;s:4:\"read\";b:1;s:8:\"level_10\";b:1;s:7:\"level_9\";b:1;s:7:\"level_8\";b:1;s:7:\"level_7\";b:1;s:7:\"level_6\";b:1;s:7:\"level_5\";b:1;s:7:\"level_4\";b:1;s:7:\"level_3\";b:1;s:7:\"level_2\";b:1;s:7:\"level_1\";b:1;s:7:\"level_0\";b:1;s:17:\"edit_others_pages\";b:1;s:20:\"edit_published_pages\";b:1;s:13:\"publish_pages\";b:1;s:12:\"delete_pages\";b:1;s:19:\"delete_others_pages\";b:1;s:22:\"delete_published_pages\";b:1;s:12:\"delete_posts\";b:1;s:19:\"delete_others_posts\";b:1;s:22:\"delete_published_posts\";b:1;s:20:\"delete_private_posts\";b:1;s:18:\"edit_private_posts\";b:1;s:18:\"read_private_posts\";b:1;s:20:\"delete_private_pages\";b:1;s:18:\"edit_private_pages\";b:1;s:18:\"read_private_pages\";b:1;s:12:\"delete_users\";b:1;s:12:\"create_users\";b:1;s:17:\"unfiltered_upload\";b:1;s:14:\"edit_dashboard\";b:1;s:14:\"update_plugins\";b:1;s:14:\"delete_plugins\";b:1;s:15:\"install_plugins\";b:1;s:13:\"update_themes\";b:1;s:14:\"install_themes\";b:1;s:11:\"update_core\";b:1;s:10:\"list_users\";b:1;s:12:\"remove_users\";b:1;s:13:\"promote_users\";b:1;s:18:\"edit_theme_options\";b:1;s:13:\"delete_themes\";b:1;s:6:\"export\";b:1;s:18:\"manage_woocommerce\";b:1;s:16:\"create_customers\";b:1;s:24:\"view_woocommerce_reports\";b:1;s:12:\"edit_product\";b:1;s:12:\"read_product\";b:1;s:14:\"delete_product\";b:1;s:13:\"edit_products\";b:1;s:20:\"edit_others_products\";b:1;s:16:\"publish_products\";b:1;s:21:\"read_private_products\";b:1;s:15:\"delete_products\";b:1;s:23:\"delete_private_products\";b:1;s:25:\"delete_published_products\";b:1;s:22:\"delete_others_products\";b:1;s:21:\"edit_private_products\";b:1;s:23:\"edit_published_products\";b:1;s:20:\"manage_product_terms\";b:1;s:18:\"edit_product_terms\";b:1;s:20:\"delete_product_terms\";b:1;s:20:\"assign_product_terms\";b:1;s:15:\"edit_shop_order\";b:1;s:15:\"read_shop_order\";b:1;s:17:\"delete_shop_order\";b:1;s:16:\"edit_shop_orders\";b:1;s:23:\"edit_others_shop_orders\";b:1;s:19:\"publish_shop_orders\";b:1;s:24:\"read_private_shop_orders\";b:1;s:18:\"delete_shop_orders\";b:1;s:26:\"delete_private_shop_orders\";b:1;s:28:\"delete_published_shop_orders\";b:1;s:25:\"delete_others_shop_orders\";b:1;s:24:\"edit_private_shop_orders\";b:1;s:26:\"edit_published_shop_orders\";b:1;s:23:\"manage_shop_order_terms\";b:1;s:21:\"edit_shop_order_terms\";b:1;s:23:\"delete_shop_order_terms\";b:1;s:23:\"assign_shop_order_terms\";b:1;s:16:\"edit_shop_coupon\";b:1;s:16:\"read_shop_coupon\";b:1;s:18:\"delete_shop_coupon\";b:1;s:17:\"edit_shop_coupons\";b:1;s:24:\"edit_others_shop_coupons\";b:1;s:20:\"publish_shop_coupons\";b:1;s:25:\"read_private_shop_coupons\";b:1;s:19:\"delete_shop_coupons\";b:1;s:27:\"delete_private_shop_coupons\";b:1;s:29:\"delete_published_shop_coupons\";b:1;s:26:\"delete_others_shop_coupons\";b:1;s:25:\"edit_private_shop_coupons\";b:1;s:27:\"edit_published_shop_coupons\";b:1;s:24:\"manage_shop_coupon_terms\";b:1;s:22:\"edit_shop_coupon_terms\";b:1;s:24:\"delete_shop_coupon_terms\";b:1;s:24:\"assign_shop_coupon_terms\";b:1;s:23:\"rank_math_edit_htaccess\";b:1;s:16:\"rank_math_titles\";b:1;s:17:\"rank_math_general\";b:1;s:17:\"rank_math_sitemap\";b:1;s:21:\"rank_math_404_monitor\";b:1;s:22:\"rank_math_link_builder\";b:1;s:22:\"rank_math_redirections\";b:1;s:22:\"rank_math_role_manager\";b:1;s:19:\"rank_math_analytics\";b:1;s:23:\"rank_math_site_analysis\";b:1;s:25:\"rank_math_onpage_analysis\";b:1;s:24:\"rank_math_onpage_general\";b:1;s:25:\"rank_math_onpage_advanced\";b:1;s:24:\"rank_math_onpage_snippet\";b:1;s:23:\"rank_math_onpage_social\";b:1;s:20:\"rank_math_content_ai\";b:1;s:19:\"rank_math_admin_bar\";b:1;s:23:\"wf2fa_activate_2fa_self\";b:1;s:25:\"wf2fa_activate_2fa_others\";b:1;s:26:\"wfls_manage_passkey_others\";b:1;s:21:\"wf2fa_manage_settings\";b:1;s:24:\"wfls_show_login_security\";b:1;s:24:\"wfls_manage_passkey_self\";b:1;}}s:6:\"editor\";a:2:{s:4:\"name\";s:6:\"Editor\";s:12:\"capabilities\";a:42:{s:17:\"moderate_comments\";b:1;s:17:\"manage_categories\";b:1;s:12:\"manage_links\";b:1;s:12:\"upload_files\";b:1;s:15:\"unfiltered_html\";b:1;s:10:\"edit_posts\";b:1;s:17:\"edit_others_posts\";b:1;s:20:\"edit_published_posts\";b:1;s:13:\"publish_posts\";b:1;s:10:\"edit_pages\";b:1;s:4:\"read\";b:1;s:7:\"level_7\";b:1;s:7:\"level_6\";b:1;s:7:\"level_5\";b:1;s:7:\"level_4\";b:1;s:7:\"level_3\";b:1;s:7:\"level_2\";b:1;s:7:\"level_1\";b:1;s:7:\"level_0\";b:1;s:17:\"edit_others_pages\";b:1;s:20:\"edit_published_pages\";b:1;s:13:\"publish_pages\";b:1;s:12:\"delete_pages\";b:1;s:19:\"delete_others_pages\";b:1;s:22:\"delete_published_pages\";b:1;s:12:\"delete_posts\";b:1;s:19:\"delete_others_posts\";b:1;s:22:\"delete_published_posts\";b:1;s:20:\"delete_private_posts\";b:1;s:18:\"edit_private_posts\";b:1;s:18:\"read_private_posts\";b:1;s:20:\"delete_private_pages\";b:1;s:18:\"edit_private_pages\";b:1;s:18:\"read_private_pages\";b:1;s:23:\"rank_math_site_analysis\";b:1;s:25:\"rank_math_onpage_analysis\";b:1;s:24:\"rank_math_onpage_general\";b:1;s:24:\"rank_math_onpage_snippet\";b:1;s:23:\"rank_math_onpage_social\";b:1;s:24:\"wfls_show_login_security\";b:1;s:23:\"wf2fa_activate_2fa_self\";b:1;s:24:\"wfls_manage_passkey_self\";b:1;}}s:6:\"author\";a:2:{s:4:\"name\";s:6:\"Author\";s:12:\"capabilities\";a:17:{s:12:\"upload_files\";b:1;s:10:\"edit_posts\";b:1;s:20:\"edit_published_posts\";b:1;s:13:\"publish_posts\";b:1;s:4:\"read\";b:1;s:7:\"level_2\";b:1;s:7:\"level_1\";b:1;s:7:\"level_0\";b:1;s:12:\"delete_posts\";b:1;s:22:\"delete_published_posts\";b:1;s:25:\"rank_math_onpage_analysis\";b:1;s:24:\"rank_math_onpage_general\";b:1;s:24:\"rank_math_onpage_snippet\";b:1;s:23:\"rank_math_onpage_social\";b:1;s:24:\"wfls_show_login_security\";b:1;s:23:\"wf2fa_activate_2fa_self\";b:1;s:24:\"wfls_manage_passkey_self\";b:1;}}s:11:\"contributor\";a:2:{s:4:\"name\";s:11:\"Contributor\";s:12:\"capabilities\";a:8:{s:10:\"edit_posts\";b:1;s:4:\"read\";b:1;s:7:\"level_1\";b:1;s:7:\"level_0\";b:1;s:12:\"delete_posts\";b:1;s:24:\"wfls_show_login_security\";b:1;s:23:\"wf2fa_activate_2fa_self\";b:1;s:24:\"wfls_manage_passkey_self\";b:1;}}s:10:\"subscriber\";a:2:{s:4:\"name\";s:10:\"Subscriber\";s:12:\"capabilities\";a:5:{s:4:\"read\";b:1;s:7:\"level_0\";b:1;s:24:\"wfls_show_login_security\";b:1;s:23:\"wf2fa_activate_2fa_self\";b:1;s:24:\"wfls_manage_passkey_self\";b:1;}}s:8:\"customer\";a:2:{s:4:\"name\";s:8:\"Customer\";s:12:\"capabilities\";a:4:{s:4:\"read\";b:1;s:24:\"wfls_show_login_security\";b:1;s:23:\"wf2fa_activate_2fa_self\";b:1;s:24:\"wfls_manage_passkey_self\";b:1;}}s:12:\"shop_manager\";a:2:{s:4:\"name\";s:12:\"Shop manager\";s:12:\"capabilities\";a:96:{s:7:\"level_9\";b:1;s:7:\"level_8\";b:1;s:7:\"level_7\";b:1;s:7:\"level_6\";b:1;s:7:\"level_5\";b:1;s:7:\"level_4\";b:1;s:7:\"level_3\";b:1;s:7:\"level_2\";b:1;s:7:\"level_1\";b:1;s:7:\"level_0\";b:1;s:4:\"read\";b:1;s:18:\"read_private_pages\";b:1;s:18:\"read_private_posts\";b:1;s:10:\"edit_posts\";b:1;s:10:\"edit_pages\";b:1;s:20:\"edit_published_posts\";b:1;s:20:\"edit_published_pages\";b:1;s:18:\"edit_private_pages\";b:1;s:18:\"edit_private_posts\";b:1;s:17:\"edit_others_posts\";b:1;s:17:\"edit_others_pages\";b:1;s:13:\"publish_posts\";b:1;s:13:\"publish_pages\";b:1;s:12:\"delete_posts\";b:1;s:12:\"delete_pages\";b:1;s:20:\"delete_private_pages\";b:1;s:20:\"delete_private_posts\";b:1;s:22:\"delete_published_pages\";b:1;s:22:\"delete_published_posts\";b:1;s:19:\"delete_others_posts\";b:1;s:19:\"delete_others_pages\";b:1;s:17:\"manage_categories\";b:1;s:12:\"manage_links\";b:1;s:17:\"moderate_comments\";b:1;s:12:\"upload_files\";b:1;s:6:\"export\";b:1;s:6:\"import\";b:1;s:10:\"list_users\";b:1;s:18:\"edit_theme_options\";b:1;s:18:\"manage_woocommerce\";b:1;s:16:\"create_customers\";b:1;s:24:\"view_woocommerce_reports\";b:1;s:12:\"edit_product\";b:1;s:12:\"read_product\";b:1;s:14:\"delete_product\";b:1;s:13:\"edit_products\";b:1;s:20:\"edit_others_products\";b:1;s:16:\"publish_products\";b:1;s:21:\"read_private_products\";b:1;s:15:\"delete_products\";b:1;s:23:\"delete_private_products\";b:1;s:25:\"delete_published_products\";b:1;s:22:\"delete_others_products\";b:1;s:21:\"edit_private_products\";b:1;s:23:\"edit_published_products\";b:1;s:20:\"manage_product_terms\";b:1;s:18:\"edit_product_terms\";b:1;s:20:\"delete_product_terms\";b:1;s:20:\"assign_product_terms\";b:1;s:15:\"edit_shop_order\";b:1;s:15:\"read_shop_order\";b:1;s:17:\"delete_shop_order\";b:1;s:16:\"edit_shop_orders\";b:1;s:23:\"edit_others_shop_orders\";b:1;s:19:\"publish_shop_orders\";b:1;s:24:\"read_private_shop_orders\";b:1;s:18:\"delete_shop_orders\";b:1;s:26:\"delete_private_shop_orders\";b:1;s:28:\"delete_published_shop_orders\";b:1;s:25:\"delete_others_shop_orders\";b:1;s:24:\"edit_private_shop_orders\";b:1;s:26:\"edit_published_shop_orders\";b:1;s:23:\"manage_shop_order_terms\";b:1;s:21:\"edit_shop_order_terms\";b:1;s:23:\"delete_shop_order_terms\";b:1;s:23:\"assign_shop_order_terms\";b:1;s:16:\"edit_shop_coupon\";b:1;s:16:\"read_shop_coupon\";b:1;s:18:\"delete_shop_coupon\";b:1;s:17:\"edit_shop_coupons\";b:1;s:24:\"edit_others_shop_coupons\";b:1;s:20:\"publish_shop_coupons\";b:1;s:25:\"read_private_shop_coupons\";b:1;s:19:\"delete_shop_coupons\";b:1;s:27:\"delete_private_shop_coupons\";b:1;s:29:\"delete_published_shop_coupons\";b:1;s:26:\"delete_others_shop_coupons\";b:1;s:25:\"edit_private_shop_coupons\";b:1;s:27:\"edit_published_shop_coupons\";b:1;s:24:\"manage_shop_coupon_terms\";b:1;s:22:\"edit_shop_coupon_terms\";b:1;s:24:\"delete_shop_coupon_terms\";b:1;s:24:\"assign_shop_coupon_terms\";b:1;s:24:\"wfls_show_login_security\";b:1;s:23:\"wf2fa_activate_2fa_self\";b:1;s:24:\"wfls_manage_passkey_self\";b:1;}}}','on');
INSERT INTO `wp_options` VALUES (105,'fresh_site','0','off');
INSERT INTO `wp_options` VALUES (106,'user_count','1','off');
INSERT INTO `wp_options` VALUES (107,'widget_block','a:10:{i:1;a:1:{s:7:\"content\";s:96:\"<!-- wp:woocommerce/product-search {\"label\":\"Search products\",\"formId\":\"wc-block-search-1\"} /-->\";}i:2;a:1:{s:7:\"content\";s:176:\"<!-- wp:heading {\"level\":4} -->\n<h4 class=\"wp-block-heading\">Categories</h4>\n<!-- /wp:heading -->\n<!-- wp:woocommerce/product-categories {\"hasCount\":true,\"hasEmpty\":false} /-->\";}i:3;a:1:{s:7:\"content\";s:179:\"<!-- wp:heading {\"level\":4} -->\n<h4 class=\"wp-block-heading\">Filter by price</h4>\n<!-- /wp:heading -->\n<!-- wp:woocommerce/price-filter {\"heading\":\"\",\"showInputFields\":false} /-->\";}i:4;a:1:{s:7:\"content\";s:472:\"<!-- wp:heading {\"level\":4} -->\n<h4 class=\"wp-block-heading\">Availability</h4>\n<!-- /wp:heading -->\n<!-- wp:list {\"className\":\"sd-stock-filter\"} -->\n<ul class=\"wp-block-list sd-stock-filter\"><!-- wp:list-item -->\n<li><a href=\"http://localhost/shinedrive/shop/?filter_stock_status=instock\">In stock only</a></li>\n<!-- /wp:list-item -->\n<!-- wp:list-item -->\n<li><a href=\"http://localhost/shinedrive/shop/\">All products</a></li>\n<!-- /wp:list-item --></ul>\n<!-- /wp:list -->\";}i:5;a:1:{s:7:\"content\";s:68:\"<!-- wp:woocommerce/active-filters {\"heading\":\"Active filters\"} /-->\";}i:6;a:1:{s:7:\"content\";s:474:\"<!-- wp:image {\"id\":39,\"width\":\"190px\",\"sizeSlug\":\"full\",\"linkDestination\":\"none\"} -->\n<figure class=\"wp-block-image size-full is-resized\"><img src=\"http://localhost/shinedrive/wp-content/uploads/2026/12/logo-light.png\" alt=\"ShineDrive\" class=\"wp-image-39\" style=\"width:190px\"/></figure>\n<!-- /wp:image -->\n<!-- wp:paragraph -->\n<p>Practical car cleaning and care products for car owners in Lahore — delivered to your door with Cash on Delivery.</p>\n<!-- /wp:paragraph -->\";}i:7;a:1:{s:7:\"content\";s:91:\"<!-- wp:heading {\"level\":4} -->\n<h4 class=\"wp-block-heading\">Shop</h4>\n<!-- /wp:heading -->\";}i:8;a:1:{s:7:\"content\";s:91:\"<!-- wp:heading {\"level\":4} -->\n<h4 class=\"wp-block-heading\">Help</h4>\n<!-- /wp:heading -->\";}i:9;a:1:{s:7:\"content\";s:394:\"<!-- wp:heading {\"level\":4} -->\n<h4 class=\"wp-block-heading\">Contact</h4>\n<!-- /wp:heading -->\n<!-- wp:paragraph -->\n<p>WhatsApp: <a href=\"https://wa.me/923000000000?text=Hi%20ShineDrive%2C%20I%20want%20to%20place%20an%20order\">+92 300 0000000</a><br>Email: <a href=\"mailto:hello@shinedrive.pk\">hello@shinedrive.pk</a><br>Lahore, Pakistan<br>Mon – Sat, 10am – 7pm</p>\n<!-- /wp:paragraph -->\";}s:12:\"_multiwidget\";i:1;}','auto');
INSERT INTO `wp_options` VALUES (108,'sidebars_widgets','a:10:{s:19:\"wp_inactive_widgets\";a:0:{}s:15:\"sidebar-primary\";a:4:{i:0;s:7:\"block-1\";i:1;s:7:\"block-2\";i:2;s:26:\"woocommerce_price_filter-1\";i:3;s:7:\"block-4\";}s:17:\"sidebar-secondary\";a:0:{}s:7:\"footer1\";a:1:{i:0;s:7:\"block-6\";}s:7:\"footer2\";a:2:{i:0;s:7:\"block-7\";i:1;s:10:\"nav_menu-1\";}s:7:\"footer3\";a:2:{i:0;s:7:\"block-8\";i:1;s:10:\"nav_menu-2\";}s:7:\"footer4\";a:1:{i:0;s:7:\"block-9\";}s:7:\"footer5\";a:0:{}s:7:\"footer6\";a:0:{}s:13:\"array_version\";i:3;}','auto');
INSERT INTO `wp_options` VALUES (109,'widget_pages','a:1:{s:12:\"_multiwidget\";i:1;}','auto');
INSERT INTO `wp_options` VALUES (110,'widget_calendar','a:1:{s:12:\"_multiwidget\";i:1;}','auto');
INSERT INTO `wp_options` VALUES (111,'widget_archives','a:1:{s:12:\"_multiwidget\";i:1;}','auto');
INSERT INTO `wp_options` VALUES (112,'widget_media_audio','a:1:{s:12:\"_multiwidget\";i:1;}','auto');
INSERT INTO `wp_options` VALUES (113,'widget_media_image','a:1:{s:12:\"_multiwidget\";i:1;}','auto');
INSERT INTO `wp_options` VALUES (114,'widget_media_gallery','a:1:{s:12:\"_multiwidget\";i:1;}','auto');
INSERT INTO `wp_options` VALUES (115,'widget_media_video','a:1:{s:12:\"_multiwidget\";i:1;}','auto');
INSERT INTO `wp_options` VALUES (116,'widget_meta','a:1:{s:12:\"_multiwidget\";i:1;}','auto');
INSERT INTO `wp_options` VALUES (117,'widget_search','a:1:{s:12:\"_multiwidget\";i:1;}','auto');
INSERT INTO `wp_options` VALUES (118,'widget_recent-posts','a:1:{s:12:\"_multiwidget\";i:1;}','auto');
INSERT INTO `wp_options` VALUES (119,'widget_recent-comments','a:1:{s:12:\"_multiwidget\";i:1;}','auto');
INSERT INTO `wp_options` VALUES (120,'widget_tag_cloud','a:1:{s:12:\"_multiwidget\";i:1;}','auto');
INSERT INTO `wp_options` VALUES (121,'widget_nav_menu','a:3:{i:1;a:2:{s:5:\"title\";s:0:\"\";s:8:\"nav_menu\";i:29;}i:2;a:2:{s:5:\"title\";s:0:\"\";s:8:\"nav_menu\";i:30;}s:12:\"_multiwidget\";i:1;}','auto');
INSERT INTO `wp_options` VALUES (122,'widget_custom_html','a:1:{s:12:\"_multiwidget\";i:1;}','auto');
INSERT INTO `wp_options` VALUES (126,'theme_mods_ipsum','a:2:{s:18:\"custom_css_post_id\";i:-1;s:16:\"sidebars_widgets\";a:2:{s:4:\"time\";i:1798225337;s:4:\"data\";a:3:{s:19:\"wp_inactive_widgets\";a:0:{}s:9:\"sidebar-1\";a:3:{i:0;s:7:\"block-2\";i:1;s:7:\"block-3\";i:2;s:7:\"block-4\";}s:9:\"sidebar-2\";a:2:{i:0;s:7:\"block-5\";i:1;s:7:\"block-6\";}}}}','off');
INSERT INTO `wp_options` VALUES (129,'recovery_keys','a:0:{}','off');
INSERT INTO `wp_options` VALUES (132,'wp_calendar_block_has_published_posts','1','auto');
INSERT INTO `wp_options` VALUES (142,'action_scheduler_hybrid_store_demarkation','5','auto');
INSERT INTO `wp_options` VALUES (143,'schema-ActionScheduler_StoreSchema','9.0.1798225222','auto');
INSERT INTO `wp_options` VALUES (144,'schema-ActionScheduler_LoggerSchema','3.0.1798225222','auto');
INSERT INTO `wp_options` VALUES (153,'woocommerce_newly_installed','no','auto');
INSERT INTO `wp_options` VALUES (154,'woocommerce_order_stats_has_fulfillment_column','no','off');
INSERT INTO `wp_options` VALUES (155,'woocommerce_schema_version','1140','auto');
INSERT INTO `wp_options` VALUES (156,'woocommerce_store_address','Lahore','on');
INSERT INTO `wp_options` VALUES (157,'woocommerce_store_address_2','','on');
INSERT INTO `wp_options` VALUES (158,'woocommerce_store_city','Lahore','on');
INSERT INTO `wp_options` VALUES (159,'woocommerce_default_country','PK:PB','on');
INSERT INTO `wp_options` VALUES (160,'woocommerce_store_postcode','54000','on');
INSERT INTO `wp_options` VALUES (161,'woocommerce_allowed_countries','specific','on');
INSERT INTO `wp_options` VALUES (162,'woocommerce_all_except_countries','','on');
INSERT INTO `wp_options` VALUES (163,'woocommerce_specific_allowed_countries','a:1:{i:0;s:2:\"PK\";}','on');
INSERT INTO `wp_options` VALUES (164,'woocommerce_ship_to_countries','','on');
INSERT INTO `wp_options` VALUES (165,'woocommerce_specific_ship_to_countries','','on');
INSERT INTO `wp_options` VALUES (166,'woocommerce_default_customer_address','base','on');
INSERT INTO `wp_options` VALUES (167,'woocommerce_address_autocomplete_enabled','no','on');
INSERT INTO `wp_options` VALUES (168,'woocommerce_calc_taxes','no','on');
INSERT INTO `wp_options` VALUES (169,'woocommerce_enable_coupons','yes','on');
INSERT INTO `wp_options` VALUES (170,'woocommerce_calc_discounts_sequentially','no','off');
INSERT INTO `wp_options` VALUES (171,'woocommerce_currency','PKR','on');
INSERT INTO `wp_options` VALUES (172,'woocommerce_currency_pos','left_space','on');
INSERT INTO `wp_options` VALUES (173,'woocommerce_price_thousand_sep',',','on');
INSERT INTO `wp_options` VALUES (174,'woocommerce_price_decimal_sep','.','on');
INSERT INTO `wp_options` VALUES (175,'woocommerce_price_num_decimals','0','on');
INSERT INTO `wp_options` VALUES (176,'woocommerce_shop_page_id','6','on');
INSERT INTO `wp_options` VALUES (177,'woocommerce_cart_redirect_after_add','no','on');
INSERT INTO `wp_options` VALUES (178,'woocommerce_enable_ajax_add_to_cart','yes','on');
INSERT INTO `wp_options` VALUES (179,'woocommerce_placeholder_image','5','on');
INSERT INTO `wp_options` VALUES (180,'woocommerce_weight_unit','kg','on');
INSERT INTO `wp_options` VALUES (181,'woocommerce_dimension_unit','cm','on');
INSERT INTO `wp_options` VALUES (182,'woocommerce_enable_reviews','yes','on');
INSERT INTO `wp_options` VALUES (183,'woocommerce_review_rating_verification_label','yes','off');
INSERT INTO `wp_options` VALUES (184,'woocommerce_review_rating_verification_required','yes','off');
INSERT INTO `wp_options` VALUES (185,'woocommerce_enable_review_rating','yes','on');
INSERT INTO `wp_options` VALUES (186,'woocommerce_review_rating_required','yes','off');
INSERT INTO `wp_options` VALUES (187,'woocommerce_manage_stock','yes','on');
INSERT INTO `wp_options` VALUES (188,'woocommerce_hold_stock_minutes','60','off');
INSERT INTO `wp_options` VALUES (189,'woocommerce_notify_low_stock','yes','off');
INSERT INTO `wp_options` VALUES (190,'woocommerce_notify_no_stock','yes','off');
INSERT INTO `wp_options` VALUES (191,'woocommerce_notify_backorder','yes','off');
INSERT INTO `wp_options` VALUES (192,'woocommerce_stock_email_recipient','admin@shinedrive.local','off');
INSERT INTO `wp_options` VALUES (193,'woocommerce_notify_low_stock_amount','5','off');
INSERT INTO `wp_options` VALUES (194,'woocommerce_notify_no_stock_amount','0','on');
INSERT INTO `wp_options` VALUES (195,'woocommerce_hide_out_of_stock_items','no','on');
INSERT INTO `wp_options` VALUES (196,'woocommerce_stock_format','','on');
INSERT INTO `wp_options` VALUES (197,'woocommerce_file_download_method','force','off');
INSERT INTO `wp_options` VALUES (198,'woocommerce_downloads_redirect_fallback_allowed','no','off');
INSERT INTO `wp_options` VALUES (199,'woocommerce_downloads_require_login','no','off');
INSERT INTO `wp_options` VALUES (200,'woocommerce_downloads_grant_access_after_payment','yes','off');
INSERT INTO `wp_options` VALUES (201,'woocommerce_downloads_deliver_inline','','off');
INSERT INTO `wp_options` VALUES (202,'woocommerce_downloads_add_hash_to_filename','yes','on');
INSERT INTO `wp_options` VALUES (203,'woocommerce_downloads_count_partial','yes','on');
INSERT INTO `wp_options` VALUES (205,'woocommerce_attribute_lookup_direct_updates','no','on');
INSERT INTO `wp_options` VALUES (206,'woocommerce_attribute_lookup_optimized_updates','no','on');
INSERT INTO `wp_options` VALUES (207,'woocommerce_product_match_featured_image_by_sku','no','on');
INSERT INTO `wp_options` VALUES (208,'woocommerce_prices_include_tax','no','on');
INSERT INTO `wp_options` VALUES (209,'woocommerce_tax_based_on','shipping','on');
INSERT INTO `wp_options` VALUES (210,'woocommerce_shipping_tax_class','inherit','on');
INSERT INTO `wp_options` VALUES (211,'woocommerce_tax_round_at_subtotal','no','on');
INSERT INTO `wp_options` VALUES (212,'woocommerce_tax_classes','','on');
INSERT INTO `wp_options` VALUES (213,'woocommerce_tax_display_shop','excl','on');
INSERT INTO `wp_options` VALUES (214,'woocommerce_tax_display_cart','excl','on');
INSERT INTO `wp_options` VALUES (215,'woocommerce_price_display_suffix','','on');
INSERT INTO `wp_options` VALUES (216,'woocommerce_tax_total_display','itemized','off');
INSERT INTO `wp_options` VALUES (217,'woocommerce_enable_shipping_calc','yes','off');
INSERT INTO `wp_options` VALUES (218,'woocommerce_shipping_cost_requires_address','no','on');
INSERT INTO `wp_options` VALUES (219,'woocommerce_shipping_hide_rates_when_free','no','off');
INSERT INTO `wp_options` VALUES (220,'woocommerce_ship_to_destination','billing','off');
INSERT INTO `wp_options` VALUES (221,'woocommerce_shipping_debug_mode','no','on');
INSERT INTO `wp_options` VALUES (222,'woocommerce_enable_guest_checkout','yes','off');
INSERT INTO `wp_options` VALUES (223,'woocommerce_enable_checkout_login_reminder','yes','off');
INSERT INTO `wp_options` VALUES (224,'woocommerce_enable_delayed_account_creation','no','on');
INSERT INTO `wp_options` VALUES (225,'woocommerce_enable_signup_and_login_from_checkout','yes','off');
INSERT INTO `wp_options` VALUES (226,'woocommerce_enable_myaccount_registration','yes','off');
INSERT INTO `wp_options` VALUES (227,'woocommerce_registration_generate_password','yes','off');
INSERT INTO `wp_options` VALUES (228,'woocommerce_registration_generate_username','yes','off');
INSERT INTO `wp_options` VALUES (229,'woocommerce_erasure_request_removes_order_data','no','off');
INSERT INTO `wp_options` VALUES (230,'woocommerce_erasure_request_removes_download_data','no','off');
INSERT INTO `wp_options` VALUES (231,'woocommerce_allow_bulk_remove_personal_data','no','off');
INSERT INTO `wp_options` VALUES (232,'woocommerce_registration_privacy_policy_text','Your personal data will be used to support your experience throughout this website, to manage access to your account, and for other purposes described in our [privacy_policy].','on');
INSERT INTO `wp_options` VALUES (233,'woocommerce_checkout_privacy_policy_text','Your personal data will be used to process your order, support your experience throughout this website, and for other purposes described in our [privacy_policy].','on');
INSERT INTO `wp_options` VALUES (234,'woocommerce_delete_inactive_accounts','a:2:{s:6:\"number\";s:0:\"\";s:4:\"unit\";s:6:\"months\";}','off');
INSERT INTO `wp_options` VALUES (235,'woocommerce_trash_pending_orders','','off');
INSERT INTO `wp_options` VALUES (236,'woocommerce_trash_failed_orders','','off');
INSERT INTO `wp_options` VALUES (237,'woocommerce_trash_cancelled_orders','','off');
INSERT INTO `wp_options` VALUES (238,'woocommerce_anonymize_refunded_orders','a:2:{s:6:\"number\";s:0:\"\";s:4:\"unit\";s:6:\"months\";}','off');
INSERT INTO `wp_options` VALUES (239,'woocommerce_anonymize_completed_orders','a:2:{s:6:\"number\";s:0:\"\";s:4:\"unit\";s:6:\"months\";}','off');
INSERT INTO `wp_options` VALUES (240,'woocommerce_email_from_address','admin@shinedrive.local','off');
INSERT INTO `wp_options` VALUES (241,'woocommerce_email_reply_to_enabled','no','off');
INSERT INTO `wp_options` VALUES (242,'woocommerce_email_reply_to_name','','off');
INSERT INTO `wp_options` VALUES (243,'woocommerce_email_reply_to_address','','off');
INSERT INTO `wp_options` VALUES (244,'woocommerce_email_header_image','','off');
INSERT INTO `wp_options` VALUES (245,'woocommerce_email_header_image_width','120','on');
INSERT INTO `wp_options` VALUES (246,'woocommerce_email_header_alignment','left','on');
INSERT INTO `wp_options` VALUES (247,'woocommerce_email_font_family','Helvetica','on');
INSERT INTO `wp_options` VALUES (248,'woocommerce_email_footer_text','{site_title}<br />{store_address}','off');
INSERT INTO `wp_options` VALUES (249,'woocommerce_email_base_color','#8526ff','off');
INSERT INTO `wp_options` VALUES (250,'woocommerce_email_background_color','#ffffff','off');
INSERT INTO `wp_options` VALUES (251,'woocommerce_email_body_background_color','#ffffff','off');
INSERT INTO `wp_options` VALUES (252,'woocommerce_email_text_color','#1e1e1e','off');
INSERT INTO `wp_options` VALUES (253,'woocommerce_email_footer_text_color','#787c82','off');
INSERT INTO `wp_options` VALUES (254,'woocommerce_email_auto_sync_with_theme','yes','off');
INSERT INTO `wp_options` VALUES (255,'woocommerce_pos_store_address','','on');
INSERT INTO `wp_options` VALUES (256,'woocommerce_pos_store_phone','','on');
INSERT INTO `wp_options` VALUES (257,'woocommerce_pos_store_email','admin@shinedrive.local','on');
INSERT INTO `wp_options` VALUES (258,'woocommerce_pos_refund_returns_policy','','on');
INSERT INTO `wp_options` VALUES (259,'woocommerce_cart_page_id','7','on');
INSERT INTO `wp_options` VALUES (260,'woocommerce_checkout_page_id','8','on');
INSERT INTO `wp_options` VALUES (261,'woocommerce_myaccount_page_id','9','on');
INSERT INTO `wp_options` VALUES (262,'woocommerce_terms_page_id','69','on');
INSERT INTO `wp_options` VALUES (263,'woocommerce_refund_returns_page_id','10','off');
INSERT INTO `wp_options` VALUES (264,'woocommerce_force_ssl_checkout','no','on');
INSERT INTO `wp_options` VALUES (265,'woocommerce_unforce_ssl_checkout','no','on');
INSERT INTO `wp_options` VALUES (266,'woocommerce_checkout_pay_endpoint','order-pay','on');
INSERT INTO `wp_options` VALUES (267,'woocommerce_checkout_order_received_endpoint','order-received','on');
INSERT INTO `wp_options` VALUES (268,'woocommerce_myaccount_add_payment_method_endpoint','add-payment-method','on');
INSERT INTO `wp_options` VALUES (269,'woocommerce_myaccount_delete_payment_method_endpoint','delete-payment-method','on');
INSERT INTO `wp_options` VALUES (270,'woocommerce_myaccount_set_default_payment_method_endpoint','set-default-payment-method','on');
INSERT INTO `wp_options` VALUES (271,'woocommerce_myaccount_orders_endpoint','orders','on');
INSERT INTO `wp_options` VALUES (272,'woocommerce_myaccount_view_order_endpoint','view-order','on');
INSERT INTO `wp_options` VALUES (273,'woocommerce_myaccount_downloads_endpoint','downloads','on');
INSERT INTO `wp_options` VALUES (274,'woocommerce_myaccount_edit_account_endpoint','edit-account','on');
INSERT INTO `wp_options` VALUES (275,'woocommerce_myaccount_edit_address_endpoint','edit-address','on');
INSERT INTO `wp_options` VALUES (276,'woocommerce_myaccount_payment_methods_endpoint','payment-methods','on');
INSERT INTO `wp_options` VALUES (277,'woocommerce_myaccount_lost_password_endpoint','lost-password','on');
INSERT INTO `wp_options` VALUES (278,'woocommerce_logout_endpoint','customer-logout','on');
INSERT INTO `wp_options` VALUES (279,'woocommerce_allow_tracking','no','on');
INSERT INTO `wp_options` VALUES (280,'woocommerce_show_marketplace_suggestions','no','on');
INSERT INTO `wp_options` VALUES (281,'woocommerce_custom_orders_table_enabled','yes','on');
INSERT INTO `wp_options` VALUES (282,'woocommerce_analytics_enabled','yes','on');
INSERT INTO `wp_options` VALUES (283,'woocommerce_feature_rate_limit_checkout_enabled','no','on');
INSERT INTO `wp_options` VALUES (284,'woocommerce_feature_order_withdrawal_enabled','no','on');
INSERT INTO `wp_options` VALUES (285,'woocommerce_queue_flush_rewrite_rules','no','auto');
INSERT INTO `wp_options` VALUES (286,'woocommerce_feature_order_attribution_enabled','yes','on');
INSERT INTO `wp_options` VALUES (287,'woocommerce_hpos_datastore_caching_enabled','no','on');
INSERT INTO `wp_options` VALUES (288,'woocommerce_feature_remote_logging_enabled','yes','on');
INSERT INTO `wp_options` VALUES (289,'woocommerce_feature_deferred_transactional_emails_enabled','no','on');
INSERT INTO `wp_options` VALUES (290,'woocommerce_feature_customer_review_request_enabled','no','on');
INSERT INTO `wp_options` VALUES (291,'woocommerce_feature_email_improvements_enabled','yes','on');
INSERT INTO `wp_options` VALUES (294,'woocommerce_email_improvements_disabled_count','1','auto');
INSERT INTO `wp_options` VALUES (295,'woocommerce_email_improvements_first_disabled_at','2026-12-25 19:00:25','auto');
INSERT INTO `wp_options` VALUES (296,'woocommerce_email_improvements_last_disabled_at','2026-12-25 19:00:25','auto');
INSERT INTO `wp_options` VALUES (297,'woocommerce_feature_blueprint_enabled','yes','on');
INSERT INTO `wp_options` VALUES (298,'woocommerce_feature_cost_of_goods_sold_enabled','no','on');
INSERT INTO `wp_options` VALUES (299,'woocommerce_feature_product_gallery_videos_enabled','no','on');
INSERT INTO `wp_options` VALUES (300,'woocommerce_hpos_fts_index_enabled','no','on');
INSERT INTO `wp_options` VALUES (301,'woocommerce_feature_block_email_editor_enabled','no','on');
INSERT INTO `wp_options` VALUES (302,'woocommerce_feature_wc_visual_attribute_enabled','no','on');
INSERT INTO `wp_options` VALUES (303,'woocommerce_feature_destroy-empty-sessions_enabled','no','on');
INSERT INTO `wp_options` VALUES (304,'woocommerce_feature_rest_api_caching_enabled','no','on');
INSERT INTO `wp_options` VALUES (305,'woocommerce_cart_save_for_later_enabled','no','on');
INSERT INTO `wp_options` VALUES (306,'woocommerce_product_wishlist_enabled','no','on');
INSERT INTO `wp_options` VALUES (307,'woocommerce_feature_product_instance_caching_enabled','yes','on');
INSERT INTO `wp_options` VALUES (308,'woocommerce_feature_customer_stock_notifications_enabled','no','on');
INSERT INTO `wp_options` VALUES (309,'woocommerce_feature_block_editor_unified_assets_enabled','no','on');
INSERT INTO `wp_options` VALUES (310,'woocommerce_feature_extensible_abilities_enabled','no','on');
INSERT INTO `wp_options` VALUES (311,'woocommerce_single_image_width','600','on');
INSERT INTO `wp_options` VALUES (312,'woocommerce_thumbnail_image_width','300','on');
INSERT INTO `wp_options` VALUES (313,'woocommerce_checkout_highlight_required_fields','yes','on');
INSERT INTO `wp_options` VALUES (314,'woocommerce_demo_store','no','off');
INSERT INTO `wp_options` VALUES (315,'woocommerce_catalog_columns','3','on');
INSERT INTO `wp_options` VALUES (316,'woocommerce_catalog_rows','4','on');
INSERT INTO `wp_options` VALUES (317,'woocommerce_default_catalog_orderby','menu_order','on');
INSERT INTO `wp_options` VALUES (318,'wc_downloads_approved_directories_mode','enabled','auto');
INSERT INTO `wp_options` VALUES (319,'woocommerce_permalinks','a:5:{s:12:\"product_base\";s:7:\"product\";s:13:\"category_base\";s:16:\"product-category\";s:8:\"tag_base\";s:11:\"product-tag\";s:14:\"attribute_base\";s:0:\"\";s:22:\"use_verbose_page_rules\";b:0;}','auto');
INSERT INTO `wp_options` VALUES (322,'default_product_cat','15','auto');
INSERT INTO `wp_options` VALUES (325,'woocommerce_paypal_settings','a:25:{s:7:\"enabled\";s:2:\"no\";s:5:\"title\";s:6:\"PayPal\";s:11:\"description\";s:85:\"Pay via PayPal; you can pay with your credit card if you don\'t have a PayPal account.\";s:5:\"email\";s:22:\"admin@shinedrive.local\";s:8:\"advanced\";s:0:\"\";s:8:\"testmode\";s:2:\"no\";s:13:\"paymentaction\";s:4:\"sale\";s:14:\"paypal_buttons\";s:3:\"yes\";s:14:\"invoice_prefix\";s:3:\"WC-\";s:13:\"send_shipping\";s:3:\"yes\";s:16:\"address_override\";s:2:\"no\";s:5:\"debug\";s:2:\"no\";s:9:\"image_url\";s:0:\"\";s:16:\"ipn_notification\";s:3:\"yes\";s:14:\"receiver_email\";s:22:\"admin@shinedrive.local\";s:14:\"identity_token\";s:0:\"\";s:11:\"api_details\";s:0:\"\";s:12:\"api_username\";s:0:\"\";s:12:\"api_password\";s:0:\"\";s:13:\"api_signature\";s:0:\"\";s:20:\"sandbox_api_username\";s:0:\"\";s:20:\"sandbox_api_password\";s:0:\"\";s:21:\"sandbox_api_signature\";s:0:\"\";s:28:\"transact_onboarding_complete\";s:2:\"no\";s:12:\"_should_load\";s:2:\"no\";}','on');
INSERT INTO `wp_options` VALUES (326,'woocommerce_version','11.4.1','auto');
INSERT INTO `wp_options` VALUES (327,'woocommerce_db_version','11.4.1','auto');
INSERT INTO `wp_options` VALUES (328,'woocommerce_store_id','912280b6-3a0c-4550-909f-f6d3aded1c39','auto');
INSERT INTO `wp_options` VALUES (329,'woocommerce_admin_install_timestamp','1798225227','auto');
INSERT INTO `wp_options` VALUES (330,'woocommerce_inbox_variant_assignment','5','auto');
INSERT INTO `wp_options` VALUES (331,'woocommerce_remote_variant_assignment','30','auto');
INSERT INTO `wp_options` VALUES (332,'woocommerce_attribute_lookup_enabled','no','auto');
INSERT INTO `wp_options` VALUES (343,'rank_math_known_post_types','a:4:{s:4:\"post\";s:4:\"post\";s:4:\"page\";s:4:\"page\";s:10:\"attachment\";s:10:\"attachment\";s:7:\"product\";s:7:\"product\";}','auto');
INSERT INTO `wp_options` VALUES (344,'rank_math_modules','a:13:{i:0;s:12:\"link-counter\";i:1;s:9:\"analytics\";i:2;s:12:\"seo-analysis\";i:3;s:7:\"sitemap\";i:4;s:12:\"rich-snippet\";i:5;s:11:\"woocommerce\";i:6;s:10:\"buddypress\";i:7;s:7:\"bbpress\";i:8;s:3:\"acf\";i:9;s:11:\"web-stories\";i:10;s:10:\"content-ai\";i:11;s:16:\"instant-indexing\";i:12;s:13:\"ai-visibility\";}','auto');
INSERT INTO `wp_options` VALUES (345,'rank-math-options-general','a:47:{s:19:\"strip_category_base\";s:3:\"off\";s:24:\"attachment_redirect_urls\";s:2:\"on\";s:27:\"attachment_redirect_default\";s:27:\"http://localhost/shinedrive\";s:23:\"nofollow_external_links\";s:3:\"off\";s:20:\"nofollow_image_links\";s:3:\"off\";s:25:\"new_window_external_links\";s:2:\"on\";s:11:\"add_img_alt\";s:3:\"off\";s:14:\"img_alt_format\";s:11:\" %filename%\";s:13:\"add_img_title\";s:3:\"off\";s:16:\"img_title_format\";s:22:\"%title% %count(title)%\";s:11:\"breadcrumbs\";s:2:\"on\";s:21:\"breadcrumbs_separator\";s:1:\"-\";s:16:\"breadcrumbs_home\";s:2:\"on\";s:22:\"breadcrumbs_home_label\";s:4:\"Home\";s:26:\"breadcrumbs_archive_format\";s:15:\"Archives for %s\";s:25:\"breadcrumbs_search_format\";s:14:\"Results for %s\";s:21:\"breadcrumbs_404_label\";s:25:\"404 Error: page not found\";s:31:\"breadcrumbs_ancestor_categories\";s:3:\"off\";s:21:\"breadcrumbs_blog_page\";s:3:\"off\";s:16:\"404_monitor_mode\";s:6:\"simple\";s:17:\"404_monitor_limit\";i:100;s:35:\"404_monitor_ignore_query_parameters\";s:2:\"on\";s:24:\"redirections_header_code\";s:3:\"301\";s:18:\"redirections_debug\";s:3:\"off\";s:23:\"console_caching_control\";s:2:\"90\";s:21:\"console_email_reports\";s:2:\"on\";s:23:\"console_email_frequency\";s:7:\"monthly\";s:22:\"wc_remove_product_base\";s:3:\"off\";s:23:\"wc_remove_category_base\";s:3:\"off\";s:31:\"wc_remove_category_parent_slugs\";s:3:\"off\";s:18:\"rss_before_content\";s:0:\"\";s:17:\"rss_after_content\";s:0:\"\";s:19:\"wc_remove_generator\";s:2:\"on\";s:24:\"remove_shop_snippet_data\";s:2:\"on\";s:18:\"frontend_seo_score\";s:3:\"off\";s:29:\"frontend_seo_score_post_types\";a:1:{i:0;s:4:\"post\";}s:27:\"frontend_seo_score_position\";s:3:\"top\";s:10:\"setup_mode\";s:8:\"advanced\";s:21:\"content_ai_post_types\";a:3:{i:0;s:4:\"post\";i:1;s:4:\"page\";i:2;s:7:\"product\";}s:18:\"content_ai_country\";s:3:\"all\";s:15:\"content_ai_tone\";s:6:\"Formal\";s:19:\"content_ai_audience\";s:16:\"General Audience\";s:19:\"content_ai_language\";s:10:\"US English\";s:15:\"analytics_stats\";s:2:\"on\";s:15:\"toc_block_title\";s:17:\"Table of Contents\";s:20:\"toc_block_list_style\";s:2:\"ul\";s:15:\"llms_post_types\";a:3:{i:0;s:4:\"post\";i:1;s:4:\"page\";i:2;s:7:\"product\";}}','auto');
INSERT INTO `wp_options` VALUES (346,'rank-math-options-titles','a:122:{s:24:\"noindex_empty_taxonomies\";s:2:\"on\";s:15:\"title_separator\";s:1:\"|\";s:17:\"capitalize_titles\";s:3:\"off\";s:17:\"twitter_card_type\";s:19:\"summary_large_image\";s:19:\"knowledgegraph_type\";s:7:\"company\";s:19:\"knowledgegraph_name\";s:10:\"ShineDrive\";s:12:\"website_name\";s:10:\"ShineDrive\";s:19:\"local_business_type\";s:5:\"Store\";s:20:\"local_address_format\";s:43:\"{address} {locality}, {region} {postalcode}\";s:13:\"opening_hours\";a:7:{i:0;a:2:{s:3:\"day\";s:6:\"Monday\";s:4:\"time\";s:11:\"09:00-17:00\";}i:1;a:2:{s:3:\"day\";s:7:\"Tuesday\";s:4:\"time\";s:11:\"09:00-17:00\";}i:2;a:2:{s:3:\"day\";s:9:\"Wednesday\";s:4:\"time\";s:11:\"09:00-17:00\";}i:3;a:2:{s:3:\"day\";s:8:\"Thursday\";s:4:\"time\";s:11:\"09:00-17:00\";}i:4;a:2:{s:3:\"day\";s:6:\"Friday\";s:4:\"time\";s:11:\"09:00-17:00\";}i:5;a:2:{s:3:\"day\";s:8:\"Saturday\";s:4:\"time\";s:11:\"09:00-17:00\";}i:6;a:2:{s:3:\"day\";s:6:\"Sunday\";s:4:\"time\";s:11:\"09:00-17:00\";}}s:20:\"opening_hours_format\";s:3:\"off\";s:14:\"homepage_title\";s:49:\"ShineDrive – Car Care Products Online in Lahore\";s:20:\"homepage_description\";s:0:\"\";s:22:\"homepage_custom_robots\";s:3:\"off\";s:23:\"disable_author_archives\";s:3:\"off\";s:15:\"url_author_base\";s:6:\"author\";s:20:\"author_custom_robots\";s:2:\"on\";s:13:\"author_robots\";a:1:{i:0;s:7:\"noindex\";}s:20:\"author_archive_title\";s:30:\"%name% %sep% %sitename% %page%\";s:19:\"author_add_meta_box\";s:2:\"on\";s:21:\"disable_date_archives\";s:2:\"on\";s:18:\"date_archive_title\";s:30:\"%date% %page% %sep% %sitename%\";s:12:\"search_title\";s:38:\"%search_query% %page% %sep% %sitename%\";s:9:\"404_title\";s:31:\"Page Not Found %sep% %sitename%\";s:19:\"date_archive_robots\";a:1:{i:0;s:7:\"noindex\";}s:14:\"noindex_search\";s:2:\"on\";s:24:\"noindex_archive_subpages\";s:3:\"off\";s:26:\"noindex_password_protected\";s:3:\"off\";s:32:\"pt_download_default_rich_snippet\";s:7:\"product\";s:29:\"author_slack_enhanced_sharing\";s:2:\"on\";s:13:\"pt_post_title\";s:24:\"%title% %sep% %sitename%\";s:19:\"pt_post_description\";s:9:\"%excerpt%\";s:14:\"pt_post_robots\";a:1:{i:0;s:5:\"index\";}s:21:\"pt_post_custom_robots\";s:3:\"off\";s:28:\"pt_post_default_rich_snippet\";s:7:\"article\";s:28:\"pt_post_default_article_type\";s:11:\"BlogPosting\";s:28:\"pt_post_default_snippet_name\";s:11:\"%seo_title%\";s:28:\"pt_post_default_snippet_desc\";s:17:\"%seo_description%\";s:30:\"pt_post_slack_enhanced_sharing\";s:2:\"on\";s:17:\"pt_post_ls_use_fk\";s:6:\"titles\";s:20:\"pt_post_add_meta_box\";s:2:\"on\";s:20:\"pt_post_bulk_editing\";s:7:\"editing\";s:24:\"pt_post_link_suggestions\";s:2:\"on\";s:24:\"pt_post_primary_taxonomy\";s:8:\"category\";s:13:\"pt_page_title\";s:24:\"%title% %sep% %sitename%\";s:19:\"pt_page_description\";s:9:\"%excerpt%\";s:14:\"pt_page_robots\";a:1:{i:0;s:5:\"index\";}s:21:\"pt_page_custom_robots\";s:3:\"off\";s:28:\"pt_page_default_rich_snippet\";s:7:\"article\";s:28:\"pt_page_default_article_type\";s:7:\"Article\";s:28:\"pt_page_default_snippet_name\";s:11:\"%seo_title%\";s:28:\"pt_page_default_snippet_desc\";s:17:\"%seo_description%\";s:30:\"pt_page_slack_enhanced_sharing\";s:2:\"on\";s:17:\"pt_page_ls_use_fk\";s:6:\"titles\";s:20:\"pt_page_add_meta_box\";s:2:\"on\";s:20:\"pt_page_bulk_editing\";s:7:\"editing\";s:24:\"pt_page_link_suggestions\";s:2:\"on\";s:19:\"pt_attachment_title\";s:24:\"%title% %sep% %sitename%\";s:25:\"pt_attachment_description\";s:9:\"%excerpt%\";s:20:\"pt_attachment_robots\";a:1:{i:0;s:7:\"noindex\";}s:27:\"pt_attachment_custom_robots\";s:2:\"on\";s:34:\"pt_attachment_default_rich_snippet\";s:3:\"off\";s:34:\"pt_attachment_default_article_type\";s:7:\"Article\";s:34:\"pt_attachment_default_snippet_name\";s:11:\"%seo_title%\";s:34:\"pt_attachment_default_snippet_desc\";s:17:\"%seo_description%\";s:36:\"pt_attachment_slack_enhanced_sharing\";s:3:\"off\";s:26:\"pt_attachment_add_meta_box\";s:3:\"off\";s:16:\"pt_product_title\";s:24:\"%title% %sep% %sitename%\";s:22:\"pt_product_description\";s:9:\"%excerpt%\";s:17:\"pt_product_robots\";a:1:{i:0;s:5:\"index\";}s:24:\"pt_product_custom_robots\";s:3:\"off\";s:31:\"pt_product_default_rich_snippet\";s:7:\"product\";s:31:\"pt_product_default_article_type\";s:7:\"Article\";s:31:\"pt_product_default_snippet_name\";s:11:\"%seo_title%\";s:31:\"pt_product_default_snippet_desc\";s:17:\"%seo_description%\";s:24:\"pt_product_archive_title\";s:31:\"%title% %page% %sep% %sitename%\";s:33:\"pt_product_slack_enhanced_sharing\";s:2:\"on\";s:20:\"pt_product_ls_use_fk\";s:6:\"titles\";s:23:\"pt_product_add_meta_box\";s:2:\"on\";s:23:\"pt_product_bulk_editing\";s:7:\"editing\";s:27:\"pt_product_link_suggestions\";s:2:\"on\";s:27:\"pt_product_primary_taxonomy\";s:11:\"product_cat\";s:18:\"pt_web-story_title\";s:24:\"%title% %sep% %sitename%\";s:24:\"pt_web-story_description\";s:9:\"%excerpt%\";s:19:\"pt_web-story_robots\";a:1:{i:0;s:5:\"index\";}s:26:\"pt_web-story_custom_robots\";s:3:\"off\";s:33:\"pt_web-story_default_rich_snippet\";s:7:\"article\";s:33:\"pt_web-story_default_article_type\";s:7:\"Article\";s:33:\"pt_web-story_default_snippet_name\";s:11:\"%seo_title%\";s:33:\"pt_web-story_default_snippet_desc\";s:17:\"%seo_description%\";s:35:\"pt_web-story_slack_enhanced_sharing\";s:3:\"off\";s:25:\"pt_web-story_add_meta_box\";s:3:\"off\";s:18:\"tax_category_title\";s:23:\"%term% %sep% %sitename%\";s:19:\"tax_category_robots\";a:1:{i:0;s:5:\"index\";}s:25:\"tax_category_add_meta_box\";s:2:\"on\";s:26:\"tax_category_custom_robots\";s:3:\"off\";s:24:\"tax_category_description\";s:18:\"%term_description%\";s:35:\"tax_category_slack_enhanced_sharing\";s:2:\"on\";s:25:\"tax_category_bulk_editing\";i:0;s:18:\"tax_post_tag_title\";s:23:\"%term% %sep% %sitename%\";s:19:\"tax_post_tag_robots\";a:1:{i:0;s:7:\"noindex\";}s:25:\"tax_post_tag_add_meta_box\";s:3:\"off\";s:26:\"tax_post_tag_custom_robots\";s:2:\"on\";s:24:\"tax_post_tag_description\";s:18:\"%term_description%\";s:35:\"tax_post_tag_slack_enhanced_sharing\";s:2:\"on\";s:25:\"tax_post_tag_bulk_editing\";i:0;s:21:\"tax_product_cat_title\";s:23:\"%term% %sep% %sitename%\";s:22:\"tax_product_cat_robots\";a:1:{i:0;s:5:\"index\";}s:28:\"tax_product_cat_add_meta_box\";s:3:\"off\";s:29:\"tax_product_cat_custom_robots\";s:3:\"off\";s:27:\"tax_product_cat_description\";s:18:\"%term_description%\";s:38:\"tax_product_cat_slack_enhanced_sharing\";s:2:\"on\";s:28:\"tax_product_cat_bulk_editing\";i:0;s:21:\"tax_product_tag_title\";s:23:\"%term% %sep% %sitename%\";s:22:\"tax_product_tag_robots\";a:1:{i:0;s:7:\"noindex\";}s:28:\"tax_product_tag_add_meta_box\";s:3:\"off\";s:29:\"tax_product_tag_custom_robots\";s:2:\"on\";s:27:\"tax_product_tag_description\";s:18:\"%term_description%\";s:38:\"tax_product_tag_slack_enhanced_sharing\";s:2:\"on\";s:28:\"tax_product_tag_bulk_editing\";i:0;s:31:\"remove_product_cat_snippet_data\";s:2:\"on\";s:31:\"remove_product_tag_snippet_data\";s:2:\"on\";}','auto');
INSERT INTO `wp_options` VALUES (347,'rank-math-options-sitemap','a:19:{s:14:\"items_per_page\";i:200;s:14:\"include_images\";s:2:\"on\";s:22:\"include_featured_image\";s:3:\"off\";s:13:\"exclude_roles\";a:4:{i:0;s:11:\"contributor\";i:1;s:10:\"subscriber\";i:2;s:8:\"customer\";i:3;s:12:\"shop_manager\";}s:12:\"html_sitemap\";s:2:\"on\";s:20:\"html_sitemap_display\";s:9:\"shortcode\";s:17:\"html_sitemap_sort\";s:9:\"published\";s:23:\"html_sitemap_seo_titles\";s:6:\"titles\";s:15:\"authors_sitemap\";s:2:\"on\";s:15:\"pt_post_sitemap\";s:2:\"on\";s:15:\"pt_page_sitemap\";s:2:\"on\";s:21:\"pt_attachment_sitemap\";s:3:\"off\";s:18:\"pt_product_sitemap\";s:2:\"on\";s:20:\"pt_web-story_sitemap\";s:3:\"off\";s:20:\"tax_category_sitemap\";s:2:\"on\";s:20:\"tax_post_tag_sitemap\";s:3:\"off\";s:23:\"tax_product_cat_sitemap\";s:3:\"off\";s:23:\"tax_product_tag_sitemap\";s:3:\"off\";s:13:\"exclude_posts\";s:2:\"71\";}','auto');
INSERT INTO `wp_options` VALUES (348,'rank-math-options-instant-indexing','a:2:{s:15:\"bing_post_types\";a:2:{i:0;s:4:\"post\";i:1;s:4:\"page\";}s:16:\"indexnow_api_key\";s:32:\"7c5c33aacabe4445b4200b4dc3acc3cf\";}','auto');
INSERT INTO `wp_options` VALUES (351,'rank_math_version','1.0.285','auto');
INSERT INTO `wp_options` VALUES (352,'rank_math_db_version','1','auto');
INSERT INTO `wp_options` VALUES (353,'rank_math_install_date','1798243275','auto');
INSERT INTO `wp_options` VALUES (357,'ht_ctc_othersettings','a:16:{s:7:\"an_type\";s:12:\"no-animation\";s:8:\"an_delay\";s:1:\"0\";s:6:\"an_itr\";s:1:\"1\";s:11:\"show_effect\";s:6:\"corner\";s:3:\"amp\";s:1:\"1\";s:4:\"g_an\";s:3:\"ga4\";s:15:\"g_an_event_name\";s:13:\"click to chat\";s:11:\"g_an_params\";a:3:{i:0;a:2:{s:3:\"key\";s:6:\"number\";s:5:\"value\";s:8:\"{number}\";}i:1;a:2:{s:3:\"key\";s:5:\"title\";s:5:\"value\";s:7:\"{title}\";}i:2;a:2:{s:3:\"key\";s:3:\"url\";s:5:\"value\";s:5:\"{url}\";}}s:3:\"gtm\";s:1:\"1\";s:14:\"gtm_event_name\";s:13:\"Click to Chat\";s:10:\"gtm_params\";a:5:{i:0;a:2:{s:3:\"key\";s:4:\"type\";s:5:\"value\";s:4:\"chat\";}i:1;a:2:{s:3:\"key\";s:6:\"number\";s:5:\"value\";s:8:\"{number}\";}i:2;a:2:{s:3:\"key\";s:5:\"title\";s:5:\"value\";s:7:\"{title}\";}i:3;a:2:{s:3:\"key\";s:3:\"url\";s:5:\"value\";s:5:\"{url}\";}i:4;a:2:{s:3:\"key\";s:3:\"ref\";s:5:\"value\";s:14:\"dataLayer push\";}}s:8:\"fb_pixel\";s:1:\"1\";s:16:\"pixel_event_type\";s:11:\"trackCustom\";s:23:\"pixel_custom_event_name\";s:27:\"Click to Chat by HoliThemes\";s:25:\"pixel_standard_event_name\";s:4:\"Lead\";s:12:\"pixel_params\";a:4:{i:0;a:2:{s:3:\"key\";s:8:\"Category\";s:5:\"value\";s:26:\"Click to Chat for WhatsApp\";}i:1;a:2:{s:3:\"key\";s:2:\"ID\";s:5:\"value\";s:8:\"{number}\";}i:2;a:2:{s:3:\"key\";s:5:\"Title\";s:5:\"value\";s:7:\"{title}\";}i:3;a:2:{s:3:\"key\";s:3:\"URL\";s:5:\"value\";s:5:\"{url}\";}}}','auto');
INSERT INTO `wp_options` VALUES (358,'ht_ctc_chat_options','a:19:{s:2:\"cc\";s:2:\"92\";s:3:\"num\";s:10:\"3000000000\";s:6:\"number\";s:12:\"923000000000\";s:10:\"pre_filled\";s:70:\"Hi ShineDrive, I want to place an order / ask about a product: {title}\";s:14:\"call_to_action\";s:12:\"Chat with us\";s:13:\"style_desktop\";s:1:\"2\";s:12:\"style_mobile\";s:1:\"2\";s:6:\"side_1\";s:6:\"bottom\";s:12:\"side_1_value\";s:4:\"15px\";s:6:\"side_2\";s:5:\"right\";s:12:\"side_2_value\";s:4:\"15px\";s:13:\"mobile_side_1\";s:6:\"bottom\";s:19:\"mobile_side_1_value\";s:4:\"10px\";s:13:\"mobile_side_2\";s:5:\"right\";s:19:\"mobile_side_2_value\";s:4:\"10px\";s:13:\"same_settings\";s:1:\"1\";s:15:\"display_desktop\";s:4:\"show\";s:14:\"display_mobile\";s:4:\"show\";s:7:\"display\";a:1:{s:14:\"global_display\";s:4:\"show\";}}','auto');
INSERT INTO `wp_options` VALUES (359,'ht_ctc_plugin_details','a:11:{s:7:\"version\";s:4:\"4.49\";s:13:\"first_version\";s:4:\"4.49\";s:18:\"first_install_time\";i:1798225289;s:2:\"v3\";i:1798225289;s:6:\"v3_3_3\";i:1798225289;s:6:\"v3_3_5\";i:1798225289;s:5:\"v3_23\";i:1798225289;s:5:\"v3_31\";i:1798225289;s:5:\"v4_34\";i:1798225289;s:5:\"v4_36\";i:1798225289;s:5:\"v4_41\";i:1798225289;}','auto');
INSERT INTO `wp_options` VALUES (362,'wp_mail_logging_activated_time','1798225298','auto');
INSERT INTO `wp_options` VALUES (363,'wp_mail_logging_db_version','2','off');
INSERT INTO `wp_options` VALUES (364,'WPML_Plugin__version','1.17.1','auto');
INSERT INTO `wp_options` VALUES (369,'action_scheduler_lock_async-request-runner','6b2ed49d87dd94.40932797|1798231257','no');
INSERT INTO `wp_options` VALUES (370,'woocommerce_admin_notices','a:0:{}','auto');
INSERT INTO `wp_options` VALUES (373,'stellar_schema_version_viewport_hashes','1.0.5','auto');
INSERT INTO `wp_options` VALUES (374,'stellar_schema_version_optimizer','2.0.5','auto');
INSERT INTO `wp_options` VALUES (375,'stellar_schema_version_design_tokens','1.0.0','auto');
INSERT INTO `wp_options` VALUES (376,'stellar_schema_version_design_tokens_history','1.0.0','auto');
INSERT INTO `wp_options` VALUES (377,'kadence_blocks_schema_version','1','auto');
INSERT INTO `wp_options` VALUES (378,'woocommerce_maxmind_geolocation_settings','a:1:{s:15:\"database_prefix\";s:32:\"QVOVkV6qmOrB3YxKJlSoHWte5waE2WB6\";}','on');
INSERT INTO `wp_options` VALUES (380,'widget_woocommerce_widget_cart','a:1:{s:12:\"_multiwidget\";i:1;}','auto');
INSERT INTO `wp_options` VALUES (381,'widget_woocommerce_layered_nav_filters','a:1:{s:12:\"_multiwidget\";i:1;}','auto');
INSERT INTO `wp_options` VALUES (382,'widget_woocommerce_layered_nav','a:1:{s:12:\"_multiwidget\";i:1;}','auto');
INSERT INTO `wp_options` VALUES (383,'widget_woocommerce_price_filter','a:2:{i:1;a:1:{s:5:\"title\";s:15:\"Filter by price\";}s:12:\"_multiwidget\";i:1;}','auto');
INSERT INTO `wp_options` VALUES (384,'widget_woocommerce_product_categories','a:1:{s:12:\"_multiwidget\";i:1;}','auto');
INSERT INTO `wp_options` VALUES (385,'widget_woocommerce_product_search','a:1:{s:12:\"_multiwidget\";i:1;}','auto');
INSERT INTO `wp_options` VALUES (386,'widget_woocommerce_product_tag_cloud','a:1:{s:12:\"_multiwidget\";i:1;}','auto');
INSERT INTO `wp_options` VALUES (387,'widget_woocommerce_products','a:1:{s:12:\"_multiwidget\";i:1;}','auto');
INSERT INTO `wp_options` VALUES (388,'widget_woocommerce_recently_viewed_products','a:1:{s:12:\"_multiwidget\";i:1;}','auto');
INSERT INTO `wp_options` VALUES (389,'widget_woocommerce_top_rated_products','a:1:{s:12:\"_multiwidget\";i:1;}','auto');
INSERT INTO `wp_options` VALUES (390,'widget_woocommerce_recent_reviews','a:1:{s:12:\"_multiwidget\";i:1;}','auto');
INSERT INTO `wp_options` VALUES (391,'widget_woocommerce_rating_filter','a:1:{s:12:\"_multiwidget\";i:1;}','auto');
INSERT INTO `wp_options` VALUES (392,'widget_wc_brands_brand_description','a:1:{s:12:\"_multiwidget\";i:1;}','auto');
INSERT INTO `wp_options` VALUES (393,'widget_woocommerce_brand_nav','a:1:{s:12:\"_multiwidget\";i:1;}','auto');
INSERT INTO `wp_options` VALUES (394,'widget_wc_brands_brand_thumbnails','a:1:{s:12:\"_multiwidget\";i:1;}','auto');
INSERT INTO `wp_options` VALUES (396,'stellarwp_telemetry_last_send','','auto');
INSERT INTO `wp_options` VALUES (397,'stellarwp_telemetry','a:1:{s:7:\"plugins\";a:1:{s:14:\"kadence-blocks\";a:2:{s:7:\"wp_slug\";s:33:\"kadence-blocks/kadence-blocks.php\";s:5:\"optin\";b:0;}}}','auto');
INSERT INTO `wp_options` VALUES (398,'stellarwp_telemetry_kadence-blocks_show_optin','1','auto');
INSERT INTO `wp_options` VALUES (399,'kadence_blocks_colors','{\"palette\":[{\"color\":\"#1E6FD9\",\"name\":\"Brand Primary\",\"slug\":\"palette1\"},{\"color\":\"#1450A3\",\"name\":\"Brand Secondary\",\"slug\":\"palette2\"},{\"color\":\"#111827\",\"name\":\"Neutral 900\",\"slug\":\"palette3\"},{\"color\":\"#1F2933\",\"name\":\"Neutral 700\",\"slug\":\"palette4\"},{\"color\":\"#4B5563\",\"name\":\"Neutral 600\",\"slug\":\"palette5\"},{\"color\":\"#6B7280\",\"name\":\"Neutral 500\",\"slug\":\"palette6\"},{\"color\":\"#E5EAF0\",\"name\":\"Neutral 100\",\"slug\":\"palette7\"},{\"color\":\"#F4F6F8\",\"name\":\"Neutral 50\",\"slug\":\"palette8\"},{\"color\":\"#FFFFFF\",\"name\":\"Neutral 0\",\"slug\":\"palette9\"},{\"color\":\"#FFFFFF\",\"name\":\"Complement\",\"slug\":\"palette10\"},{\"color\":\"#13612e\",\"name\":\"Success\",\"slug\":\"palette11\"},{\"color\":\"#1159af\",\"name\":\"Info\",\"slug\":\"palette12\"},{\"color\":\"#b82105\",\"name\":\"Alert\",\"slug\":\"palette13\"},{\"color\":\"#f7630c\",\"name\":\"Warning\",\"slug\":\"palette14\"},{\"color\":\"#f5a524\",\"name\":\"Rating\",\"slug\":\"palette15\"}],\"override\":false}','on');
INSERT INTO `wp_options` VALUES (400,'kadence_blocks_design_tokens_palette_sync','3.9.5:default:-b55f5e50ee60d8d33885cc314916e39f-9044142924ff20ad58fecba154771f7c','on');
INSERT INTO `wp_options` VALUES (402,'finished_updating_comment_type','1','auto');
INSERT INTO `wp_options` VALUES (403,'wc_variation_gallery_migration_completed_at','1798225311','auto');
INSERT INTO `wp_options` VALUES (404,'jetpack_options','a:1:{s:14:\"last_heartbeat\";i:1798225311;}','auto');
INSERT INTO `wp_options` VALUES (405,'rank_math_notifications','a:0:{}','auto');
INSERT INTO `wp_options` VALUES (412,'woocommerce_admin_pes_incentive_woopayments_store_had_woopayments','no','auto');
INSERT INTO `wp_options` VALUES (413,'woocommerce_admin_pes_incentive_woopayments_store_had_woopayments_version','2','auto');
INSERT INTO `wp_options` VALUES (416,'woocommerce_gateway_order','a:5:{s:18:\"_wc_pes_mastercard\";i:0;s:33:\"_wc_offline_payment_methods_group\";i:1;s:3:\"cod\";i:2;s:4:\"bacs\";i:3;s:6:\"cheque\";i:4;}','auto');
INSERT INTO `wp_options` VALUES (420,'woocommerce_hooked_blocks_version','11.4.1','auto');
INSERT INTO `wp_options` VALUES (421,'woocommerce_custom_orders_table_created','yes','auto');
INSERT INTO `wp_options` VALUES (422,'woocommerce_coming_soon','no','auto');
INSERT INTO `wp_options` VALUES (423,'woocommerce_store_pages_only','no','auto');
INSERT INTO `wp_options` VALUES (424,'woocommerce_email_improvements_enabled_count','1','auto');
INSERT INTO `wp_options` VALUES (425,'woocommerce_email_improvements_first_enabled_at','2026-12-25 19:02:03','auto');
INSERT INTO `wp_options` VALUES (426,'woocommerce_email_improvements_last_enabled_at','2026-12-25 19:02:03','auto');
INSERT INTO `wp_options` VALUES (427,'woocommerce_email_improvements_default_enabled','yes','auto');
INSERT INTO `wp_options` VALUES (428,'woocommerce_customer_stock_notifications_allow_signups','yes','auto');
INSERT INTO `wp_options` VALUES (429,'woocommerce_analytics_scheduled_import','yes','auto');
INSERT INTO `wp_options` VALUES (430,'woocommerce_admin_scheduler_last_processed_order_modified_date','2026-12-25 19:04:35','off');
INSERT INTO `wp_options` VALUES (431,'woocommerce_admin_scheduler_last_processed_order_id','0','off');
INSERT INTO `wp_options` VALUES (432,'woocommerce_use_legacy_get_variations_price_hash','no','on');
INSERT INTO `wp_options` VALUES (433,'woocommerce_feature_ucp_enabled','yes','on');
INSERT INTO `wp_options` VALUES (434,'woocommerce_initial_installed_version','11.4.1','off');
INSERT INTO `wp_options` VALUES (435,'kadenceblocks_data_settings','a:4:{s:10:\"db_version\";i:0;s:15:\"version_history\";a:1:{i:0;s:3:\"new\";}s:13:\"prior_version\";s:3:\"new\";s:15:\"current_version\";s:5:\"3.9.5\";}','auto');
INSERT INTO `wp_options` VALUES (436,'wc_blocks_db_schema_version','260','auto');
INSERT INTO `wp_options` VALUES (437,'wc_remote_inbox_notifications_stored_state','O:8:\"stdClass\":2:{s:22:\"there_were_no_products\";b:1;s:22:\"there_are_now_products\";b:0;}','off');
INSERT INTO `wp_options` VALUES (438,'woocommerce_checkout_phone_field','required','auto');
INSERT INTO `wp_options` VALUES (439,'woocommerce_checkout_company_field','hidden','auto');
INSERT INTO `wp_options` VALUES (440,'woocommerce_checkout_address_2_field','optional','auto');
INSERT INTO `wp_options` VALUES (442,'current_theme','Kadence','auto');
INSERT INTO `wp_options` VALUES (443,'theme_mods_kadence','a:92:{i:0;b:0;s:18:\"nav_menu_locations\";a:2:{s:7:\"primary\";i:28;s:6:\"mobile\";i:28;}s:15:\"initial_version\";s:7:\"1.6.0.2\";s:18:\"custom_css_post_id\";i:100;s:11:\"custom_logo\";i:38;s:11:\"logo_layout\";a:2:{s:7:\"include\";a:3:{s:6:\"mobile\";s:9:\"logo_only\";s:6:\"tablet\";s:9:\"logo_only\";s:7:\"desktop\";s:9:\"logo_only\";}s:6:\"layout\";a:3:{s:6:\"mobile\";s:0:\"\";s:6:\"tablet\";s:0:\"\";s:7:\"desktop\";s:8:\"standard\";}}s:10:\"logo_width\";a:2:{s:4:\"size\";a:3:{s:6:\"mobile\";i:150;s:6:\"tablet\";i:160;s:7:\"desktop\";i:190;}s:4:\"unit\";a:3:{s:6:\"mobile\";s:2:\"px\";s:6:\"tablet\";s:2:\"px\";s:7:\"desktop\";s:2:\"px\";}}s:9:\"base_font\";a:7:{s:4:\"size\";a:2:{s:7:\"desktop\";i:16;s:6:\"mobile\";i:15;}s:10:\"lineHeight\";a:1:{s:7:\"desktop\";d:1.65;}s:6:\"family\";s:5:\"Inter\";s:6:\"google\";b:1;s:6:\"weight\";s:3:\"400\";s:7:\"variant\";s:7:\"regular\";s:5:\"color\";s:8:\"palette5\";}s:12:\"heading_font\";a:4:{s:6:\"family\";s:7:\"Poppins\";s:6:\"google\";b:1;s:6:\"weight\";s:3:\"700\";s:7:\"variant\";s:3:\"700\";}s:7:\"h1_font\";a:7:{s:4:\"size\";a:2:{s:7:\"desktop\";i:44;s:6:\"mobile\";i:30;}s:10:\"lineHeight\";a:1:{s:7:\"desktop\";d:1.2;}s:6:\"family\";s:7:\"inherit\";s:6:\"google\";b:0;s:6:\"weight\";s:3:\"700\";s:7:\"variant\";s:3:\"700\";s:5:\"color\";s:8:\"palette3\";}s:7:\"h2_font\";a:7:{s:4:\"size\";a:2:{s:7:\"desktop\";i:34;s:6:\"mobile\";i:26;}s:10:\"lineHeight\";a:1:{s:7:\"desktop\";d:1.25;}s:6:\"family\";s:7:\"inherit\";s:6:\"google\";b:0;s:6:\"weight\";s:3:\"700\";s:7:\"variant\";s:3:\"700\";s:5:\"color\";s:8:\"palette3\";}s:7:\"h3_font\";a:7:{s:4:\"size\";a:2:{s:7:\"desktop\";i:22;s:6:\"mobile\";i:19;}s:10:\"lineHeight\";a:1:{s:7:\"desktop\";d:1.35;}s:6:\"family\";s:7:\"inherit\";s:6:\"google\";b:0;s:6:\"weight\";s:3:\"700\";s:7:\"variant\";s:3:\"700\";s:5:\"color\";s:8:\"palette3\";}s:7:\"h4_font\";a:7:{s:4:\"size\";a:2:{s:7:\"desktop\";i:19;s:6:\"mobile\";i:17;}s:10:\"lineHeight\";a:1:{s:7:\"desktop\";d:1.4;}s:6:\"family\";s:7:\"inherit\";s:6:\"google\";b:0;s:6:\"weight\";s:3:\"700\";s:7:\"variant\";s:3:\"700\";s:5:\"color\";s:8:\"palette3\";}s:16:\"load_fonts_local\";b:0;s:21:\"buttons_border_radius\";a:2:{s:4:\"size\";a:3:{s:6:\"mobile\";s:0:\"\";s:6:\"tablet\";s:0:\"\";s:7:\"desktop\";i:10;}s:4:\"unit\";a:3:{s:6:\"mobile\";s:2:\"px\";s:6:\"tablet\";s:2:\"px\";s:7:\"desktop\";s:2:\"px\";}}s:15:\"buttons_padding\";a:3:{s:4:\"size\";a:1:{s:7:\"desktop\";a:4:{i:0;i:14;i:1;i:26;i:2;i:14;i:3;i:26;}}s:4:\"unit\";a:1:{s:7:\"desktop\";s:2:\"px\";}s:6:\"locked\";a:1:{s:7:\"desktop\";b:0;}}s:18:\"buttons_typography\";a:6:{s:4:\"size\";a:1:{s:7:\"desktop\";i:15;}s:10:\"lineHeight\";a:1:{s:7:\"desktop\";s:0:\"\";}s:6:\"family\";s:7:\"inherit\";s:6:\"google\";b:0;s:6:\"weight\";s:3:\"600\";s:7:\"variant\";s:3:\"600\";}s:15:\"site_background\";a:1:{s:7:\"desktop\";a:1:{s:5:\"color\";s:8:\"palette9\";}}s:18:\"content_background\";a:1:{s:7:\"desktop\";a:1:{s:5:\"color\";s:8:\"palette9\";}}s:13:\"content_width\";a:2:{s:4:\"size\";i:1240;s:4:\"unit\";s:2:\"px\";}s:20:\"header_desktop_items\";a:3:{s:3:\"top\";a:5:{s:8:\"top_left\";a:1:{i:0;s:4:\"html\";}s:15:\"top_left_center\";a:0:{}s:10:\"top_center\";a:0:{}s:16:\"top_right_center\";a:0:{}s:9:\"top_right\";a:1:{i:0;s:6:\"social\";}}s:4:\"main\";a:5:{s:9:\"main_left\";a:1:{i:0;s:4:\"logo\";}s:16:\"main_left_center\";a:0:{}s:11:\"main_center\";a:1:{i:0;s:10:\"navigation\";}s:17:\"main_right_center\";a:0:{}s:10:\"main_right\";a:2:{i:0;s:6:\"search\";i:1;s:4:\"cart\";}}s:6:\"bottom\";a:5:{s:11:\"bottom_left\";a:0:{}s:18:\"bottom_left_center\";a:0:{}s:13:\"bottom_center\";a:0:{}s:19:\"bottom_right_center\";a:0:{}s:12:\"bottom_right\";a:0:{}}}s:19:\"header_mobile_items\";a:4:{s:5:\"popup\";a:1:{s:13:\"popup_content\";a:2:{i:0;s:17:\"mobile-navigation\";i:1;s:13:\"mobile-social\";}}s:3:\"top\";a:3:{s:8:\"top_left\";a:0:{}s:10:\"top_center\";a:1:{i:0;s:11:\"mobile-html\";}s:9:\"top_right\";a:0:{}}s:4:\"main\";a:3:{s:9:\"main_left\";a:1:{i:0;s:11:\"mobile-logo\";}s:11:\"main_center\";a:0:{}s:10:\"main_right\";a:3:{i:0;s:6:\"search\";i:1;s:11:\"mobile-cart\";i:2;s:12:\"popup-toggle\";}}s:6:\"bottom\";a:3:{s:11:\"bottom_left\";a:0:{}s:13:\"bottom_center\";a:0:{}s:12:\"bottom_right\";a:0:{}}}s:17:\"header_top_height\";a:2:{s:4:\"size\";a:3:{s:6:\"mobile\";i:34;s:6:\"tablet\";i:34;s:7:\"desktop\";i:38;}s:4:\"unit\";a:3:{s:6:\"mobile\";s:2:\"px\";s:6:\"tablet\";s:2:\"px\";s:7:\"desktop\";s:2:\"px\";}}s:21:\"header_top_background\";a:1:{s:7:\"desktop\";a:1:{s:5:\"color\";s:8:\"palette4\";}}s:18:\"header_main_height\";a:2:{s:4:\"size\";a:3:{s:6:\"mobile\";i:64;s:6:\"tablet\";i:70;s:7:\"desktop\";i:80;}s:4:\"unit\";a:3:{s:6:\"mobile\";s:2:\"px\";s:6:\"tablet\";s:2:\"px\";s:7:\"desktop\";s:2:\"px\";}}s:22:\"header_main_background\";a:1:{s:7:\"desktop\";a:1:{s:5:\"color\";s:8:\"palette9\";}}s:25:\"header_main_bottom_border\";a:1:{s:7:\"desktop\";a:4:{s:5:\"width\";i:1;s:4:\"unit\";s:2:\"px\";s:5:\"style\";s:5:\"solid\";s:5:\"color\";s:8:\"palette7\";}}s:19:\"header_html_content\";s:114:\"🚚 Delivery across Lahore &nbsp;·&nbsp; 💵 Cash on Delivery &nbsp;·&nbsp; Free Lahore delivery over Rs 3,000\";s:19:\"mobile_html_content\";s:40:\"💵 Cash on Delivery · Lahore delivery\";s:22:\"header_html_typography\";a:7:{s:4:\"size\";a:1:{s:7:\"desktop\";i:13;}s:10:\"lineHeight\";a:1:{s:7:\"desktop\";s:0:\"\";}s:6:\"family\";s:7:\"inherit\";s:6:\"google\";b:0;s:6:\"weight\";s:3:\"500\";s:7:\"variant\";s:3:\"500\";s:5:\"color\";s:8:\"palette9\";}s:22:\"mobile_html_typography\";a:7:{s:4:\"size\";a:1:{s:7:\"desktop\";i:12;}s:10:\"lineHeight\";a:1:{s:7:\"desktop\";s:0:\"\";}s:6:\"family\";s:7:\"inherit\";s:6:\"google\";b:0;s:6:\"weight\";s:3:\"500\";s:7:\"variant\";s:3:\"500\";s:5:\"color\";s:8:\"palette9\";}s:13:\"header_sticky\";s:4:\"main\";s:20:\"mobile_header_sticky\";s:4:\"main\";s:24:\"primary_navigation_style\";s:9:\"underline\";s:29:\"primary_navigation_typography\";a:6:{s:4:\"size\";a:1:{s:7:\"desktop\";i:15;}s:10:\"lineHeight\";a:1:{s:7:\"desktop\";s:0:\"\";}s:6:\"family\";s:7:\"inherit\";s:6:\"google\";b:0;s:6:\"weight\";s:3:\"600\";s:7:\"variant\";s:3:\"600\";}s:24:\"primary_navigation_color\";a:3:{s:5:\"color\";s:8:\"palette4\";s:5:\"hover\";s:8:\"palette1\";s:6:\"active\";s:8:\"palette1\";}s:17:\"header_cart_style\";s:4:\"link\";s:22:\"header_cart_show_total\";b:1;s:17:\"header_cart_label\";s:0:\"\";s:16:\"header_cart_icon\";s:13:\"shopping-cart\";s:19:\"header_search_style\";s:7:\"default\";s:19:\"header_social_items\";a:1:{s:5:\"items\";a:4:{i:0;a:8:{s:2:\"id\";s:9:\"instagram\";s:7:\"enabled\";b:1;s:6:\"source\";s:4:\"icon\";s:3:\"url\";s:22:\"https://instagram.com/\";s:7:\"imageid\";s:0:\"\";s:5:\"width\";i:24;s:4:\"icon\";s:9:\"instagram\";s:5:\"label\";s:9:\"Instagram\";}i:1;a:8:{s:2:\"id\";s:8:\"facebook\";s:7:\"enabled\";b:1;s:6:\"source\";s:4:\"icon\";s:3:\"url\";s:21:\"https://facebook.com/\";s:7:\"imageid\";s:0:\"\";s:5:\"width\";i:24;s:4:\"icon\";s:8:\"facebook\";s:5:\"label\";s:8:\"Facebook\";}i:2;a:8:{s:2:\"id\";s:6:\"tiktok\";s:7:\"enabled\";b:1;s:6:\"source\";s:4:\"icon\";s:3:\"url\";s:19:\"https://tiktok.com/\";s:7:\"imageid\";s:0:\"\";s:5:\"width\";i:24;s:4:\"icon\";s:6:\"tiktok\";s:5:\"label\";s:6:\"TikTok\";}i:3;a:8:{s:2:\"id\";s:8:\"whatsapp\";s:7:\"enabled\";b:1;s:6:\"source\";s:4:\"icon\";s:3:\"url\";s:26:\"https://wa.me/923000000000\";s:7:\"imageid\";s:0:\"\";s:5:\"width\";i:24;s:4:\"icon\";s:8:\"whatsapp\";s:5:\"label\";s:8:\"WhatsApp\";}}}s:19:\"header_social_color\";a:2:{s:5:\"color\";s:8:\"palette9\";s:5:\"hover\";s:8:\"palette1\";}s:23:\"header_social_icon_size\";a:2:{s:4:\"size\";i:15;s:4:\"unit\";s:2:\"px\";}s:19:\"header_social_style\";s:7:\"outline\";s:26:\"header_mobile_social_items\";a:1:{s:5:\"items\";a:4:{i:0;a:8:{s:2:\"id\";s:9:\"instagram\";s:7:\"enabled\";b:1;s:6:\"source\";s:4:\"icon\";s:3:\"url\";s:22:\"https://instagram.com/\";s:7:\"imageid\";s:0:\"\";s:5:\"width\";i:24;s:4:\"icon\";s:9:\"instagram\";s:5:\"label\";s:9:\"Instagram\";}i:1;a:8:{s:2:\"id\";s:8:\"facebook\";s:7:\"enabled\";b:1;s:6:\"source\";s:4:\"icon\";s:3:\"url\";s:21:\"https://facebook.com/\";s:7:\"imageid\";s:0:\"\";s:5:\"width\";i:24;s:4:\"icon\";s:8:\"facebook\";s:5:\"label\";s:8:\"Facebook\";}i:2;a:8:{s:2:\"id\";s:6:\"tiktok\";s:7:\"enabled\";b:1;s:6:\"source\";s:4:\"icon\";s:3:\"url\";s:19:\"https://tiktok.com/\";s:7:\"imageid\";s:0:\"\";s:5:\"width\";i:24;s:4:\"icon\";s:6:\"tiktok\";s:5:\"label\";s:6:\"TikTok\";}i:3;a:8:{s:2:\"id\";s:8:\"whatsapp\";s:7:\"enabled\";b:1;s:6:\"source\";s:4:\"icon\";s:3:\"url\";s:26:\"https://wa.me/923000000000\";s:7:\"imageid\";s:0:\"\";s:5:\"width\";i:24;s:4:\"icon\";s:8:\"whatsapp\";s:5:\"label\";s:8:\"WhatsApp\";}}}s:19:\"footer_social_items\";a:1:{s:5:\"items\";a:4:{i:0;a:8:{s:2:\"id\";s:9:\"instagram\";s:7:\"enabled\";b:1;s:6:\"source\";s:4:\"icon\";s:3:\"url\";s:22:\"https://instagram.com/\";s:7:\"imageid\";s:0:\"\";s:5:\"width\";i:24;s:4:\"icon\";s:9:\"instagram\";s:5:\"label\";s:9:\"Instagram\";}i:1;a:8:{s:2:\"id\";s:8:\"facebook\";s:7:\"enabled\";b:1;s:6:\"source\";s:4:\"icon\";s:3:\"url\";s:21:\"https://facebook.com/\";s:7:\"imageid\";s:0:\"\";s:5:\"width\";i:24;s:4:\"icon\";s:8:\"facebook\";s:5:\"label\";s:8:\"Facebook\";}i:2;a:8:{s:2:\"id\";s:6:\"tiktok\";s:7:\"enabled\";b:1;s:6:\"source\";s:4:\"icon\";s:3:\"url\";s:19:\"https://tiktok.com/\";s:7:\"imageid\";s:0:\"\";s:5:\"width\";i:24;s:4:\"icon\";s:6:\"tiktok\";s:5:\"label\";s:6:\"TikTok\";}i:3;a:8:{s:2:\"id\";s:8:\"whatsapp\";s:7:\"enabled\";b:1;s:6:\"source\";s:4:\"icon\";s:3:\"url\";s:26:\"https://wa.me/923000000000\";s:7:\"imageid\";s:0:\"\";s:5:\"width\";i:24;s:4:\"icon\";s:8:\"whatsapp\";s:5:\"label\";s:8:\"WhatsApp\";}}}s:19:\"footer_social_color\";a:2:{s:5:\"color\";s:8:\"palette9\";s:5:\"hover\";s:8:\"palette1\";}s:19:\"footer_social_style\";s:7:\"outline\";s:19:\"footer_social_title\";s:0:\"\";s:13:\"facebook_link\";s:21:\"https://facebook.com/\";s:14:\"instagram_link\";s:22:\"https://instagram.com/\";s:11:\"tiktok_link\";s:19:\"https://tiktok.com/\";s:13:\"whatsapp_link\";s:26:\"https://wa.me/923000000000\";s:12:\"footer_items\";a:3:{s:3:\"top\";a:5:{s:5:\"top_1\";a:0:{}s:5:\"top_2\";a:0:{}s:5:\"top_3\";a:0:{}s:5:\"top_4\";a:0:{}s:5:\"top_5\";a:0:{}}s:6:\"middle\";a:5:{s:8:\"middle_1\";a:1:{i:0;s:14:\"footer-widget1\";}s:8:\"middle_2\";a:1:{i:0;s:14:\"footer-widget2\";}s:8:\"middle_3\";a:1:{i:0;s:14:\"footer-widget3\";}s:8:\"middle_4\";a:1:{i:0;s:14:\"footer-widget4\";}s:8:\"middle_5\";a:0:{}}s:6:\"bottom\";a:5:{s:8:\"bottom_1\";a:1:{i:0;s:11:\"footer-html\";}s:8:\"bottom_2\";a:1:{i:0;s:13:\"footer-social\";}s:8:\"bottom_3\";a:0:{}s:8:\"bottom_4\";a:0:{}s:8:\"bottom_5\";a:0:{}}}s:21:\"footer_middle_columns\";s:1:\"4\";s:20:\"footer_middle_layout\";a:3:{s:6:\"mobile\";s:3:\"row\";s:6:\"tablet\";s:9:\"left-half\";s:7:\"desktop\";s:10:\"left-forty\";}s:21:\"footer_bottom_columns\";s:1:\"2\";s:20:\"footer_bottom_layout\";a:3:{s:6:\"mobile\";s:3:\"row\";s:6:\"tablet\";s:0:\"\";s:7:\"desktop\";s:5:\"equal\";}s:22:\"footer_wrap_background\";a:1:{s:7:\"desktop\";a:1:{s:5:\"color\";s:8:\"palette3\";}}s:24:\"footer_middle_background\";a:1:{s:7:\"desktop\";a:1:{s:5:\"color\";s:8:\"palette3\";}}s:24:\"footer_bottom_background\";a:1:{s:7:\"desktop\";a:1:{s:5:\"color\";s:7:\"#0B111A\";}}s:26:\"footer_middle_widget_title\";a:7:{s:4:\"size\";a:1:{s:7:\"desktop\";i:16;}s:10:\"lineHeight\";a:1:{s:7:\"desktop\";s:0:\"\";}s:6:\"family\";s:7:\"inherit\";s:6:\"google\";b:0;s:6:\"weight\";s:3:\"700\";s:7:\"variant\";s:3:\"700\";s:5:\"color\";s:8:\"palette9\";}s:28:\"footer_middle_widget_content\";a:7:{s:4:\"size\";a:1:{s:7:\"desktop\";i:14;}s:10:\"lineHeight\";a:1:{s:7:\"desktop\";s:0:\"\";}s:6:\"family\";s:7:\"inherit\";s:6:\"google\";b:0;s:6:\"weight\";s:0:\"\";s:7:\"variant\";s:0:\"\";s:5:\"color\";s:7:\"#C3CAD5\";}s:25:\"footer_middle_link_colors\";a:2:{s:5:\"color\";s:7:\"#C3CAD5\";s:5:\"hover\";s:8:\"palette9\";}s:24:\"footer_middle_link_style\";s:6:\"noline\";s:19:\"footer_html_content\";s:114:\"© {year} {site-title}. All rights reserved. &nbsp;·&nbsp; Demo store — prices and product details are samples.\";s:22:\"footer_html_typography\";a:7:{s:4:\"size\";a:1:{s:7:\"desktop\";i:13;}s:10:\"lineHeight\";a:1:{s:7:\"desktop\";s:0:\"\";}s:6:\"family\";s:7:\"inherit\";s:6:\"google\";b:0;s:6:\"weight\";s:0:\"\";s:7:\"variant\";s:0:\"\";s:5:\"color\";s:7:\"#9AA4B2\";}s:19:\"footer_social_align\";a:3:{s:6:\"mobile\";s:6:\"center\";s:6:\"tablet\";s:0:\"\";s:7:\"desktop\";s:5:\"right\";}s:17:\"footer_html_align\";a:3:{s:6:\"mobile\";s:6:\"center\";s:6:\"tablet\";s:0:\"\";s:7:\"desktop\";s:4:\"left\";}s:22:\"product_archive_layout\";s:4:\"left\";s:26:\"product_archive_sidebar_id\";s:15:\"sidebar-primary\";s:23:\"product_archive_columns\";s:1:\"3\";s:21:\"product_archive_style\";s:14:\"action-visible\";s:28:\"product_archive_button_style\";s:6:\"button\";s:34:\"product_archive_image_hover_switch\";s:4:\"none\";s:28:\"product_archive_title_layout\";s:5:\"above\";s:32:\"product_archive_title_background\";a:1:{s:7:\"desktop\";a:1:{s:5:\"color\";s:8:\"palette8\";}}s:28:\"product_archive_title_height\";a:2:{s:4:\"size\";a:3:{s:6:\"mobile\";i:140;s:6:\"tablet\";i:160;s:7:\"desktop\";i:200;}s:4:\"unit\";a:3:{s:6:\"mobile\";s:2:\"px\";s:6:\"tablet\";s:2:\"px\";s:7:\"desktop\";s:2:\"px\";}}s:14:\"product_layout\";s:6:\"normal\";s:17:\"product_tab_style\";s:6:\"center\";s:15:\"custom_quantity\";b:1;s:21:\"product_content_style\";s:7:\"unboxed\";s:29:\"product_archive_content_style\";s:7:\"unboxed\";s:18:\"page_content_style\";s:7:\"unboxed\";s:26:\"post_archive_content_style\";s:5:\"boxed\";s:17:\"page_title_layout\";s:5:\"above\";s:21:\"page_title_background\";a:1:{s:7:\"desktop\";a:1:{s:5:\"color\";s:8:\"palette8\";}}s:17:\"page_title_height\";a:2:{s:4:\"size\";a:3:{s:6:\"mobile\";i:120;s:6:\"tablet\";i:140;s:7:\"desktop\";i:180;}s:4:\"unit\";a:3:{s:6:\"mobile\";s:2:\"px\";s:6:\"tablet\";s:2:\"px\";s:7:\"desktop\";s:2:\"px\";}}s:19:\"page_title_elements\";a:2:{i:0;s:10:\"breadcrumb\";i:1;s:5:\"title\";}s:29:\"post_archive_title_background\";a:1:{s:7:\"desktop\";a:1:{s:5:\"color\";s:8:\"palette8\";}}s:17:\"post_title_layout\";s:6:\"normal\";}','on');
INSERT INTO `wp_options` VALUES (444,'theme_switched','','auto');
INSERT INTO `wp_options` VALUES (448,'woocommerce_maybe_regenerate_images_hash','991b1ca641921cf0f5baf7a2fe85861b','auto');
INSERT INTO `wp_options` VALUES (455,'current_theme_supports_woocommerce','yes','auto');
INSERT INTO `wp_options` VALUES (459,'action_scheduler_migration_status','complete','auto');
INSERT INTO `wp_options` VALUES (460,'as_has_wp_comment_logs','no','on');
INSERT INTO `wp_options` VALUES (461,'wordfence_ls_version','9.2.1','auto');
INSERT INTO `wp_options` VALUES (462,'wfls_last_role_change','1798225489','off');
INSERT INTO `wp_options` VALUES (463,'wordfence_version','9.2.1','auto');
INSERT INTO `wp_options` VALUES (464,'wordfence_case','1','auto');
INSERT INTO `wp_options` VALUES (465,'wordfence_installed','1','auto');
INSERT INTO `wp_options` VALUES (466,'wordfenceActivated','1','auto');
INSERT INTO `wp_options` VALUES (472,'wf_plugin_act_error','','auto');
INSERT INTO `wp_options` VALUES (478,'jetpack_connection_active_plugins','a:1:{s:11:\"woocommerce\";a:1:{s:4:\"name\";s:11:\"WooCommerce\";}}','auto');
INSERT INTO `wp_options` VALUES (483,'wpcf7','a:2:{s:7:\"version\";s:5:\"6.2.6\";s:13:\"bulk_validate\";a:4:{s:9:\"timestamp\";i:1798225524;s:7:\"version\";s:5:\"6.2.6\";s:11:\"count_valid\";i:1;s:13:\"count_invalid\";i:0;}}','auto');
INSERT INTO `wp_options` VALUES (489,'woocommerce_onboarding_profile_completed','1','auto');
INSERT INTO `wp_options` VALUES (490,'woocommerce_onboarding_profile','a:2:{s:9:\"completed\";b:1;s:7:\"skipped\";b:1;}','auto');
INSERT INTO `wp_options` VALUES (491,'woocommerce_default_homepage_layout','two_columns','auto');
INSERT INTO `wp_options` VALUES (492,'woocommerce_task_list_hidden_lists','a:1:{i:0;s:5:\"setup\";}','auto');
INSERT INTO `wp_options` VALUES (493,'woocommerce_task_list_completed_lists','a:1:{i:0;s:5:\"setup\";}','on');
INSERT INTO `wp_options` VALUES (497,'woocommerce_flat_rate_4_settings','a:3:{s:5:\"title\";s:34:\"Lahore Delivery (1-3 working days)\";s:4:\"cost\";s:3:\"200\";s:10:\"tax_status\";s:4:\"none\";}','auto');
INSERT INTO `wp_options` VALUES (498,'woocommerce_flat_rate_5_settings','a:3:{s:5:\"title\";s:35:\"Other Cities Delivery (via courier)\";s:4:\"cost\";s:3:\"350\";s:10:\"tax_status\";s:4:\"none\";}','auto');
INSERT INTO `wp_options` VALUES (499,'woocommerce_free_shipping_6_settings','a:4:{s:5:\"title\";s:43:\"Free Lahore Delivery (orders over Rs 3,000)\";s:8:\"requires\";s:6:\"either\";s:10:\"min_amount\";s:4:\"3000\";s:16:\"ignore_discounts\";s:2:\"no\";}','auto');
INSERT INTO `wp_options` VALUES (501,'woocommerce_cod_settings','a:6:{s:7:\"enabled\";s:3:\"yes\";s:5:\"title\";s:16:\"Cash on Delivery\";s:11:\"description\";s:54:\"Pay in cash when your order is delivered to your door.\";s:12:\"instructions\";s:109:\"Please keep the exact amount ready. Our team will call or WhatsApp you to confirm your order before dispatch.\";s:18:\"enable_for_methods\";a:0:{}s:18:\"enable_for_virtual\";s:3:\"yes\";}','auto');
INSERT INTO `wp_options` VALUES (502,'woocommerce_bacs_settings','a:1:{s:7:\"enabled\";s:2:\"no\";}','auto');
INSERT INTO `wp_options` VALUES (503,'woocommerce_cheque_settings','a:1:{s:7:\"enabled\";s:2:\"no\";}','auto');
INSERT INTO `wp_options` VALUES (518,'product_cat_children','a:0:{}','auto');
INSERT INTO `wp_options` VALUES (527,'woocommerce_task_list_tracked_completed_tasks','a:2:{i:0;s:8:\"products\";i:1;s:15:\"review-shipping\";}','auto');
INSERT INTO `wp_options` VALUES (552,'shinedrive_product_ids','a:9:{s:3:\"apc\";i:47;s:4:\"tyre\";i:48;s:8:\"interior\";i:49;s:5:\"glass\";i:50;s:7:\"shampoo\";i:51;s:5:\"cloth\";i:54;s:7:\"kit_ext\";i:58;s:7:\"kit_int\";i:59;s:7:\"kit_all\";i:60;}','auto');
INSERT INTO `wp_options` VALUES (569,'shinedrive_cf7_id','61','auto');
INSERT INTO `wp_options` VALUES (570,'woocommerce_privacy_policy_page_id','68','auto');
INSERT INTO `wp_options` VALUES (571,'category_children','a:0:{}','auto');
INSERT INTO `wp_options` VALUES (573,'kadence_global_palette','{\"palette\":[{\"color\":\"#1E6FD9\",\"slug\":\"palette1\",\"name\":\"Accent (blue)\"},{\"color\":\"#1450A3\",\"slug\":\"palette2\",\"name\":\"Accent hover\"},{\"color\":\"#111827\",\"slug\":\"palette3\",\"name\":\"Heading charcoal\"},{\"color\":\"#1F2933\",\"slug\":\"palette4\",\"name\":\"Text charcoal\"},{\"color\":\"#4B5563\",\"slug\":\"palette5\",\"name\":\"Text medium\"},{\"color\":\"#6B7280\",\"slug\":\"palette6\",\"name\":\"Text light\"},{\"color\":\"#E5EAF0\",\"slug\":\"palette7\",\"name\":\"Border grey\"},{\"color\":\"#F4F6F8\",\"slug\":\"palette8\",\"name\":\"Light background\"},{\"color\":\"#FFFFFF\",\"slug\":\"palette9\",\"name\":\"White\"},{\"color\":\"#FFFFFF\",\"slug\":\"palette10\",\"name\":\"Palette Color Complement\"},{\"color\":\"#13612e\",\"slug\":\"palette11\",\"name\":\"Palette Color Success\"},{\"color\":\"#1159af\",\"slug\":\"palette12\",\"name\":\"Palette Color Info\"},{\"color\":\"#b82105\",\"slug\":\"palette13\",\"name\":\"Palette Color Alert\"},{\"color\":\"#f7630c\",\"slug\":\"palette14\",\"name\":\"Palette Color Warning\"},{\"color\":\"#f5a524\",\"slug\":\"palette15\",\"name\":\"Palette Color Rating\"}],\"second-palette\":[{\"color\":\"#1E6FD9\",\"slug\":\"palette1\",\"name\":\"Accent (blue)\"},{\"color\":\"#1450A3\",\"slug\":\"palette2\",\"name\":\"Accent hover\"},{\"color\":\"#111827\",\"slug\":\"palette3\",\"name\":\"Heading charcoal\"},{\"color\":\"#1F2933\",\"slug\":\"palette4\",\"name\":\"Text charcoal\"},{\"color\":\"#4B5563\",\"slug\":\"palette5\",\"name\":\"Text medium\"},{\"color\":\"#6B7280\",\"slug\":\"palette6\",\"name\":\"Text light\"},{\"color\":\"#E5EAF0\",\"slug\":\"palette7\",\"name\":\"Border grey\"},{\"color\":\"#F4F6F8\",\"slug\":\"palette8\",\"name\":\"Light background\"},{\"color\":\"#FFFFFF\",\"slug\":\"palette9\",\"name\":\"White\"},{\"color\":\"#FFFFFF\",\"slug\":\"palette10\",\"name\":\"Palette Color Complement\"},{\"color\":\"#13612e\",\"slug\":\"palette11\",\"name\":\"Palette Color Success\"},{\"color\":\"#1159af\",\"slug\":\"palette12\",\"name\":\"Palette Color Info\"},{\"color\":\"#b82105\",\"slug\":\"palette13\",\"name\":\"Palette Color Alert\"},{\"color\":\"#f7630c\",\"slug\":\"palette14\",\"name\":\"Palette Color Warning\"},{\"color\":\"#f5a524\",\"slug\":\"palette15\",\"name\":\"Palette Color Rating\"}],\"third-palette\":[{\"color\":\"#1E6FD9\",\"slug\":\"palette1\",\"name\":\"Accent (blue)\"},{\"color\":\"#1450A3\",\"slug\":\"palette2\",\"name\":\"Accent hover\"},{\"color\":\"#111827\",\"slug\":\"palette3\",\"name\":\"Heading charcoal\"},{\"color\":\"#1F2933\",\"slug\":\"palette4\",\"name\":\"Text charcoal\"},{\"color\":\"#4B5563\",\"slug\":\"palette5\",\"name\":\"Text medium\"},{\"color\":\"#6B7280\",\"slug\":\"palette6\",\"name\":\"Text light\"},{\"color\":\"#E5EAF0\",\"slug\":\"palette7\",\"name\":\"Border grey\"},{\"color\":\"#F4F6F8\",\"slug\":\"palette8\",\"name\":\"Light background\"},{\"color\":\"#FFFFFF\",\"slug\":\"palette9\",\"name\":\"White\"},{\"color\":\"#FFFFFF\",\"slug\":\"palette10\",\"name\":\"Palette Color Complement\"},{\"color\":\"#13612e\",\"slug\":\"palette11\",\"name\":\"Palette Color Success\"},{\"color\":\"#1159af\",\"slug\":\"palette12\",\"name\":\"Palette Color Info\"},{\"color\":\"#b82105\",\"slug\":\"palette13\",\"name\":\"Palette Color Alert\"},{\"color\":\"#f7630c\",\"slug\":\"palette14\",\"name\":\"Palette Color Warning\"},{\"color\":\"#f5a524\",\"slug\":\"palette15\",\"name\":\"Palette Color Rating\"}],\"active\":\"palette\"}','auto');
INSERT INTO `wp_options` VALUES (574,'site_logo','38','auto');
INSERT INTO `wp_options` VALUES (575,'woocommerce_thumbnail_cropping','1:1','auto');
INSERT INTO `wp_options` VALUES (587,'product_brand_children','a:0:{}','auto');
INSERT INTO `wp_options` VALUES (601,'wc_pending_batch_processes','a:0:{}','off');
INSERT INTO `wp_options` VALUES (607,'secret_key','o9XbeONTt+^qWtYDr]wGm!(0xqL}spw?LLf3=IK)a9gi3X_!Iu2N{V6h=726-|55','off');
INSERT INTO `wp_options` VALUES (619,'rank_math_wizard_completed','1','auto');
INSERT INTO `wp_options` VALUES (620,'rank_math_registration_skip','1','auto');
INSERT INTO `wp_options` VALUES (622,'rank_math_sitemap_cache_files','a:1:{s:46:\"rank_math_d88b9ae65633e9190bfa5e002b486c88.xml\";s:1:\"1\";}','auto');
INSERT INTO `wp_options` VALUES (633,'rank_math_review_notice_date','1799455181','off');
INSERT INTO `wp_options` VALUES (634,'rank_math_pro_notice_date','1799109581','off');
INSERT INTO `wp_options` VALUES (635,'rank_math_review_posts_converted','1','auto');
INSERT INTO `wp_options` VALUES (646,'wp_mail_logging_user_feedback_notice','a:2:{s:4:\"time\";i:1798227619;s:9:\"dismissed\";b:0;}','auto');
INSERT INTO `wp_options` VALUES (681,'woocommerce_admin-extensions-without-subscription-last-plugins','a:0:{}','on');
INSERT INTO `wp_options` VALUES (682,'woocommerce_share_key','OCH524QiFzv7H7KPtVTUkfniYvDegRjW','auto');
INSERT INTO `wp_options` VALUES (683,'recently_activated','a:0:{}','off');
INSERT INTO `wp_options` VALUES (684,'woocommerce_payments_provider_state_snapshots','a:0:{}','off');
INSERT INTO `wp_options` VALUES (690,'woocommerce_admin_created_default_shipping_zones','yes','auto');
INSERT INTO `wp_options` VALUES (691,'woocommerce_admin_reviewed_default_shipping_zones','yes','auto');
INSERT INTO `wp_options` VALUES (764,'jetpack_offline_mode','','on');
INSERT INTO `wp_options` VALUES (783,'woocommerce_admin_last_orders_milestone','1','auto');
/*!40000 ALTER TABLE `wp_options` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `wp_postmeta`
--

LOCK TABLES `wp_postmeta` WRITE;
/*!40000 ALTER TABLE `wp_postmeta` DISABLE KEYS */;
INSERT INTO `wp_postmeta` VALUES (3,5,'_wp_attached_file','woocommerce-placeholder.webp');
INSERT INTO `wp_postmeta` VALUES (4,5,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:1200;s:6:\"height\";i:1200;s:4:\"file\";s:28:\"woocommerce-placeholder.webp\";s:8:\"filesize\";i:9892;s:5:\"sizes\";a:7:{s:21:\"woocommerce_thumbnail\";a:6:{s:4:\"file\";s:36:\"woocommerce-placeholder-300x300.webp\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/webp\";s:8:\"filesize\";i:1362;s:9:\"uncropped\";b:0;}s:29:\"woocommerce_gallery_thumbnail\";a:5:{s:4:\"file\";s:36:\"woocommerce-placeholder-100x100.webp\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:10:\"image/webp\";s:8:\"filesize\";i:430;}s:18:\"woocommerce_single\";a:5:{s:4:\"file\";s:36:\"woocommerce-placeholder-600x600.webp\";s:5:\"width\";i:600;s:6:\"height\";i:600;s:9:\"mime-type\";s:10:\"image/webp\";s:8:\"filesize\";i:3162;}s:6:\"medium\";a:5:{s:4:\"file\";s:36:\"woocommerce-placeholder-300x300.webp\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/webp\";s:8:\"filesize\";i:1362;}s:5:\"large\";a:5:{s:4:\"file\";s:38:\"woocommerce-placeholder-1024x1024.webp\";s:5:\"width\";i:1024;s:6:\"height\";i:1024;s:9:\"mime-type\";s:10:\"image/webp\";s:8:\"filesize\";i:6032;}s:9:\"thumbnail\";a:5:{s:4:\"file\";s:36:\"woocommerce-placeholder-150x150.webp\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:10:\"image/webp\";s:8:\"filesize\";i:662;}s:12:\"medium_large\";a:5:{s:4:\"file\";s:36:\"woocommerce-placeholder-768x768.webp\";s:5:\"width\";i:768;s:6:\"height\";i:768;s:9:\"mime-type\";s:10:\"image/webp\";s:8:\"filesize\";i:4240;}}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}');
INSERT INTO `wp_postmeta` VALUES (5,11,'_form','<label> Your name\n    [text* your-name autocomplete:name] </label>\n\n<label> Your email\n    [email* your-email autocomplete:email] </label>\n\n<label> Subject\n    [text* your-subject] </label>\n\n<label> Your message (optional)\n    [textarea your-message] </label>\n\n[submit \"Submit\"]');
INSERT INTO `wp_postmeta` VALUES (6,11,'_mail','a:8:{s:7:\"subject\";s:30:\"[_site_title] \"[your-subject]\"\";s:6:\"sender\";s:38:\"[_site_title] <admin@shinedrive.local>\";s:4:\"body\";s:191:\"From: [your-name] [your-email]\nSubject: [your-subject]\n\nMessage Body:\n[your-message]\n\n-- \nThis is a notification that a contact form was submitted on your website ([_site_title] [_site_url]).\";s:9:\"recipient\";s:19:\"[_site_admin_email]\";s:18:\"additional_headers\";s:22:\"Reply-To: [your-email]\";s:11:\"attachments\";s:0:\"\";s:8:\"use_html\";i:0;s:13:\"exclude_blank\";i:0;}');
INSERT INTO `wp_postmeta` VALUES (7,11,'_mail_2','a:9:{s:6:\"active\";b:0;s:7:\"subject\";s:30:\"[_site_title] \"[your-subject]\"\";s:6:\"sender\";s:38:\"[_site_title] <admin@shinedrive.local>\";s:4:\"body\";s:220:\"Message Body:\n[your-message]\n\n-- \nThis email is a receipt for your contact form submission on our website ([_site_title] [_site_url]) in which your email address was used. If that was not you, please ignore this message.\";s:9:\"recipient\";s:12:\"[your-email]\";s:18:\"additional_headers\";s:29:\"Reply-To: [_site_admin_email]\";s:11:\"attachments\";s:0:\"\";s:8:\"use_html\";i:0;s:13:\"exclude_blank\";i:0;}');
INSERT INTO `wp_postmeta` VALUES (8,11,'_messages','a:12:{s:12:\"mail_sent_ok\";s:45:\"Thank you for your message. It has been sent.\";s:12:\"mail_sent_ng\";s:71:\"There was an error trying to send your message. Please try again later.\";s:16:\"validation_error\";s:61:\"One or more fields have an error. Please check and try again.\";s:4:\"spam\";s:71:\"There was an error trying to send your message. Please try again later.\";s:12:\"accept_terms\";s:69:\"You must accept the terms and conditions before sending your message.\";s:16:\"invalid_required\";s:27:\"Please fill out this field.\";s:16:\"invalid_too_long\";s:32:\"This field has a too long input.\";s:17:\"invalid_too_short\";s:33:\"This field has a too short input.\";s:13:\"upload_failed\";s:46:\"There was an unknown error uploading the file.\";s:24:\"upload_file_type_invalid\";s:49:\"You are not allowed to upload files of this type.\";s:21:\"upload_file_too_large\";s:31:\"The uploaded file is too large.\";s:23:\"upload_failed_php_error\";s:38:\"There was an error uploading the file.\";}');
INSERT INTO `wp_postmeta` VALUES (9,11,'_additional_settings','');
INSERT INTO `wp_postmeta` VALUES (10,11,'_locale','en_US');
INSERT INTO `wp_postmeta` VALUES (11,11,'_hash','29cc7f71002f5deb9608ff9663e386003289622af75dc5dae53202bcd794ccff');
INSERT INTO `wp_postmeta` VALUES (12,13,'discount_type','percent');
INSERT INTO `wp_postmeta` VALUES (13,13,'coupon_amount','10');
INSERT INTO `wp_postmeta` VALUES (14,13,'individual_use','no');
INSERT INTO `wp_postmeta` VALUES (15,13,'usage_limit','0');
INSERT INTO `wp_postmeta` VALUES (16,13,'usage_limit_per_user','1');
INSERT INTO `wp_postmeta` VALUES (17,13,'limit_usage_to_x_items',NULL);
INSERT INTO `wp_postmeta` VALUES (18,13,'usage_count','1');
INSERT INTO `wp_postmeta` VALUES (19,13,'date_expires',NULL);
INSERT INTO `wp_postmeta` VALUES (20,13,'free_shipping','no');
INSERT INTO `wp_postmeta` VALUES (21,13,'exclude_sale_items','no');
INSERT INTO `wp_postmeta` VALUES (22,14,'discount_type','fixed_cart');
INSERT INTO `wp_postmeta` VALUES (23,14,'coupon_amount','0');
INSERT INTO `wp_postmeta` VALUES (24,14,'individual_use','no');
INSERT INTO `wp_postmeta` VALUES (25,14,'usage_limit','0');
INSERT INTO `wp_postmeta` VALUES (26,14,'usage_limit_per_user','1');
INSERT INTO `wp_postmeta` VALUES (27,14,'limit_usage_to_x_items',NULL);
INSERT INTO `wp_postmeta` VALUES (28,14,'usage_count','0');
INSERT INTO `wp_postmeta` VALUES (29,14,'date_expires',NULL);
INSERT INTO `wp_postmeta` VALUES (30,14,'free_shipping','yes');
INSERT INTO `wp_postmeta` VALUES (31,14,'exclude_sale_items','no');
INSERT INTO `wp_postmeta` VALUES (32,15,'_wp_attached_file','2026/12/about-lineup.png');
INSERT INTO `wp_postmeta` VALUES (33,15,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:1200;s:6:\"height\";i:800;s:4:\"file\";s:24:\"2026/12/about-lineup.png\";s:8:\"filesize\";i:96161;s:5:\"sizes\";a:7:{s:6:\"medium\";a:5:{s:4:\"file\";s:24:\"about-lineup-300x200.png\";s:5:\"width\";i:300;s:6:\"height\";i:200;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:15728;}s:5:\"large\";a:5:{s:4:\"file\";s:25:\"about-lineup-1024x683.png\";s:5:\"width\";i:1024;s:6:\"height\";i:683;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:117377;}s:9:\"thumbnail\";a:5:{s:4:\"file\";s:24:\"about-lineup-150x150.png\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:11020;}s:12:\"medium_large\";a:5:{s:4:\"file\";s:24:\"about-lineup-768x512.png\";s:5:\"width\";i:768;s:6:\"height\";i:512;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:70359;}s:21:\"woocommerce_thumbnail\";a:6:{s:4:\"file\";s:24:\"about-lineup-300x300.png\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:28432;s:9:\"uncropped\";b:0;}s:18:\"woocommerce_single\";a:5:{s:4:\"file\";s:24:\"about-lineup-600x400.png\";s:5:\"width\";i:600;s:6:\"height\";i:400;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:39826;}s:29:\"woocommerce_gallery_thumbnail\";a:5:{s:4:\"file\";s:24:\"about-lineup-100x100.png\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:6624;}}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}');
INSERT INTO `wp_postmeta` VALUES (34,15,'_wp_attachment_image_alt','ShineDrive About Lineup');
INSERT INTO `wp_postmeta` VALUES (35,16,'_wp_attached_file','2026/12/all-purpose-cleaner-uses.png');
INSERT INTO `wp_postmeta` VALUES (36,16,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:1200;s:6:\"height\";i:1200;s:4:\"file\";s:36:\"2026/12/all-purpose-cleaner-uses.png\";s:8:\"filesize\";i:72518;s:5:\"sizes\";a:7:{s:6:\"medium\";a:5:{s:4:\"file\";s:36:\"all-purpose-cleaner-uses-300x300.png\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:15362;}s:5:\"large\";a:5:{s:4:\"file\";s:38:\"all-purpose-cleaner-uses-1024x1024.png\";s:5:\"width\";i:1024;s:6:\"height\";i:1024;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:101291;}s:9:\"thumbnail\";a:5:{s:4:\"file\";s:36:\"all-purpose-cleaner-uses-150x150.png\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:6606;}s:12:\"medium_large\";a:5:{s:4:\"file\";s:36:\"all-purpose-cleaner-uses-768x768.png\";s:5:\"width\";i:768;s:6:\"height\";i:768;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:61986;}s:21:\"woocommerce_thumbnail\";a:6:{s:4:\"file\";s:36:\"all-purpose-cleaner-uses-300x300.png\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:15362;s:9:\"uncropped\";b:0;}s:18:\"woocommerce_single\";a:5:{s:4:\"file\";s:36:\"all-purpose-cleaner-uses-600x600.png\";s:5:\"width\";i:600;s:6:\"height\";i:600;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:35125;}s:29:\"woocommerce_gallery_thumbnail\";a:5:{s:4:\"file\";s:36:\"all-purpose-cleaner-uses-100x100.png\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:4159;}}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}');
INSERT INTO `wp_postmeta` VALUES (37,16,'_wp_attachment_image_alt','ShineDrive All Purpose Cleaner Uses');
INSERT INTO `wp_postmeta` VALUES (38,17,'_wp_attached_file','2026/12/all-purpose-cleaner.png');
INSERT INTO `wp_postmeta` VALUES (39,17,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:1200;s:6:\"height\";i:1200;s:4:\"file\";s:31:\"2026/12/all-purpose-cleaner.png\";s:8:\"filesize\";i:439189;s:5:\"sizes\";a:7:{s:6:\"medium\";a:5:{s:4:\"file\";s:31:\"all-purpose-cleaner-300x300.png\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:19663;}s:5:\"large\";a:5:{s:4:\"file\";s:33:\"all-purpose-cleaner-1024x1024.png\";s:5:\"width\";i:1024;s:6:\"height\";i:1024;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:473521;}s:9:\"thumbnail\";a:5:{s:4:\"file\";s:31:\"all-purpose-cleaner-150x150.png\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:7420;}s:12:\"medium_large\";a:5:{s:4:\"file\";s:31:\"all-purpose-cleaner-768x768.png\";s:5:\"width\";i:768;s:6:\"height\";i:768;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:192776;}s:21:\"woocommerce_thumbnail\";a:6:{s:4:\"file\";s:31:\"all-purpose-cleaner-300x300.png\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:19663;s:9:\"uncropped\";b:0;}s:18:\"woocommerce_single\";a:5:{s:4:\"file\";s:31:\"all-purpose-cleaner-600x600.png\";s:5:\"width\";i:600;s:6:\"height\";i:600;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:81348;}s:29:\"woocommerce_gallery_thumbnail\";a:5:{s:4:\"file\";s:31:\"all-purpose-cleaner-100x100.png\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:4753;}}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}');
INSERT INTO `wp_postmeta` VALUES (40,17,'_wp_attachment_image_alt','ShineDrive All Purpose Cleaner');
INSERT INTO `wp_postmeta` VALUES (41,18,'_wp_attached_file','2026/12/blog-microfiber.png');
INSERT INTO `wp_postmeta` VALUES (42,18,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:1200;s:6:\"height\";i:675;s:4:\"file\";s:27:\"2026/12/blog-microfiber.png\";s:8:\"filesize\";i:31044;s:5:\"sizes\";a:7:{s:6:\"medium\";a:5:{s:4:\"file\";s:27:\"blog-microfiber-300x169.png\";s:5:\"width\";i:300;s:6:\"height\";i:169;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:8950;}s:5:\"large\";a:5:{s:4:\"file\";s:28:\"blog-microfiber-1024x576.png\";s:5:\"width\";i:1024;s:6:\"height\";i:576;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:49322;}s:9:\"thumbnail\";a:5:{s:4:\"file\";s:27:\"blog-microfiber-150x150.png\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:7621;}s:12:\"medium_large\";a:5:{s:4:\"file\";s:27:\"blog-microfiber-768x432.png\";s:5:\"width\";i:768;s:6:\"height\";i:432;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:30287;}s:21:\"woocommerce_thumbnail\";a:6:{s:4:\"file\";s:27:\"blog-microfiber-300x300.png\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:19172;s:9:\"uncropped\";b:0;}s:18:\"woocommerce_single\";a:5:{s:4:\"file\";s:27:\"blog-microfiber-600x338.png\";s:5:\"width\";i:600;s:6:\"height\";i:338;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:19730;}s:29:\"woocommerce_gallery_thumbnail\";a:5:{s:4:\"file\";s:27:\"blog-microfiber-100x100.png\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:4809;}}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}');
INSERT INTO `wp_postmeta` VALUES (43,18,'_wp_attachment_image_alt','ShineDrive Blog Microfiber');
INSERT INTO `wp_postmeta` VALUES (44,19,'_wp_attached_file','2026/12/blog-wash-at-home.png');
INSERT INTO `wp_postmeta` VALUES (45,19,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:1200;s:6:\"height\";i:675;s:4:\"file\";s:29:\"2026/12/blog-wash-at-home.png\";s:8:\"filesize\";i:41568;s:5:\"sizes\";a:7:{s:6:\"medium\";a:5:{s:4:\"file\";s:29:\"blog-wash-at-home-300x169.png\";s:5:\"width\";i:300;s:6:\"height\";i:169;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:9118;}s:5:\"large\";a:5:{s:4:\"file\";s:30:\"blog-wash-at-home-1024x576.png\";s:5:\"width\";i:1024;s:6:\"height\";i:576;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:55386;}s:9:\"thumbnail\";a:5:{s:4:\"file\";s:29:\"blog-wash-at-home-150x150.png\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:5843;}s:12:\"medium_large\";a:5:{s:4:\"file\";s:29:\"blog-wash-at-home-768x432.png\";s:5:\"width\";i:768;s:6:\"height\";i:432;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:32438;}s:21:\"woocommerce_thumbnail\";a:6:{s:4:\"file\";s:29:\"blog-wash-at-home-300x300.png\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:13143;s:9:\"uncropped\";b:0;}s:18:\"woocommerce_single\";a:5:{s:4:\"file\";s:29:\"blog-wash-at-home-600x338.png\";s:5:\"width\";i:600;s:6:\"height\";i:338;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:22627;}s:29:\"woocommerce_gallery_thumbnail\";a:5:{s:4:\"file\";s:29:\"blog-wash-at-home-100x100.png\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:3868;}}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}');
INSERT INTO `wp_postmeta` VALUES (46,19,'_wp_attachment_image_alt','ShineDrive Blog Wash At Home');
INSERT INTO `wp_postmeta` VALUES (47,20,'_wp_attached_file','2026/12/car-shampoo-500.png');
INSERT INTO `wp_postmeta` VALUES (48,20,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:1200;s:6:\"height\";i:1200;s:4:\"file\";s:27:\"2026/12/car-shampoo-500.png\";s:8:\"filesize\";i:430695;s:5:\"sizes\";a:7:{s:6:\"medium\";a:5:{s:4:\"file\";s:27:\"car-shampoo-500-300x300.png\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:18257;}s:5:\"large\";a:5:{s:4:\"file\";s:29:\"car-shampoo-500-1024x1024.png\";s:5:\"width\";i:1024;s:6:\"height\";i:1024;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:469828;}s:9:\"thumbnail\";a:5:{s:4:\"file\";s:27:\"car-shampoo-500-150x150.png\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:6856;}s:12:\"medium_large\";a:5:{s:4:\"file\";s:27:\"car-shampoo-500-768x768.png\";s:5:\"width\";i:768;s:6:\"height\";i:768;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:189931;}s:21:\"woocommerce_thumbnail\";a:6:{s:4:\"file\";s:27:\"car-shampoo-500-300x300.png\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:18257;s:9:\"uncropped\";b:0;}s:18:\"woocommerce_single\";a:5:{s:4:\"file\";s:27:\"car-shampoo-500-600x600.png\";s:5:\"width\";i:600;s:6:\"height\";i:600;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:80802;}s:29:\"woocommerce_gallery_thumbnail\";a:5:{s:4:\"file\";s:27:\"car-shampoo-500-100x100.png\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:4337;}}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}');
INSERT INTO `wp_postmeta` VALUES (49,20,'_wp_attachment_image_alt','ShineDrive Car Shampoo 500');
INSERT INTO `wp_postmeta` VALUES (50,21,'_wp_attached_file','2026/12/car-shampoo-uses.png');
INSERT INTO `wp_postmeta` VALUES (51,21,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:1200;s:6:\"height\";i:1200;s:4:\"file\";s:28:\"2026/12/car-shampoo-uses.png\";s:8:\"filesize\";i:73743;s:5:\"sizes\";a:7:{s:6:\"medium\";a:5:{s:4:\"file\";s:28:\"car-shampoo-uses-300x300.png\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:14077;}s:5:\"large\";a:5:{s:4:\"file\";s:30:\"car-shampoo-uses-1024x1024.png\";s:5:\"width\";i:1024;s:6:\"height\";i:1024;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:101773;}s:9:\"thumbnail\";a:5:{s:4:\"file\";s:28:\"car-shampoo-uses-150x150.png\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:6209;}s:12:\"medium_large\";a:5:{s:4:\"file\";s:28:\"car-shampoo-uses-768x768.png\";s:5:\"width\";i:768;s:6:\"height\";i:768;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:62134;}s:21:\"woocommerce_thumbnail\";a:6:{s:4:\"file\";s:28:\"car-shampoo-uses-300x300.png\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:14077;s:9:\"uncropped\";b:0;}s:18:\"woocommerce_single\";a:5:{s:4:\"file\";s:28:\"car-shampoo-uses-600x600.png\";s:5:\"width\";i:600;s:6:\"height\";i:600;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:33812;}s:29:\"woocommerce_gallery_thumbnail\";a:5:{s:4:\"file\";s:28:\"car-shampoo-uses-100x100.png\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:3936;}}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}');
INSERT INTO `wp_postmeta` VALUES (52,21,'_wp_attachment_image_alt','ShineDrive Car Shampoo Uses');
INSERT INTO `wp_postmeta` VALUES (53,22,'_wp_attached_file','2026/12/car-shampoo.png');
INSERT INTO `wp_postmeta` VALUES (54,22,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:1200;s:6:\"height\";i:1200;s:4:\"file\";s:23:\"2026/12/car-shampoo.png\";s:8:\"filesize\";i:445288;s:5:\"sizes\";a:7:{s:6:\"medium\";a:5:{s:4:\"file\";s:23:\"car-shampoo-300x300.png\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:18945;}s:5:\"large\";a:5:{s:4:\"file\";s:25:\"car-shampoo-1024x1024.png\";s:5:\"width\";i:1024;s:6:\"height\";i:1024;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:472845;}s:9:\"thumbnail\";a:5:{s:4:\"file\";s:23:\"car-shampoo-150x150.png\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:7018;}s:12:\"medium_large\";a:5:{s:4:\"file\";s:23:\"car-shampoo-768x768.png\";s:5:\"width\";i:768;s:6:\"height\";i:768;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:193007;}s:21:\"woocommerce_thumbnail\";a:6:{s:4:\"file\";s:23:\"car-shampoo-300x300.png\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:18945;s:9:\"uncropped\";b:0;}s:18:\"woocommerce_single\";a:5:{s:4:\"file\";s:23:\"car-shampoo-600x600.png\";s:5:\"width\";i:600;s:6:\"height\";i:600;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:82087;}s:29:\"woocommerce_gallery_thumbnail\";a:5:{s:4:\"file\";s:23:\"car-shampoo-100x100.png\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:4512;}}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}');
INSERT INTO `wp_postmeta` VALUES (55,22,'_wp_attachment_image_alt','ShineDrive Car Shampoo');
INSERT INTO `wp_postmeta` VALUES (56,23,'_wp_attached_file','2026/12/cat-accessories.png');
INSERT INTO `wp_postmeta` VALUES (57,23,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:800;s:6:\"height\";i:800;s:4:\"file\";s:27:\"2026/12/cat-accessories.png\";s:8:\"filesize\";i:30979;s:5:\"sizes\";a:6:{s:6:\"medium\";a:5:{s:4:\"file\";s:27:\"cat-accessories-300x300.png\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:17471;}s:9:\"thumbnail\";a:5:{s:4:\"file\";s:27:\"cat-accessories-150x150.png\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:7010;}s:12:\"medium_large\";a:5:{s:4:\"file\";s:27:\"cat-accessories-768x768.png\";s:5:\"width\";i:768;s:6:\"height\";i:768;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:63949;}s:21:\"woocommerce_thumbnail\";a:6:{s:4:\"file\";s:27:\"cat-accessories-300x300.png\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:17471;s:9:\"uncropped\";b:0;}s:18:\"woocommerce_single\";a:5:{s:4:\"file\";s:27:\"cat-accessories-600x600.png\";s:5:\"width\";i:600;s:6:\"height\";i:600;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:43125;}s:29:\"woocommerce_gallery_thumbnail\";a:5:{s:4:\"file\";s:27:\"cat-accessories-100x100.png\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:3464;}}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}');
INSERT INTO `wp_postmeta` VALUES (58,23,'_wp_attachment_image_alt','ShineDrive Cat Accessories');
INSERT INTO `wp_postmeta` VALUES (59,24,'_wp_attached_file','2026/12/cat-exterior.png');
INSERT INTO `wp_postmeta` VALUES (60,24,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:800;s:6:\"height\";i:800;s:4:\"file\";s:24:\"2026/12/cat-exterior.png\";s:8:\"filesize\";i:36103;s:5:\"sizes\";a:6:{s:6:\"medium\";a:5:{s:4:\"file\";s:24:\"cat-exterior-300x300.png\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:11945;}s:9:\"thumbnail\";a:5:{s:4:\"file\";s:24:\"cat-exterior-150x150.png\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:5179;}s:12:\"medium_large\";a:5:{s:4:\"file\";s:24:\"cat-exterior-768x768.png\";s:5:\"width\";i:768;s:6:\"height\";i:768;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:62621;}s:21:\"woocommerce_thumbnail\";a:6:{s:4:\"file\";s:24:\"cat-exterior-300x300.png\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:11945;s:9:\"uncropped\";b:0;}s:18:\"woocommerce_single\";a:5:{s:4:\"file\";s:24:\"cat-exterior-600x600.png\";s:5:\"width\";i:600;s:6:\"height\";i:600;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:34126;}s:29:\"woocommerce_gallery_thumbnail\";a:5:{s:4:\"file\";s:24:\"cat-exterior-100x100.png\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:3096;}}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}');
INSERT INTO `wp_postmeta` VALUES (61,24,'_wp_attachment_image_alt','ShineDrive Cat Exterior');
INSERT INTO `wp_postmeta` VALUES (62,25,'_wp_attached_file','2026/12/cat-glass.png');
INSERT INTO `wp_postmeta` VALUES (63,25,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:800;s:6:\"height\";i:800;s:4:\"file\";s:21:\"2026/12/cat-glass.png\";s:8:\"filesize\";i:37518;s:5:\"sizes\";a:6:{s:6:\"medium\";a:5:{s:4:\"file\";s:21:\"cat-glass-300x300.png\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:12489;}s:9:\"thumbnail\";a:5:{s:4:\"file\";s:21:\"cat-glass-150x150.png\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:5366;}s:12:\"medium_large\";a:5:{s:4:\"file\";s:21:\"cat-glass-768x768.png\";s:5:\"width\";i:768;s:6:\"height\";i:768;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:61067;}s:21:\"woocommerce_thumbnail\";a:6:{s:4:\"file\";s:21:\"cat-glass-300x300.png\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:12489;s:9:\"uncropped\";b:0;}s:18:\"woocommerce_single\";a:5:{s:4:\"file\";s:21:\"cat-glass-600x600.png\";s:5:\"width\";i:600;s:6:\"height\";i:600;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:34048;}s:29:\"woocommerce_gallery_thumbnail\";a:5:{s:4:\"file\";s:21:\"cat-glass-100x100.png\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:3127;}}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}');
INSERT INTO `wp_postmeta` VALUES (64,25,'_wp_attachment_image_alt','ShineDrive Cat Glass');
INSERT INTO `wp_postmeta` VALUES (65,26,'_wp_attached_file','2026/12/cat-interior.png');
INSERT INTO `wp_postmeta` VALUES (66,26,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:800;s:6:\"height\";i:800;s:4:\"file\";s:24:\"2026/12/cat-interior.png\";s:8:\"filesize\";i:36752;s:5:\"sizes\";a:6:{s:6:\"medium\";a:5:{s:4:\"file\";s:24:\"cat-interior-300x300.png\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:12855;}s:9:\"thumbnail\";a:5:{s:4:\"file\";s:24:\"cat-interior-150x150.png\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:5433;}s:12:\"medium_large\";a:5:{s:4:\"file\";s:24:\"cat-interior-768x768.png\";s:5:\"width\";i:768;s:6:\"height\";i:768;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:61394;}s:21:\"woocommerce_thumbnail\";a:6:{s:4:\"file\";s:24:\"cat-interior-300x300.png\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:12855;s:9:\"uncropped\";b:0;}s:18:\"woocommerce_single\";a:5:{s:4:\"file\";s:24:\"cat-interior-600x600.png\";s:5:\"width\";i:600;s:6:\"height\";i:600;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:34248;}s:29:\"woocommerce_gallery_thumbnail\";a:5:{s:4:\"file\";s:24:\"cat-interior-100x100.png\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:3166;}}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}');
INSERT INTO `wp_postmeta` VALUES (67,26,'_wp_attachment_image_alt','ShineDrive Cat Interior');
INSERT INTO `wp_postmeta` VALUES (68,27,'_wp_attached_file','2026/12/cat-kits.png');
INSERT INTO `wp_postmeta` VALUES (69,27,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:800;s:6:\"height\";i:800;s:4:\"file\";s:20:\"2026/12/cat-kits.png\";s:8:\"filesize\";i:33240;s:5:\"sizes\";a:6:{s:6:\"medium\";a:5:{s:4:\"file\";s:20:\"cat-kits-300x300.png\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:12205;}s:9:\"thumbnail\";a:5:{s:4:\"file\";s:20:\"cat-kits-150x150.png\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:4958;}s:12:\"medium_large\";a:5:{s:4:\"file\";s:20:\"cat-kits-768x768.png\";s:5:\"width\";i:768;s:6:\"height\";i:768;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:57844;}s:21:\"woocommerce_thumbnail\";a:6:{s:4:\"file\";s:20:\"cat-kits-300x300.png\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:12205;s:9:\"uncropped\";b:0;}s:18:\"woocommerce_single\";a:5:{s:4:\"file\";s:20:\"cat-kits-600x600.png\";s:5:\"width\";i:600;s:6:\"height\";i:600;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:31890;}s:29:\"woocommerce_gallery_thumbnail\";a:5:{s:4:\"file\";s:20:\"cat-kits-100x100.png\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:3005;}}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}');
INSERT INTO `wp_postmeta` VALUES (70,27,'_wp_attachment_image_alt','ShineDrive Cat Kits');
INSERT INTO `wp_postmeta` VALUES (71,28,'_wp_attached_file','2026/12/cat-tyre.png');
INSERT INTO `wp_postmeta` VALUES (72,28,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:800;s:6:\"height\";i:800;s:4:\"file\";s:20:\"2026/12/cat-tyre.png\";s:8:\"filesize\";i:38416;s:5:\"sizes\";a:6:{s:6:\"medium\";a:5:{s:4:\"file\";s:20:\"cat-tyre-300x300.png\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:12322;}s:9:\"thumbnail\";a:5:{s:4:\"file\";s:20:\"cat-tyre-150x150.png\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:5207;}s:12:\"medium_large\";a:5:{s:4:\"file\";s:20:\"cat-tyre-768x768.png\";s:5:\"width\";i:768;s:6:\"height\";i:768;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:62281;}s:21:\"woocommerce_thumbnail\";a:6:{s:4:\"file\";s:20:\"cat-tyre-300x300.png\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:12322;s:9:\"uncropped\";b:0;}s:18:\"woocommerce_single\";a:5:{s:4:\"file\";s:20:\"cat-tyre-600x600.png\";s:5:\"width\";i:600;s:6:\"height\";i:600;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:34252;}s:29:\"woocommerce_gallery_thumbnail\";a:5:{s:4:\"file\";s:20:\"cat-tyre-100x100.png\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:3054;}}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}');
INSERT INTO `wp_postmeta` VALUES (73,28,'_wp_attachment_image_alt','ShineDrive Cat Tyre');
INSERT INTO `wp_postmeta` VALUES (74,29,'_wp_attached_file','2026/12/complete-car-care-kit.png');
INSERT INTO `wp_postmeta` VALUES (75,29,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:1200;s:6:\"height\";i:1200;s:4:\"file\";s:33:\"2026/12/complete-car-care-kit.png\";s:8:\"filesize\";i:441415;s:5:\"sizes\";a:7:{s:6:\"medium\";a:5:{s:4:\"file\";s:33:\"complete-car-care-kit-300x300.png\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:31610;}s:5:\"large\";a:5:{s:4:\"file\";s:35:\"complete-car-care-kit-1024x1024.png\";s:5:\"width\";i:1024;s:6:\"height\";i:1024;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:479736;}s:9:\"thumbnail\";a:5:{s:4:\"file\";s:33:\"complete-car-care-kit-150x150.png\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:12582;}s:12:\"medium_large\";a:5:{s:4:\"file\";s:33:\"complete-car-care-kit-768x768.png\";s:5:\"width\";i:768;s:6:\"height\";i:768;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:221197;}s:21:\"woocommerce_thumbnail\";a:6:{s:4:\"file\";s:33:\"complete-car-care-kit-300x300.png\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:31610;s:9:\"uncropped\";b:0;}s:18:\"woocommerce_single\";a:5:{s:4:\"file\";s:33:\"complete-car-care-kit-600x600.png\";s:5:\"width\";i:600;s:6:\"height\";i:600;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:103369;}s:29:\"woocommerce_gallery_thumbnail\";a:5:{s:4:\"file\";s:33:\"complete-car-care-kit-100x100.png\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:7763;}}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}');
INSERT INTO `wp_postmeta` VALUES (76,29,'_wp_attachment_image_alt','ShineDrive Complete Car Care Kit');
INSERT INTO `wp_postmeta` VALUES (77,30,'_wp_attached_file','2026/12/exterior-wash-kit.png');
INSERT INTO `wp_postmeta` VALUES (78,30,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:1200;s:6:\"height\";i:1200;s:4:\"file\";s:29:\"2026/12/exterior-wash-kit.png\";s:8:\"filesize\";i:433434;s:5:\"sizes\";a:7:{s:6:\"medium\";a:5:{s:4:\"file\";s:29:\"exterior-wash-kit-300x300.png\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:20043;}s:5:\"large\";a:5:{s:4:\"file\";s:31:\"exterior-wash-kit-1024x1024.png\";s:5:\"width\";i:1024;s:6:\"height\";i:1024;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:477141;}s:9:\"thumbnail\";a:5:{s:4:\"file\";s:29:\"exterior-wash-kit-150x150.png\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:7656;}s:12:\"medium_large\";a:5:{s:4:\"file\";s:29:\"exterior-wash-kit-768x768.png\";s:5:\"width\";i:768;s:6:\"height\";i:768;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:198247;}s:21:\"woocommerce_thumbnail\";a:6:{s:4:\"file\";s:29:\"exterior-wash-kit-300x300.png\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:20043;s:9:\"uncropped\";b:0;}s:18:\"woocommerce_single\";a:5:{s:4:\"file\";s:29:\"exterior-wash-kit-600x600.png\";s:5:\"width\";i:600;s:6:\"height\";i:600;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:85930;}s:29:\"woocommerce_gallery_thumbnail\";a:5:{s:4:\"file\";s:29:\"exterior-wash-kit-100x100.png\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:4788;}}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}');
INSERT INTO `wp_postmeta` VALUES (79,30,'_wp_attachment_image_alt','ShineDrive Exterior Wash Kit');
INSERT INTO `wp_postmeta` VALUES (80,31,'_wp_attached_file','2026/12/glass-cleanser-uses.png');
INSERT INTO `wp_postmeta` VALUES (81,31,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:1200;s:6:\"height\";i:1200;s:4:\"file\";s:31:\"2026/12/glass-cleanser-uses.png\";s:8:\"filesize\";i:78092;s:5:\"sizes\";a:7:{s:6:\"medium\";a:5:{s:4:\"file\";s:31:\"glass-cleanser-uses-300x300.png\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:15822;}s:5:\"large\";a:5:{s:4:\"file\";s:33:\"glass-cleanser-uses-1024x1024.png\";s:5:\"width\";i:1024;s:6:\"height\";i:1024;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:105786;}s:9:\"thumbnail\";a:5:{s:4:\"file\";s:31:\"glass-cleanser-uses-150x150.png\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:6703;}s:12:\"medium_large\";a:5:{s:4:\"file\";s:31:\"glass-cleanser-uses-768x768.png\";s:5:\"width\";i:768;s:6:\"height\";i:768;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:63894;}s:21:\"woocommerce_thumbnail\";a:6:{s:4:\"file\";s:31:\"glass-cleanser-uses-300x300.png\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:15822;s:9:\"uncropped\";b:0;}s:18:\"woocommerce_single\";a:5:{s:4:\"file\";s:31:\"glass-cleanser-uses-600x600.png\";s:5:\"width\";i:600;s:6:\"height\";i:600;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:35847;}s:29:\"woocommerce_gallery_thumbnail\";a:5:{s:4:\"file\";s:31:\"glass-cleanser-uses-100x100.png\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:4263;}}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}');
INSERT INTO `wp_postmeta` VALUES (82,31,'_wp_attachment_image_alt','ShineDrive Glass Cleanser Uses');
INSERT INTO `wp_postmeta` VALUES (83,32,'_wp_attached_file','2026/12/glass-cleanser.png');
INSERT INTO `wp_postmeta` VALUES (84,32,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:1200;s:6:\"height\";i:1200;s:4:\"file\";s:26:\"2026/12/glass-cleanser.png\";s:8:\"filesize\";i:441834;s:5:\"sizes\";a:7:{s:6:\"medium\";a:5:{s:4:\"file\";s:26:\"glass-cleanser-300x300.png\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:19271;}s:5:\"large\";a:5:{s:4:\"file\";s:28:\"glass-cleanser-1024x1024.png\";s:5:\"width\";i:1024;s:6:\"height\";i:1024;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:471747;}s:9:\"thumbnail\";a:5:{s:4:\"file\";s:26:\"glass-cleanser-150x150.png\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:7348;}s:12:\"medium_large\";a:5:{s:4:\"file\";s:26:\"glass-cleanser-768x768.png\";s:5:\"width\";i:768;s:6:\"height\";i:768;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:191602;}s:21:\"woocommerce_thumbnail\";a:6:{s:4:\"file\";s:26:\"glass-cleanser-300x300.png\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:19271;s:9:\"uncropped\";b:0;}s:18:\"woocommerce_single\";a:5:{s:4:\"file\";s:26:\"glass-cleanser-600x600.png\";s:5:\"width\";i:600;s:6:\"height\";i:600;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:84314;}s:29:\"woocommerce_gallery_thumbnail\";a:5:{s:4:\"file\";s:26:\"glass-cleanser-100x100.png\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:4604;}}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}');
INSERT INTO `wp_postmeta` VALUES (85,32,'_wp_attachment_image_alt','ShineDrive Glass Cleanser');
INSERT INTO `wp_postmeta` VALUES (86,33,'_wp_attached_file','2026/12/hero-lineup.png');
INSERT INTO `wp_postmeta` VALUES (87,33,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:1400;s:6:\"height\";i:1000;s:4:\"file\";s:23:\"2026/12/hero-lineup.png\";s:8:\"filesize\";i:331210;s:5:\"sizes\";a:7:{s:6:\"medium\";a:5:{s:4:\"file\";s:23:\"hero-lineup-300x214.png\";s:5:\"width\";i:300;s:6:\"height\";i:214;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:54806;}s:5:\"large\";a:5:{s:4:\"file\";s:24:\"hero-lineup-1024x731.png\";s:5:\"width\";i:1024;s:6:\"height\";i:731;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:398772;}s:9:\"thumbnail\";a:5:{s:4:\"file\";s:23:\"hero-lineup-150x150.png\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:22922;}s:12:\"medium_large\";a:5:{s:4:\"file\";s:23:\"hero-lineup-768x549.png\";s:5:\"width\";i:768;s:6:\"height\";i:549;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:248350;}s:21:\"woocommerce_thumbnail\";a:6:{s:4:\"file\";s:23:\"hero-lineup-300x300.png\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:69832;s:9:\"uncropped\";b:0;}s:18:\"woocommerce_single\";a:5:{s:4:\"file\";s:23:\"hero-lineup-600x429.png\";s:5:\"width\";i:600;s:6:\"height\";i:429;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:164583;}s:29:\"woocommerce_gallery_thumbnail\";a:5:{s:4:\"file\";s:23:\"hero-lineup-100x100.png\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:11930;}}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}');
INSERT INTO `wp_postmeta` VALUES (88,33,'_wp_attachment_image_alt','ShineDrive Hero Lineup');
INSERT INTO `wp_postmeta` VALUES (89,34,'_wp_attached_file','2026/12/interior-care-kit.png');
INSERT INTO `wp_postmeta` VALUES (90,34,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:1200;s:6:\"height\";i:1200;s:4:\"file\";s:29:\"2026/12/interior-care-kit.png\";s:8:\"filesize\";i:441500;s:5:\"sizes\";a:7:{s:6:\"medium\";a:5:{s:4:\"file\";s:29:\"interior-care-kit-300x300.png\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:20963;}s:5:\"large\";a:5:{s:4:\"file\";s:31:\"interior-care-kit-1024x1024.png\";s:5:\"width\";i:1024;s:6:\"height\";i:1024;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:477964;}s:9:\"thumbnail\";a:5:{s:4:\"file\";s:29:\"interior-care-kit-150x150.png\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:7944;}s:12:\"medium_large\";a:5:{s:4:\"file\";s:29:\"interior-care-kit-768x768.png\";s:5:\"width\";i:768;s:6:\"height\";i:768;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:198718;}s:21:\"woocommerce_thumbnail\";a:6:{s:4:\"file\";s:29:\"interior-care-kit-300x300.png\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:20963;s:9:\"uncropped\";b:0;}s:18:\"woocommerce_single\";a:5:{s:4:\"file\";s:29:\"interior-care-kit-600x600.png\";s:5:\"width\";i:600;s:6:\"height\";i:600;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:85250;}s:29:\"woocommerce_gallery_thumbnail\";a:5:{s:4:\"file\";s:29:\"interior-care-kit-100x100.png\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:5131;}}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}');
INSERT INTO `wp_postmeta` VALUES (91,34,'_wp_attachment_image_alt','ShineDrive Interior Care Kit');
INSERT INTO `wp_postmeta` VALUES (92,35,'_wp_attached_file','2026/12/interior-cleanser-uses.png');
INSERT INTO `wp_postmeta` VALUES (93,35,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:1200;s:6:\"height\";i:1200;s:4:\"file\";s:34:\"2026/12/interior-cleanser-uses.png\";s:8:\"filesize\";i:73020;s:5:\"sizes\";a:7:{s:6:\"medium\";a:5:{s:4:\"file\";s:34:\"interior-cleanser-uses-300x300.png\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:15403;}s:5:\"large\";a:5:{s:4:\"file\";s:36:\"interior-cleanser-uses-1024x1024.png\";s:5:\"width\";i:1024;s:6:\"height\";i:1024;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:102345;}s:9:\"thumbnail\";a:5:{s:4:\"file\";s:34:\"interior-cleanser-uses-150x150.png\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:6718;}s:12:\"medium_large\";a:5:{s:4:\"file\";s:34:\"interior-cleanser-uses-768x768.png\";s:5:\"width\";i:768;s:6:\"height\";i:768;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:62584;}s:21:\"woocommerce_thumbnail\";a:6:{s:4:\"file\";s:34:\"interior-cleanser-uses-300x300.png\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:15403;s:9:\"uncropped\";b:0;}s:18:\"woocommerce_single\";a:5:{s:4:\"file\";s:34:\"interior-cleanser-uses-600x600.png\";s:5:\"width\";i:600;s:6:\"height\";i:600;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:34940;}s:29:\"woocommerce_gallery_thumbnail\";a:5:{s:4:\"file\";s:34:\"interior-cleanser-uses-100x100.png\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:4240;}}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}');
INSERT INTO `wp_postmeta` VALUES (94,35,'_wp_attachment_image_alt','ShineDrive Interior Cleanser Uses');
INSERT INTO `wp_postmeta` VALUES (95,36,'_wp_attached_file','2026/12/interior-cleanser.png');
INSERT INTO `wp_postmeta` VALUES (96,36,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:1200;s:6:\"height\";i:1200;s:4:\"file\";s:29:\"2026/12/interior-cleanser.png\";s:8:\"filesize\";i:443533;s:5:\"sizes\";a:7:{s:6:\"medium\";a:5:{s:4:\"file\";s:29:\"interior-cleanser-300x300.png\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:19246;}s:5:\"large\";a:5:{s:4:\"file\";s:31:\"interior-cleanser-1024x1024.png\";s:5:\"width\";i:1024;s:6:\"height\";i:1024;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:472795;}s:9:\"thumbnail\";a:5:{s:4:\"file\";s:29:\"interior-cleanser-150x150.png\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:7460;}s:12:\"medium_large\";a:5:{s:4:\"file\";s:29:\"interior-cleanser-768x768.png\";s:5:\"width\";i:768;s:6:\"height\";i:768;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:192173;}s:21:\"woocommerce_thumbnail\";a:6:{s:4:\"file\";s:29:\"interior-cleanser-300x300.png\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:19246;s:9:\"uncropped\";b:0;}s:18:\"woocommerce_single\";a:5:{s:4:\"file\";s:29:\"interior-cleanser-600x600.png\";s:5:\"width\";i:600;s:6:\"height\";i:600;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:83182;}s:29:\"woocommerce_gallery_thumbnail\";a:5:{s:4:\"file\";s:29:\"interior-cleanser-100x100.png\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:4659;}}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}');
INSERT INTO `wp_postmeta` VALUES (97,36,'_wp_attachment_image_alt','ShineDrive Interior Cleanser');
INSERT INTO `wp_postmeta` VALUES (98,37,'_wp_attached_file','2026/12/kits-promo.png');
INSERT INTO `wp_postmeta` VALUES (99,37,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:1200;s:6:\"height\";i:900;s:4:\"file\";s:22:\"2026/12/kits-promo.png\";s:8:\"filesize\";i:188982;s:5:\"sizes\";a:7:{s:6:\"medium\";a:5:{s:4:\"file\";s:22:\"kits-promo-300x225.png\";s:5:\"width\";i:300;s:6:\"height\";i:225;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:21680;}s:5:\"large\";a:5:{s:4:\"file\";s:23:\"kits-promo-1024x768.png\";s:5:\"width\";i:1024;s:6:\"height\";i:768;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:187756;}s:9:\"thumbnail\";a:5:{s:4:\"file\";s:22:\"kits-promo-150x150.png\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:11443;}s:12:\"medium_large\";a:5:{s:4:\"file\";s:22:\"kits-promo-768x576.png\";s:5:\"width\";i:768;s:6:\"height\";i:576;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:104770;}s:21:\"woocommerce_thumbnail\";a:6:{s:4:\"file\";s:22:\"kits-promo-300x300.png\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:30688;s:9:\"uncropped\";b:0;}s:18:\"woocommerce_single\";a:5:{s:4:\"file\";s:22:\"kits-promo-600x450.png\";s:5:\"width\";i:600;s:6:\"height\";i:450;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:54401;}s:29:\"woocommerce_gallery_thumbnail\";a:5:{s:4:\"file\";s:22:\"kits-promo-100x100.png\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:7297;}}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}');
INSERT INTO `wp_postmeta` VALUES (100,37,'_wp_attachment_image_alt','ShineDrive Kits Promo');
INSERT INTO `wp_postmeta` VALUES (101,38,'_wp_attached_file','2026/12/logo-dark.png');
INSERT INTO `wp_postmeta` VALUES (102,38,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:760;s:6:\"height\";i:200;s:4:\"file\";s:21:\"2026/12/logo-dark.png\";s:8:\"filesize\";i:16009;s:5:\"sizes\";a:5:{s:6:\"medium\";a:5:{s:4:\"file\";s:20:\"logo-dark-300x79.png\";s:5:\"width\";i:300;s:6:\"height\";i:79;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:6970;}s:9:\"thumbnail\";a:5:{s:4:\"file\";s:21:\"logo-dark-150x150.png\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:3117;}s:21:\"woocommerce_thumbnail\";a:6:{s:4:\"file\";s:21:\"logo-dark-300x200.png\";s:5:\"width\";i:300;s:6:\"height\";i:200;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:5046;s:9:\"uncropped\";b:0;}s:18:\"woocommerce_single\";a:5:{s:4:\"file\";s:21:\"logo-dark-600x158.png\";s:5:\"width\";i:600;s:6:\"height\";i:158;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:16069;}s:29:\"woocommerce_gallery_thumbnail\";a:5:{s:4:\"file\";s:21:\"logo-dark-100x100.png\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:1718;}}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}');
INSERT INTO `wp_postmeta` VALUES (103,38,'_wp_attachment_image_alt','ShineDrive Logo Dark');
INSERT INTO `wp_postmeta` VALUES (104,39,'_wp_attached_file','2026/12/logo-light.png');
INSERT INTO `wp_postmeta` VALUES (105,39,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:760;s:6:\"height\";i:200;s:4:\"file\";s:22:\"2026/12/logo-light.png\";s:8:\"filesize\";i:14971;s:5:\"sizes\";a:5:{s:6:\"medium\";a:5:{s:4:\"file\";s:21:\"logo-light-300x79.png\";s:5:\"width\";i:300;s:6:\"height\";i:79;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:6442;}s:9:\"thumbnail\";a:5:{s:4:\"file\";s:22:\"logo-light-150x150.png\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:2387;}s:21:\"woocommerce_thumbnail\";a:6:{s:4:\"file\";s:22:\"logo-light-300x200.png\";s:5:\"width\";i:300;s:6:\"height\";i:200;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:4133;s:9:\"uncropped\";b:0;}s:18:\"woocommerce_single\";a:5:{s:4:\"file\";s:22:\"logo-light-600x158.png\";s:5:\"width\";i:600;s:6:\"height\";i:158;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:14979;}s:29:\"woocommerce_gallery_thumbnail\";a:5:{s:4:\"file\";s:22:\"logo-light-100x100.png\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:1340;}}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}');
INSERT INTO `wp_postmeta` VALUES (106,39,'_wp_attachment_image_alt','ShineDrive Logo Light');
INSERT INTO `wp_postmeta` VALUES (107,40,'_wp_attached_file','2026/12/microfiber-cloth-1.png');
INSERT INTO `wp_postmeta` VALUES (108,40,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:1200;s:6:\"height\";i:1200;s:4:\"file\";s:30:\"2026/12/microfiber-cloth-1.png\";s:8:\"filesize\";i:383195;s:5:\"sizes\";a:7:{s:6:\"medium\";a:5:{s:4:\"file\";s:30:\"microfiber-cloth-1-300x300.png\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:16550;}s:5:\"large\";a:5:{s:4:\"file\";s:32:\"microfiber-cloth-1-1024x1024.png\";s:5:\"width\";i:1024;s:6:\"height\";i:1024;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:421376;}s:9:\"thumbnail\";a:5:{s:4:\"file\";s:30:\"microfiber-cloth-1-150x150.png\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:6101;}s:12:\"medium_large\";a:5:{s:4:\"file\";s:30:\"microfiber-cloth-1-768x768.png\";s:5:\"width\";i:768;s:6:\"height\";i:768;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:176890;}s:21:\"woocommerce_thumbnail\";a:6:{s:4:\"file\";s:30:\"microfiber-cloth-1-300x300.png\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:16550;s:9:\"uncropped\";b:0;}s:18:\"woocommerce_single\";a:5:{s:4:\"file\";s:30:\"microfiber-cloth-1-600x600.png\";s:5:\"width\";i:600;s:6:\"height\";i:600;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:69660;}s:29:\"woocommerce_gallery_thumbnail\";a:5:{s:4:\"file\";s:30:\"microfiber-cloth-1-100x100.png\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:3621;}}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}');
INSERT INTO `wp_postmeta` VALUES (109,40,'_wp_attachment_image_alt','ShineDrive Microfiber Cloth 1');
INSERT INTO `wp_postmeta` VALUES (110,41,'_wp_attached_file','2026/12/microfiber-cloth-5.png');
INSERT INTO `wp_postmeta` VALUES (111,41,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:1200;s:6:\"height\";i:1200;s:4:\"file\";s:30:\"2026/12/microfiber-cloth-5.png\";s:8:\"filesize\";i:365481;s:5:\"sizes\";a:7:{s:6:\"medium\";a:5:{s:4:\"file\";s:30:\"microfiber-cloth-5-300x300.png\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:21811;}s:5:\"large\";a:5:{s:4:\"file\";s:32:\"microfiber-cloth-5-1024x1024.png\";s:5:\"width\";i:1024;s:6:\"height\";i:1024;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:408607;}s:9:\"thumbnail\";a:5:{s:4:\"file\";s:30:\"microfiber-cloth-5-150x150.png\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:8322;}s:12:\"medium_large\";a:5:{s:4:\"file\";s:30:\"microfiber-cloth-5-768x768.png\";s:5:\"width\";i:768;s:6:\"height\";i:768;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:173146;}s:21:\"woocommerce_thumbnail\";a:6:{s:4:\"file\";s:30:\"microfiber-cloth-5-300x300.png\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:21811;s:9:\"uncropped\";b:0;}s:18:\"woocommerce_single\";a:5:{s:4:\"file\";s:30:\"microfiber-cloth-5-600x600.png\";s:5:\"width\";i:600;s:6:\"height\";i:600;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:75613;}s:29:\"woocommerce_gallery_thumbnail\";a:5:{s:4:\"file\";s:30:\"microfiber-cloth-5-100x100.png\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:4246;}}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}');
INSERT INTO `wp_postmeta` VALUES (112,41,'_wp_attachment_image_alt','ShineDrive Microfiber Cloth 5');
INSERT INTO `wp_postmeta` VALUES (113,42,'_wp_attached_file','2026/12/microfiber-cloth-uses.png');
INSERT INTO `wp_postmeta` VALUES (114,42,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:1200;s:6:\"height\";i:1200;s:4:\"file\";s:33:\"2026/12/microfiber-cloth-uses.png\";s:8:\"filesize\";i:53329;s:5:\"sizes\";a:7:{s:6:\"medium\";a:5:{s:4:\"file\";s:33:\"microfiber-cloth-uses-300x300.png\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:14788;}s:5:\"large\";a:5:{s:4:\"file\";s:35:\"microfiber-cloth-uses-1024x1024.png\";s:5:\"width\";i:1024;s:6:\"height\";i:1024;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:83538;}s:9:\"thumbnail\";a:5:{s:4:\"file\";s:33:\"microfiber-cloth-uses-150x150.png\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:6109;}s:12:\"medium_large\";a:5:{s:4:\"file\";s:33:\"microfiber-cloth-uses-768x768.png\";s:5:\"width\";i:768;s:6:\"height\";i:768;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:59598;}s:21:\"woocommerce_thumbnail\";a:6:{s:4:\"file\";s:33:\"microfiber-cloth-uses-300x300.png\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:14788;s:9:\"uncropped\";b:0;}s:18:\"woocommerce_single\";a:5:{s:4:\"file\";s:33:\"microfiber-cloth-uses-600x600.png\";s:5:\"width\";i:600;s:6:\"height\";i:600;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:30957;}s:29:\"woocommerce_gallery_thumbnail\";a:5:{s:4:\"file\";s:33:\"microfiber-cloth-uses-100x100.png\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:3780;}}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}');
INSERT INTO `wp_postmeta` VALUES (115,42,'_wp_attachment_image_alt','ShineDrive Microfiber Cloth Uses');
INSERT INTO `wp_postmeta` VALUES (116,43,'_wp_attached_file','2026/12/microfiber-cloth.png');
INSERT INTO `wp_postmeta` VALUES (117,43,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:1200;s:6:\"height\";i:1200;s:4:\"file\";s:28:\"2026/12/microfiber-cloth.png\";s:8:\"filesize\";i:371370;s:5:\"sizes\";a:7:{s:6:\"medium\";a:5:{s:4:\"file\";s:28:\"microfiber-cloth-300x300.png\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:19429;}s:5:\"large\";a:5:{s:4:\"file\";s:30:\"microfiber-cloth-1024x1024.png\";s:5:\"width\";i:1024;s:6:\"height\";i:1024;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:422409;}s:9:\"thumbnail\";a:5:{s:4:\"file\";s:28:\"microfiber-cloth-150x150.png\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:7466;}s:12:\"medium_large\";a:5:{s:4:\"file\";s:28:\"microfiber-cloth-768x768.png\";s:5:\"width\";i:768;s:6:\"height\";i:768;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:186886;}s:21:\"woocommerce_thumbnail\";a:6:{s:4:\"file\";s:28:\"microfiber-cloth-300x300.png\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:19429;s:9:\"uncropped\";b:0;}s:18:\"woocommerce_single\";a:5:{s:4:\"file\";s:28:\"microfiber-cloth-600x600.png\";s:5:\"width\";i:600;s:6:\"height\";i:600;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:72841;}s:29:\"woocommerce_gallery_thumbnail\";a:5:{s:4:\"file\";s:28:\"microfiber-cloth-100x100.png\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:3961;}}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}');
INSERT INTO `wp_postmeta` VALUES (118,43,'_wp_attachment_image_alt','ShineDrive Microfiber Cloth');
INSERT INTO `wp_postmeta` VALUES (119,44,'_wp_attached_file','2026/12/site-icon.png');
INSERT INTO `wp_postmeta` VALUES (120,44,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:512;s:6:\"height\";i:512;s:4:\"file\";s:21:\"2026/12/site-icon.png\";s:8:\"filesize\";i:17016;s:5:\"sizes\";a:4:{s:6:\"medium\";a:5:{s:4:\"file\";s:21:\"site-icon-300x300.png\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:12553;}s:9:\"thumbnail\";a:5:{s:4:\"file\";s:21:\"site-icon-150x150.png\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:5449;}s:21:\"woocommerce_thumbnail\";a:6:{s:4:\"file\";s:21:\"site-icon-300x300.png\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:12553;s:9:\"uncropped\";b:0;}s:29:\"woocommerce_gallery_thumbnail\";a:5:{s:4:\"file\";s:21:\"site-icon-100x100.png\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:3428;}}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}');
INSERT INTO `wp_postmeta` VALUES (121,44,'_wp_attachment_image_alt','ShineDrive Site Icon');
INSERT INTO `wp_postmeta` VALUES (122,45,'_wp_attached_file','2026/12/tyre-polisher-uses.png');
INSERT INTO `wp_postmeta` VALUES (123,45,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:1200;s:6:\"height\";i:1200;s:4:\"file\";s:30:\"2026/12/tyre-polisher-uses.png\";s:8:\"filesize\";i:67560;s:5:\"sizes\";a:7:{s:6:\"medium\";a:5:{s:4:\"file\";s:30:\"tyre-polisher-uses-300x300.png\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:14265;}s:5:\"large\";a:5:{s:4:\"file\";s:32:\"tyre-polisher-uses-1024x1024.png\";s:5:\"width\";i:1024;s:6:\"height\";i:1024;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:95084;}s:9:\"thumbnail\";a:5:{s:4:\"file\";s:30:\"tyre-polisher-uses-150x150.png\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:6303;}s:12:\"medium_large\";a:5:{s:4:\"file\";s:30:\"tyre-polisher-uses-768x768.png\";s:5:\"width\";i:768;s:6:\"height\";i:768;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:58295;}s:21:\"woocommerce_thumbnail\";a:6:{s:4:\"file\";s:30:\"tyre-polisher-uses-300x300.png\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:14265;s:9:\"uncropped\";b:0;}s:18:\"woocommerce_single\";a:5:{s:4:\"file\";s:30:\"tyre-polisher-uses-600x600.png\";s:5:\"width\";i:600;s:6:\"height\";i:600;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:33350;}s:29:\"woocommerce_gallery_thumbnail\";a:5:{s:4:\"file\";s:30:\"tyre-polisher-uses-100x100.png\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:3950;}}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}');
INSERT INTO `wp_postmeta` VALUES (124,45,'_wp_attachment_image_alt','ShineDrive Tyre Polisher Uses');
INSERT INTO `wp_postmeta` VALUES (125,46,'_wp_attached_file','2026/12/tyre-polisher.png');
INSERT INTO `wp_postmeta` VALUES (126,46,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:1200;s:6:\"height\";i:1200;s:4:\"file\";s:25:\"2026/12/tyre-polisher.png\";s:8:\"filesize\";i:421247;s:5:\"sizes\";a:7:{s:6:\"medium\";a:5:{s:4:\"file\";s:25:\"tyre-polisher-300x300.png\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:18481;}s:5:\"large\";a:5:{s:4:\"file\";s:27:\"tyre-polisher-1024x1024.png\";s:5:\"width\";i:1024;s:6:\"height\";i:1024;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:450210;}s:9:\"thumbnail\";a:5:{s:4:\"file\";s:25:\"tyre-polisher-150x150.png\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:6932;}s:12:\"medium_large\";a:5:{s:4:\"file\";s:25:\"tyre-polisher-768x768.png\";s:5:\"width\";i:768;s:6:\"height\";i:768;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:184255;}s:21:\"woocommerce_thumbnail\";a:6:{s:4:\"file\";s:25:\"tyre-polisher-300x300.png\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:18481;s:9:\"uncropped\";b:0;}s:18:\"woocommerce_single\";a:5:{s:4:\"file\";s:25:\"tyre-polisher-600x600.png\";s:5:\"width\";i:600;s:6:\"height\";i:600;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:77989;}s:29:\"woocommerce_gallery_thumbnail\";a:5:{s:4:\"file\";s:25:\"tyre-polisher-100x100.png\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:4346;}}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}');
INSERT INTO `wp_postmeta` VALUES (127,46,'_wp_attachment_image_alt','ShineDrive Tyre Polisher');
INSERT INTO `wp_postmeta` VALUES (128,47,'_sku','SD-APC-500');
INSERT INTO `wp_postmeta` VALUES (129,47,'_regular_price','899');
INSERT INTO `wp_postmeta` VALUES (130,47,'total_sales','0');
INSERT INTO `wp_postmeta` VALUES (131,47,'_tax_status','taxable');
INSERT INTO `wp_postmeta` VALUES (132,47,'_tax_class','');
INSERT INTO `wp_postmeta` VALUES (133,47,'_manage_stock','yes');
INSERT INTO `wp_postmeta` VALUES (134,47,'_backorders','no');
INSERT INTO `wp_postmeta` VALUES (135,47,'_low_stock_amount','5');
INSERT INTO `wp_postmeta` VALUES (136,47,'_sold_individually','no');
INSERT INTO `wp_postmeta` VALUES (137,47,'_weight','0.6');
INSERT INTO `wp_postmeta` VALUES (138,47,'_virtual','no');
INSERT INTO `wp_postmeta` VALUES (139,47,'_downloadable','no');
INSERT INTO `wp_postmeta` VALUES (140,47,'_product_image_gallery','16');
INSERT INTO `wp_postmeta` VALUES (141,47,'_download_limit','-1');
INSERT INTO `wp_postmeta` VALUES (142,47,'_download_expiry','-1');
INSERT INTO `wp_postmeta` VALUES (143,47,'_thumbnail_id','17');
INSERT INTO `wp_postmeta` VALUES (144,47,'_stock','50');
INSERT INTO `wp_postmeta` VALUES (145,47,'_stock_status','instock');
INSERT INTO `wp_postmeta` VALUES (146,47,'_wc_average_rating','0');
INSERT INTO `wp_postmeta` VALUES (147,47,'_wc_review_count','0');
INSERT INTO `wp_postmeta` VALUES (148,47,'_product_version','11.4.1');
INSERT INTO `wp_postmeta` VALUES (149,47,'_price','899');
INSERT INTO `wp_postmeta` VALUES (150,48,'_sku','SD-TYR-500');
INSERT INTO `wp_postmeta` VALUES (151,48,'_regular_price','999');
INSERT INTO `wp_postmeta` VALUES (152,48,'total_sales','0');
INSERT INTO `wp_postmeta` VALUES (153,48,'_tax_status','taxable');
INSERT INTO `wp_postmeta` VALUES (154,48,'_tax_class','');
INSERT INTO `wp_postmeta` VALUES (155,48,'_manage_stock','yes');
INSERT INTO `wp_postmeta` VALUES (156,48,'_backorders','no');
INSERT INTO `wp_postmeta` VALUES (157,48,'_low_stock_amount','5');
INSERT INTO `wp_postmeta` VALUES (158,48,'_sold_individually','no');
INSERT INTO `wp_postmeta` VALUES (159,48,'_weight','0.6');
INSERT INTO `wp_postmeta` VALUES (160,48,'_virtual','no');
INSERT INTO `wp_postmeta` VALUES (161,48,'_downloadable','no');
INSERT INTO `wp_postmeta` VALUES (162,48,'_product_image_gallery','45');
INSERT INTO `wp_postmeta` VALUES (163,48,'_download_limit','-1');
INSERT INTO `wp_postmeta` VALUES (164,48,'_download_expiry','-1');
INSERT INTO `wp_postmeta` VALUES (165,48,'_thumbnail_id','46');
INSERT INTO `wp_postmeta` VALUES (166,48,'_stock','50');
INSERT INTO `wp_postmeta` VALUES (167,48,'_stock_status','instock');
INSERT INTO `wp_postmeta` VALUES (168,48,'_wc_average_rating','0');
INSERT INTO `wp_postmeta` VALUES (169,48,'_wc_review_count','0');
INSERT INTO `wp_postmeta` VALUES (170,48,'_product_version','11.4.1');
INSERT INTO `wp_postmeta` VALUES (171,48,'_price','999');
INSERT INTO `wp_postmeta` VALUES (172,49,'_sku','SD-INT-500');
INSERT INTO `wp_postmeta` VALUES (173,49,'_regular_price','949');
INSERT INTO `wp_postmeta` VALUES (174,49,'total_sales','0');
INSERT INTO `wp_postmeta` VALUES (175,49,'_tax_status','taxable');
INSERT INTO `wp_postmeta` VALUES (176,49,'_tax_class','');
INSERT INTO `wp_postmeta` VALUES (177,49,'_manage_stock','yes');
INSERT INTO `wp_postmeta` VALUES (178,49,'_backorders','no');
INSERT INTO `wp_postmeta` VALUES (179,49,'_low_stock_amount','5');
INSERT INTO `wp_postmeta` VALUES (180,49,'_sold_individually','no');
INSERT INTO `wp_postmeta` VALUES (181,49,'_weight','0.6');
INSERT INTO `wp_postmeta` VALUES (182,49,'_virtual','no');
INSERT INTO `wp_postmeta` VALUES (183,49,'_downloadable','no');
INSERT INTO `wp_postmeta` VALUES (184,49,'_product_image_gallery','35');
INSERT INTO `wp_postmeta` VALUES (185,49,'_download_limit','-1');
INSERT INTO `wp_postmeta` VALUES (186,49,'_download_expiry','-1');
INSERT INTO `wp_postmeta` VALUES (187,49,'_thumbnail_id','36');
INSERT INTO `wp_postmeta` VALUES (188,49,'_stock','50');
INSERT INTO `wp_postmeta` VALUES (189,49,'_stock_status','instock');
INSERT INTO `wp_postmeta` VALUES (190,49,'_wc_average_rating','0');
INSERT INTO `wp_postmeta` VALUES (191,49,'_wc_review_count','0');
INSERT INTO `wp_postmeta` VALUES (192,49,'_product_version','11.4.1');
INSERT INTO `wp_postmeta` VALUES (193,49,'_price','949');
INSERT INTO `wp_postmeta` VALUES (194,50,'_sku','SD-GLS-500');
INSERT INTO `wp_postmeta` VALUES (195,50,'_regular_price','749');
INSERT INTO `wp_postmeta` VALUES (196,50,'total_sales','1');
INSERT INTO `wp_postmeta` VALUES (197,50,'_tax_status','taxable');
INSERT INTO `wp_postmeta` VALUES (198,50,'_tax_class','');
INSERT INTO `wp_postmeta` VALUES (199,50,'_manage_stock','yes');
INSERT INTO `wp_postmeta` VALUES (200,50,'_backorders','no');
INSERT INTO `wp_postmeta` VALUES (201,50,'_low_stock_amount','5');
INSERT INTO `wp_postmeta` VALUES (202,50,'_sold_individually','no');
INSERT INTO `wp_postmeta` VALUES (203,50,'_weight','0.6');
INSERT INTO `wp_postmeta` VALUES (204,50,'_virtual','no');
INSERT INTO `wp_postmeta` VALUES (205,50,'_downloadable','no');
INSERT INTO `wp_postmeta` VALUES (206,50,'_product_image_gallery','31');
INSERT INTO `wp_postmeta` VALUES (207,50,'_download_limit','-1');
INSERT INTO `wp_postmeta` VALUES (208,50,'_download_expiry','-1');
INSERT INTO `wp_postmeta` VALUES (209,50,'_thumbnail_id','32');
INSERT INTO `wp_postmeta` VALUES (210,50,'_stock','49');
INSERT INTO `wp_postmeta` VALUES (211,50,'_stock_status','instock');
INSERT INTO `wp_postmeta` VALUES (212,50,'_wc_average_rating','0');
INSERT INTO `wp_postmeta` VALUES (213,50,'_wc_review_count','0');
INSERT INTO `wp_postmeta` VALUES (214,50,'_product_version','11.4.1');
INSERT INTO `wp_postmeta` VALUES (215,50,'_price','749');
INSERT INTO `wp_postmeta` VALUES (216,51,'_sku','SD-SHM');
INSERT INTO `wp_postmeta` VALUES (217,51,'total_sales','2');
INSERT INTO `wp_postmeta` VALUES (218,51,'_tax_status','taxable');
INSERT INTO `wp_postmeta` VALUES (219,51,'_tax_class','');
INSERT INTO `wp_postmeta` VALUES (220,51,'_manage_stock','no');
INSERT INTO `wp_postmeta` VALUES (221,51,'_backorders','no');
INSERT INTO `wp_postmeta` VALUES (222,51,'_sold_individually','no');
INSERT INTO `wp_postmeta` VALUES (223,51,'_default_attributes','a:1:{s:7:\"pa_size\";s:7:\"1-litre\";}');
INSERT INTO `wp_postmeta` VALUES (224,51,'_virtual','no');
INSERT INTO `wp_postmeta` VALUES (225,51,'_downloadable','no');
INSERT INTO `wp_postmeta` VALUES (226,51,'_product_image_gallery','21,20');
INSERT INTO `wp_postmeta` VALUES (227,51,'_download_limit','-1');
INSERT INTO `wp_postmeta` VALUES (228,51,'_download_expiry','-1');
INSERT INTO `wp_postmeta` VALUES (229,51,'_thumbnail_id','22');
INSERT INTO `wp_postmeta` VALUES (230,51,'_stock',NULL);
INSERT INTO `wp_postmeta` VALUES (231,51,'_stock_status','instock');
INSERT INTO `wp_postmeta` VALUES (232,51,'_wc_average_rating','0');
INSERT INTO `wp_postmeta` VALUES (233,51,'_wc_review_count','0');
INSERT INTO `wp_postmeta` VALUES (234,51,'_product_attributes','a:1:{s:7:\"pa_size\";a:6:{s:4:\"name\";s:7:\"pa_size\";s:5:\"value\";s:0:\"\";s:8:\"position\";i:0;s:10:\"is_visible\";i:1;s:12:\"is_variation\";i:1;s:11:\"is_taxonomy\";i:1;}}');
INSERT INTO `wp_postmeta` VALUES (235,51,'_product_version','11.4.1');
INSERT INTO `wp_postmeta` VALUES (236,52,'_variation_description','');
INSERT INTO `wp_postmeta` VALUES (237,52,'_sku','SD-SHM-500');
INSERT INTO `wp_postmeta` VALUES (238,52,'_regular_price','749');
INSERT INTO `wp_postmeta` VALUES (239,52,'total_sales','0');
INSERT INTO `wp_postmeta` VALUES (240,52,'_tax_status','taxable');
INSERT INTO `wp_postmeta` VALUES (241,52,'_tax_class','parent');
INSERT INTO `wp_postmeta` VALUES (242,52,'_manage_stock','yes');
INSERT INTO `wp_postmeta` VALUES (243,52,'_backorders','no');
INSERT INTO `wp_postmeta` VALUES (244,52,'_low_stock_amount','5');
INSERT INTO `wp_postmeta` VALUES (245,52,'_sold_individually','no');
INSERT INTO `wp_postmeta` VALUES (246,52,'_weight','0.6');
INSERT INTO `wp_postmeta` VALUES (247,52,'_virtual','no');
INSERT INTO `wp_postmeta` VALUES (248,52,'_downloadable','no');
INSERT INTO `wp_postmeta` VALUES (249,52,'_download_limit','-1');
INSERT INTO `wp_postmeta` VALUES (250,52,'_download_expiry','-1');
INSERT INTO `wp_postmeta` VALUES (251,52,'_thumbnail_id','20');
INSERT INTO `wp_postmeta` VALUES (252,52,'_stock','40');
INSERT INTO `wp_postmeta` VALUES (253,52,'_stock_status','instock');
INSERT INTO `wp_postmeta` VALUES (254,52,'_wc_average_rating','0');
INSERT INTO `wp_postmeta` VALUES (255,52,'_wc_review_count','0');
INSERT INTO `wp_postmeta` VALUES (256,52,'attribute_pa_size','500-ml');
INSERT INTO `wp_postmeta` VALUES (257,52,'_price','749');
INSERT INTO `wp_postmeta` VALUES (258,52,'_product_version','11.4.1');
INSERT INTO `wp_postmeta` VALUES (259,53,'_variation_description','');
INSERT INTO `wp_postmeta` VALUES (260,53,'_sku','SD-SHM-1000');
INSERT INTO `wp_postmeta` VALUES (261,53,'_regular_price','1199');
INSERT INTO `wp_postmeta` VALUES (262,53,'total_sales','0');
INSERT INTO `wp_postmeta` VALUES (263,53,'_tax_status','taxable');
INSERT INTO `wp_postmeta` VALUES (264,53,'_tax_class','parent');
INSERT INTO `wp_postmeta` VALUES (265,53,'_manage_stock','yes');
INSERT INTO `wp_postmeta` VALUES (266,53,'_backorders','no');
INSERT INTO `wp_postmeta` VALUES (267,53,'_low_stock_amount','5');
INSERT INTO `wp_postmeta` VALUES (268,53,'_sold_individually','no');
INSERT INTO `wp_postmeta` VALUES (269,53,'_weight','1.1');
INSERT INTO `wp_postmeta` VALUES (270,53,'_virtual','no');
INSERT INTO `wp_postmeta` VALUES (271,53,'_downloadable','no');
INSERT INTO `wp_postmeta` VALUES (272,53,'_download_limit','-1');
INSERT INTO `wp_postmeta` VALUES (273,53,'_download_expiry','-1');
INSERT INTO `wp_postmeta` VALUES (274,53,'_thumbnail_id','22');
INSERT INTO `wp_postmeta` VALUES (275,53,'_stock','38');
INSERT INTO `wp_postmeta` VALUES (276,53,'_stock_status','instock');
INSERT INTO `wp_postmeta` VALUES (277,53,'_wc_average_rating','0');
INSERT INTO `wp_postmeta` VALUES (278,53,'_wc_review_count','0');
INSERT INTO `wp_postmeta` VALUES (279,53,'attribute_pa_size','1-litre');
INSERT INTO `wp_postmeta` VALUES (280,53,'_price','1199');
INSERT INTO `wp_postmeta` VALUES (281,53,'_product_version','11.4.1');
INSERT INTO `wp_postmeta` VALUES (284,54,'_sku','SD-MFC');
INSERT INTO `wp_postmeta` VALUES (285,54,'total_sales','0');
INSERT INTO `wp_postmeta` VALUES (286,54,'_tax_status','taxable');
INSERT INTO `wp_postmeta` VALUES (287,54,'_tax_class','');
INSERT INTO `wp_postmeta` VALUES (288,54,'_manage_stock','no');
INSERT INTO `wp_postmeta` VALUES (289,54,'_backorders','no');
INSERT INTO `wp_postmeta` VALUES (290,54,'_sold_individually','no');
INSERT INTO `wp_postmeta` VALUES (291,54,'_default_attributes','a:1:{s:7:\"pa_pack\";s:6:\"3-pack\";}');
INSERT INTO `wp_postmeta` VALUES (292,54,'_virtual','no');
INSERT INTO `wp_postmeta` VALUES (293,54,'_downloadable','no');
INSERT INTO `wp_postmeta` VALUES (294,54,'_product_image_gallery','42,40,41');
INSERT INTO `wp_postmeta` VALUES (295,54,'_download_limit','-1');
INSERT INTO `wp_postmeta` VALUES (296,54,'_download_expiry','-1');
INSERT INTO `wp_postmeta` VALUES (297,54,'_thumbnail_id','43');
INSERT INTO `wp_postmeta` VALUES (298,54,'_stock',NULL);
INSERT INTO `wp_postmeta` VALUES (299,54,'_stock_status','instock');
INSERT INTO `wp_postmeta` VALUES (300,54,'_wc_average_rating','0');
INSERT INTO `wp_postmeta` VALUES (301,54,'_wc_review_count','0');
INSERT INTO `wp_postmeta` VALUES (302,54,'_product_attributes','a:1:{s:7:\"pa_pack\";a:6:{s:4:\"name\";s:7:\"pa_pack\";s:5:\"value\";s:0:\"\";s:8:\"position\";i:0;s:10:\"is_visible\";i:1;s:12:\"is_variation\";i:1;s:11:\"is_taxonomy\";i:1;}}');
INSERT INTO `wp_postmeta` VALUES (303,54,'_product_version','11.4.1');
INSERT INTO `wp_postmeta` VALUES (304,55,'_variation_description','');
INSERT INTO `wp_postmeta` VALUES (305,55,'_sku','SD-MFC-1');
INSERT INTO `wp_postmeta` VALUES (306,55,'_regular_price','349');
INSERT INTO `wp_postmeta` VALUES (307,55,'total_sales','0');
INSERT INTO `wp_postmeta` VALUES (308,55,'_tax_status','taxable');
INSERT INTO `wp_postmeta` VALUES (309,55,'_tax_class','parent');
INSERT INTO `wp_postmeta` VALUES (310,55,'_manage_stock','yes');
INSERT INTO `wp_postmeta` VALUES (311,55,'_backorders','no');
INSERT INTO `wp_postmeta` VALUES (312,55,'_low_stock_amount','5');
INSERT INTO `wp_postmeta` VALUES (313,55,'_sold_individually','no');
INSERT INTO `wp_postmeta` VALUES (314,55,'_weight','0.1');
INSERT INTO `wp_postmeta` VALUES (315,55,'_virtual','no');
INSERT INTO `wp_postmeta` VALUES (316,55,'_downloadable','no');
INSERT INTO `wp_postmeta` VALUES (317,55,'_download_limit','-1');
INSERT INTO `wp_postmeta` VALUES (318,55,'_download_expiry','-1');
INSERT INTO `wp_postmeta` VALUES (319,55,'_thumbnail_id','40');
INSERT INTO `wp_postmeta` VALUES (320,55,'_stock','100');
INSERT INTO `wp_postmeta` VALUES (321,55,'_stock_status','instock');
INSERT INTO `wp_postmeta` VALUES (322,55,'_wc_average_rating','0');
INSERT INTO `wp_postmeta` VALUES (323,55,'_wc_review_count','0');
INSERT INTO `wp_postmeta` VALUES (324,55,'attribute_pa_pack','1-pack');
INSERT INTO `wp_postmeta` VALUES (325,55,'_price','349');
INSERT INTO `wp_postmeta` VALUES (326,55,'_product_version','11.4.1');
INSERT INTO `wp_postmeta` VALUES (327,56,'_variation_description','');
INSERT INTO `wp_postmeta` VALUES (328,56,'_sku','SD-MFC-3');
INSERT INTO `wp_postmeta` VALUES (329,56,'_regular_price','899');
INSERT INTO `wp_postmeta` VALUES (330,56,'total_sales','0');
INSERT INTO `wp_postmeta` VALUES (331,56,'_tax_status','taxable');
INSERT INTO `wp_postmeta` VALUES (332,56,'_tax_class','parent');
INSERT INTO `wp_postmeta` VALUES (333,56,'_manage_stock','yes');
INSERT INTO `wp_postmeta` VALUES (334,56,'_backorders','no');
INSERT INTO `wp_postmeta` VALUES (335,56,'_low_stock_amount','5');
INSERT INTO `wp_postmeta` VALUES (336,56,'_sold_individually','no');
INSERT INTO `wp_postmeta` VALUES (337,56,'_weight','0.25');
INSERT INTO `wp_postmeta` VALUES (338,56,'_virtual','no');
INSERT INTO `wp_postmeta` VALUES (339,56,'_downloadable','no');
INSERT INTO `wp_postmeta` VALUES (340,56,'_download_limit','-1');
INSERT INTO `wp_postmeta` VALUES (341,56,'_download_expiry','-1');
INSERT INTO `wp_postmeta` VALUES (342,56,'_thumbnail_id','43');
INSERT INTO `wp_postmeta` VALUES (343,56,'_stock','60');
INSERT INTO `wp_postmeta` VALUES (344,56,'_stock_status','instock');
INSERT INTO `wp_postmeta` VALUES (345,56,'_wc_average_rating','0');
INSERT INTO `wp_postmeta` VALUES (346,56,'_wc_review_count','0');
INSERT INTO `wp_postmeta` VALUES (347,56,'attribute_pa_pack','3-pack');
INSERT INTO `wp_postmeta` VALUES (348,56,'_price','899');
INSERT INTO `wp_postmeta` VALUES (349,56,'_product_version','11.4.1');
INSERT INTO `wp_postmeta` VALUES (350,57,'_variation_description','');
INSERT INTO `wp_postmeta` VALUES (351,57,'_sku','SD-MFC-5');
INSERT INTO `wp_postmeta` VALUES (352,57,'_regular_price','1399');
INSERT INTO `wp_postmeta` VALUES (353,57,'total_sales','0');
INSERT INTO `wp_postmeta` VALUES (354,57,'_tax_status','taxable');
INSERT INTO `wp_postmeta` VALUES (355,57,'_tax_class','parent');
INSERT INTO `wp_postmeta` VALUES (356,57,'_manage_stock','yes');
INSERT INTO `wp_postmeta` VALUES (357,57,'_backorders','no');
INSERT INTO `wp_postmeta` VALUES (358,57,'_low_stock_amount','5');
INSERT INTO `wp_postmeta` VALUES (359,57,'_sold_individually','no');
INSERT INTO `wp_postmeta` VALUES (360,57,'_weight','0.4');
INSERT INTO `wp_postmeta` VALUES (361,57,'_virtual','no');
INSERT INTO `wp_postmeta` VALUES (362,57,'_downloadable','no');
INSERT INTO `wp_postmeta` VALUES (363,57,'_download_limit','-1');
INSERT INTO `wp_postmeta` VALUES (364,57,'_download_expiry','-1');
INSERT INTO `wp_postmeta` VALUES (365,57,'_thumbnail_id','41');
INSERT INTO `wp_postmeta` VALUES (366,57,'_stock','0');
INSERT INTO `wp_postmeta` VALUES (367,57,'_stock_status','outofstock');
INSERT INTO `wp_postmeta` VALUES (368,57,'_wc_average_rating','0');
INSERT INTO `wp_postmeta` VALUES (369,57,'_wc_review_count','0');
INSERT INTO `wp_postmeta` VALUES (370,57,'attribute_pa_pack','5-pack');
INSERT INTO `wp_postmeta` VALUES (371,57,'_price','1399');
INSERT INTO `wp_postmeta` VALUES (372,57,'_product_version','11.4.1');
INSERT INTO `wp_postmeta` VALUES (376,58,'_sku','SD-KIT-EXT');
INSERT INTO `wp_postmeta` VALUES (377,58,'_regular_price','1548');
INSERT INTO `wp_postmeta` VALUES (378,58,'_sale_price','1449');
INSERT INTO `wp_postmeta` VALUES (379,58,'total_sales','0');
INSERT INTO `wp_postmeta` VALUES (380,58,'_tax_status','taxable');
INSERT INTO `wp_postmeta` VALUES (381,58,'_tax_class','');
INSERT INTO `wp_postmeta` VALUES (382,58,'_manage_stock','yes');
INSERT INTO `wp_postmeta` VALUES (383,58,'_backorders','no');
INSERT INTO `wp_postmeta` VALUES (384,58,'_low_stock_amount','5');
INSERT INTO `wp_postmeta` VALUES (385,58,'_sold_individually','no');
INSERT INTO `wp_postmeta` VALUES (386,58,'_weight','1.2');
INSERT INTO `wp_postmeta` VALUES (387,58,'_virtual','no');
INSERT INTO `wp_postmeta` VALUES (388,58,'_downloadable','no');
INSERT INTO `wp_postmeta` VALUES (389,58,'_product_image_gallery','22,40');
INSERT INTO `wp_postmeta` VALUES (390,58,'_download_limit','-1');
INSERT INTO `wp_postmeta` VALUES (391,58,'_download_expiry','-1');
INSERT INTO `wp_postmeta` VALUES (392,58,'_thumbnail_id','30');
INSERT INTO `wp_postmeta` VALUES (393,58,'_stock','25');
INSERT INTO `wp_postmeta` VALUES (394,58,'_stock_status','instock');
INSERT INTO `wp_postmeta` VALUES (395,58,'_wc_average_rating','0');
INSERT INTO `wp_postmeta` VALUES (396,58,'_wc_review_count','0');
INSERT INTO `wp_postmeta` VALUES (397,58,'_product_version','11.4.1');
INSERT INTO `wp_postmeta` VALUES (398,58,'_price','1449');
INSERT INTO `wp_postmeta` VALUES (399,59,'_sku','SD-KIT-INT');
INSERT INTO `wp_postmeta` VALUES (400,59,'_regular_price','1298');
INSERT INTO `wp_postmeta` VALUES (401,59,'_sale_price','1199');
INSERT INTO `wp_postmeta` VALUES (402,59,'total_sales','0');
INSERT INTO `wp_postmeta` VALUES (403,59,'_tax_status','taxable');
INSERT INTO `wp_postmeta` VALUES (404,59,'_tax_class','');
INSERT INTO `wp_postmeta` VALUES (405,59,'_manage_stock','yes');
INSERT INTO `wp_postmeta` VALUES (406,59,'_backorders','no');
INSERT INTO `wp_postmeta` VALUES (407,59,'_low_stock_amount','5');
INSERT INTO `wp_postmeta` VALUES (408,59,'_sold_individually','no');
INSERT INTO `wp_postmeta` VALUES (409,59,'_weight','0.7');
INSERT INTO `wp_postmeta` VALUES (410,59,'_virtual','no');
INSERT INTO `wp_postmeta` VALUES (411,59,'_downloadable','no');
INSERT INTO `wp_postmeta` VALUES (412,59,'_product_image_gallery','36,40');
INSERT INTO `wp_postmeta` VALUES (413,59,'_download_limit','-1');
INSERT INTO `wp_postmeta` VALUES (414,59,'_download_expiry','-1');
INSERT INTO `wp_postmeta` VALUES (415,59,'_thumbnail_id','34');
INSERT INTO `wp_postmeta` VALUES (416,59,'_stock','25');
INSERT INTO `wp_postmeta` VALUES (417,59,'_stock_status','instock');
INSERT INTO `wp_postmeta` VALUES (418,59,'_wc_average_rating','0');
INSERT INTO `wp_postmeta` VALUES (419,59,'_wc_review_count','0');
INSERT INTO `wp_postmeta` VALUES (420,59,'_product_version','11.4.1');
INSERT INTO `wp_postmeta` VALUES (421,59,'_price','1199');
INSERT INTO `wp_postmeta` VALUES (422,60,'_sku','SD-KIT-ALL');
INSERT INTO `wp_postmeta` VALUES (423,60,'_regular_price','4894');
INSERT INTO `wp_postmeta` VALUES (424,60,'_sale_price','4299');
INSERT INTO `wp_postmeta` VALUES (425,60,'total_sales','0');
INSERT INTO `wp_postmeta` VALUES (426,60,'_tax_status','taxable');
INSERT INTO `wp_postmeta` VALUES (427,60,'_tax_class','');
INSERT INTO `wp_postmeta` VALUES (428,60,'_manage_stock','yes');
INSERT INTO `wp_postmeta` VALUES (429,60,'_backorders','no');
INSERT INTO `wp_postmeta` VALUES (430,60,'_low_stock_amount','5');
INSERT INTO `wp_postmeta` VALUES (431,60,'_sold_individually','no');
INSERT INTO `wp_postmeta` VALUES (432,60,'_weight','3.5');
INSERT INTO `wp_postmeta` VALUES (433,60,'_virtual','no');
INSERT INTO `wp_postmeta` VALUES (434,60,'_downloadable','no');
INSERT INTO `wp_postmeta` VALUES (435,60,'_product_image_gallery','15,43');
INSERT INTO `wp_postmeta` VALUES (436,60,'_download_limit','-1');
INSERT INTO `wp_postmeta` VALUES (437,60,'_download_expiry','-1');
INSERT INTO `wp_postmeta` VALUES (438,60,'_thumbnail_id','29');
INSERT INTO `wp_postmeta` VALUES (439,60,'_stock','14');
INSERT INTO `wp_postmeta` VALUES (440,60,'_stock_status','instock');
INSERT INTO `wp_postmeta` VALUES (441,60,'_wc_average_rating','0');
INSERT INTO `wp_postmeta` VALUES (442,60,'_wc_review_count','0');
INSERT INTO `wp_postmeta` VALUES (443,60,'_product_version','11.4.1');
INSERT INTO `wp_postmeta` VALUES (444,60,'_price','4299');
INSERT INTO `wp_postmeta` VALUES (445,47,'_upsell_ids','a:1:{i:0;i:60;}');
INSERT INTO `wp_postmeta` VALUES (446,47,'_crosssell_ids','a:1:{i:0;i:54;}');
INSERT INTO `wp_postmeta` VALUES (447,48,'_upsell_ids','a:1:{i:0;i:60;}');
INSERT INTO `wp_postmeta` VALUES (448,48,'_crosssell_ids','a:1:{i:0;i:54;}');
INSERT INTO `wp_postmeta` VALUES (449,49,'_upsell_ids','a:2:{i:0;i:60;i:1;i:59;}');
INSERT INTO `wp_postmeta` VALUES (450,49,'_crosssell_ids','a:1:{i:0;i:54;}');
INSERT INTO `wp_postmeta` VALUES (451,50,'_upsell_ids','a:1:{i:0;i:60;}');
INSERT INTO `wp_postmeta` VALUES (452,50,'_crosssell_ids','a:1:{i:0;i:54;}');
INSERT INTO `wp_postmeta` VALUES (453,51,'_upsell_ids','a:2:{i:0;i:60;i:1;i:58;}');
INSERT INTO `wp_postmeta` VALUES (454,51,'_crosssell_ids','a:1:{i:0;i:54;}');
INSERT INTO `wp_postmeta` VALUES (455,54,'_crosssell_ids','a:2:{i:0;i:50;i:1;i:51;}');
INSERT INTO `wp_postmeta` VALUES (456,47,'rank_math_title','All Purpose Car Cleaner 500ml – Buy Online in Lahore | ShineDrive');
INSERT INTO `wp_postmeta` VALUES (457,47,'rank_math_description','All purpose car cleaner for plastic trim, door jambs and mats. Order online with Cash on Delivery in Lahore and across Pakistan.');
INSERT INTO `wp_postmeta` VALUES (458,47,'rank_math_focus_keyword','all purpose car cleaner');
INSERT INTO `wp_postmeta` VALUES (459,48,'rank_math_title','Tyre Polish for Cars – Order Online in Lahore | ShineDrive');
INSERT INTO `wp_postmeta` VALUES (460,48,'rank_math_description','Tyre polisher for a neat, finished sidewall look. Cash on Delivery available in Lahore.');
INSERT INTO `wp_postmeta` VALUES (461,48,'rank_math_focus_keyword','tyre polish Pakistan');
INSERT INTO `wp_postmeta` VALUES (462,49,'rank_math_title','Car Interior Cleaner for Dashboard & Trim | ShineDrive');
INSERT INTO `wp_postmeta` VALUES (463,49,'rank_math_description','Interior cleanser for dashboards, door panels and trim. Buy online in Lahore with Cash on Delivery.');
INSERT INTO `wp_postmeta` VALUES (464,49,'rank_math_focus_keyword','car interior cleaner');
INSERT INTO `wp_postmeta` VALUES (465,50,'rank_math_title','Car Glass Cleaner for Windows & Mirrors | ShineDrive');
INSERT INTO `wp_postmeta` VALUES (466,50,'rank_math_description','Car glass cleaner for windows, mirrors and windscreens. Order online with Cash on Delivery in Lahore.');
INSERT INTO `wp_postmeta` VALUES (467,50,'rank_math_focus_keyword','car glass cleaner');
INSERT INTO `wp_postmeta` VALUES (468,51,'rank_math_title','Car Shampoo Price in Pakistan – 500ml & 1L | ShineDrive');
INSERT INTO `wp_postmeta` VALUES (469,51,'rank_math_description','Car wash shampoo for routine exterior washing at home. 500 ml and 1 Litre sizes. Cash on Delivery in Lahore.');
INSERT INTO `wp_postmeta` VALUES (470,51,'rank_math_focus_keyword','car shampoo price in Pakistan');
INSERT INTO `wp_postmeta` VALUES (471,54,'rank_math_title','Microfiber Cloth for Car – 1, 3 & 5 Pack | ShineDrive');
INSERT INTO `wp_postmeta` VALUES (472,54,'rank_math_description','Reusable microfiber cloths for car washing, drying and interior cleaning. Buy single or multipacks online.');
INSERT INTO `wp_postmeta` VALUES (473,54,'rank_math_focus_keyword','microfiber cloth for car');
INSERT INTO `wp_postmeta` VALUES (474,58,'rank_math_title','Car Wash Kit – Shampoo + Microfiber Cloth | ShineDrive');
INSERT INTO `wp_postmeta` VALUES (475,58,'rank_math_description','Exterior wash kit with car shampoo and microfiber cloth at a bundle price. Order online in Lahore.');
INSERT INTO `wp_postmeta` VALUES (476,58,'rank_math_focus_keyword','car wash kit');
INSERT INTO `wp_postmeta` VALUES (477,59,'rank_math_title','Car Interior Cleaning Kit | ShineDrive');
INSERT INTO `wp_postmeta` VALUES (478,59,'rank_math_description','Interior care kit with interior cleanser and microfiber cloth. Cash on Delivery in Lahore.');
INSERT INTO `wp_postmeta` VALUES (479,59,'rank_math_focus_keyword','car interior cleaning kit');
INSERT INTO `wp_postmeta` VALUES (480,60,'rank_math_title','Complete Car Care Kit – Car Cleaning Kit Pakistan | ShineDrive');
INSERT INTO `wp_postmeta` VALUES (481,60,'rank_math_description','Complete car cleaning kit for exterior, interior, glass and tyres with microfiber cloths. Order online in Lahore.');
INSERT INTO `wp_postmeta` VALUES (482,60,'rank_math_focus_keyword','car cleaning kit Pakistan');
INSERT INTO `wp_postmeta` VALUES (485,54,'_price','349');
INSERT INTO `wp_postmeta` VALUES (486,54,'_price','899');
INSERT INTO `wp_postmeta` VALUES (487,54,'_price','1399');
INSERT INTO `wp_postmeta` VALUES (488,61,'_form','<div class=\"sd-form\">\n<label> Your name *\n    [text* your-name autocomplete:name placeholder \"e.g. Ali Khan\"] </label>\n\n<label> Phone / WhatsApp *\n    [tel* your-phone placeholder \"03XX XXXXXXX\"] </label>\n\n<label> Email (optional)\n    [email your-email autocomplete:email] </label>\n\n<label> Subject\n    [select your-subject \"Product question\" \"Order status\" \"Bulk / wholesale enquiry\" \"Other\"] </label>\n\n<label> Your message *\n    [textarea* your-message placeholder \"How can we help?\"] </label>\n\n[submit \"Send Message\"]\n</div>');
INSERT INTO `wp_postmeta` VALUES (489,61,'_mail','a:9:{s:6:\"active\";b:1;s:7:\"subject\";s:44:\"[ShineDrive] [your-subject] from [your-name]\";s:6:\"sender\";s:44:\"ShineDrive Website <wordpress@shinedrive.pk>\";s:9:\"recipient\";s:19:\"[_site_admin_email]\";s:4:\"body\";s:149:\"Name: [your-name]\nPhone: [your-phone]\nEmail: [your-email]\nSubject: [your-subject]\n\nMessage:\n[your-message]\n\n-- \nSent from the ShineDrive contact form\";s:18:\"additional_headers\";s:22:\"Reply-To: [your-email]\";s:11:\"attachments\";s:0:\"\";s:8:\"use_html\";b:0;s:13:\"exclude_blank\";b:0;}');
INSERT INTO `wp_postmeta` VALUES (490,61,'_mail_2','a:9:{s:6:\"active\";b:0;s:7:\"subject\";s:30:\"[_site_title] \"[your-subject]\"\";s:6:\"sender\";s:38:\"[_site_title] <admin@shinedrive.local>\";s:4:\"body\";s:220:\"Message Body:\n[your-message]\n\n-- \nThis email is a receipt for your contact form submission on our website ([_site_title] [_site_url]) in which your email address was used. If that was not you, please ignore this message.\";s:9:\"recipient\";s:12:\"[your-email]\";s:18:\"additional_headers\";s:29:\"Reply-To: [_site_admin_email]\";s:11:\"attachments\";s:0:\"\";s:8:\"use_html\";i:0;s:13:\"exclude_blank\";i:0;}');
INSERT INTO `wp_postmeta` VALUES (491,61,'_messages','a:23:{s:12:\"mail_sent_ok\";s:79:\"Thank you! Your message has been sent. We will reply on WhatsApp or phone soon.\";s:12:\"mail_sent_ng\";s:71:\"There was an error trying to send your message. Please try again later.\";s:16:\"validation_error\";s:61:\"One or more fields have an error. Please check and try again.\";s:4:\"spam\";s:71:\"There was an error trying to send your message. Please try again later.\";s:12:\"accept_terms\";s:69:\"You must accept the terms and conditions before sending your message.\";s:16:\"invalid_required\";s:27:\"Please fill out this field.\";s:16:\"invalid_too_long\";s:32:\"This field has a too long input.\";s:17:\"invalid_too_short\";s:33:\"This field has a too short input.\";s:13:\"upload_failed\";s:46:\"There was an unknown error uploading the file.\";s:24:\"upload_file_type_invalid\";s:49:\"You are not allowed to upload files of this type.\";s:21:\"upload_file_too_large\";s:31:\"The uploaded file is too large.\";s:23:\"upload_failed_php_error\";s:38:\"There was an error uploading the file.\";s:12:\"invalid_date\";s:41:\"Please enter a date in YYYY-MM-DD format.\";s:14:\"date_too_early\";s:32:\"This field has a too early date.\";s:13:\"date_too_late\";s:31:\"This field has a too late date.\";s:14:\"invalid_number\";s:22:\"Please enter a number.\";s:16:\"number_too_small\";s:34:\"This field has a too small number.\";s:16:\"number_too_large\";s:34:\"This field has a too large number.\";s:23:\"quiz_answer_not_correct\";s:36:\"The answer to the quiz is incorrect.\";s:17:\"captcha_not_match\";s:31:\"Your entered code is incorrect.\";s:13:\"invalid_email\";s:30:\"Please enter an email address.\";s:11:\"invalid_url\";s:19:\"Please enter a URL.\";s:11:\"invalid_tel\";s:32:\"Please enter a telephone number.\";}');
INSERT INTO `wp_postmeta` VALUES (492,61,'_additional_settings','');
INSERT INTO `wp_postmeta` VALUES (493,61,'_locale','en_US');
INSERT INTO `wp_postmeta` VALUES (494,61,'_hash','42046ee6d4ecd03278aa0d191f8f452bcdd8e4aca030fefda6d5737c350d3ab2');
INSERT INTO `wp_postmeta` VALUES (495,62,'_kad_post_title','hide');
INSERT INTO `wp_postmeta` VALUES (496,62,'_kad_post_layout','fullwidth');
INSERT INTO `wp_postmeta` VALUES (497,62,'_kad_post_content_style','unboxed');
INSERT INTO `wp_postmeta` VALUES (498,62,'_kad_post_vertical_padding','hide');
INSERT INTO `wp_postmeta` VALUES (499,62,'_kad_post_feature','hide');
INSERT INTO `wp_postmeta` VALUES (500,62,'rank_math_title','ShineDrive – Car Care Products Online in Lahore | Cash on Delivery');
INSERT INTO `wp_postmeta` VALUES (501,62,'rank_math_description','Buy car shampoo, interior cleaner, glass cleaner, tyre polish and microfiber cloths online in Lahore. Car care kits, Cash on Delivery and WhatsApp support.');
INSERT INTO `wp_postmeta` VALUES (502,62,'rank_math_focus_keyword','car care products Lahore');
INSERT INTO `wp_postmeta` VALUES (503,63,'_kad_post_title','normal');
INSERT INTO `wp_postmeta` VALUES (504,63,'_kad_post_layout','narrow');
INSERT INTO `wp_postmeta` VALUES (505,63,'_kad_post_content_style','unboxed');
INSERT INTO `wp_postmeta` VALUES (506,63,'_kad_post_vertical_padding','show');
INSERT INTO `wp_postmeta` VALUES (507,63,'_kad_post_feature','hide');
INSERT INTO `wp_postmeta` VALUES (508,63,'rank_math_title','About ShineDrive – Online Car Care Store in Lahore');
INSERT INTO `wp_postmeta` VALUES (509,63,'rank_math_description','ShineDrive is a Lahore-based online store for practical car cleaning products: shampoo, interior and glass cleaners, tyre polish and microfiber cloths.');
INSERT INTO `wp_postmeta` VALUES (510,63,'rank_math_focus_keyword','car care store Lahore');
INSERT INTO `wp_postmeta` VALUES (511,64,'_kad_post_title','normal');
INSERT INTO `wp_postmeta` VALUES (512,64,'_kad_post_layout','normal');
INSERT INTO `wp_postmeta` VALUES (513,64,'_kad_post_content_style','unboxed');
INSERT INTO `wp_postmeta` VALUES (514,64,'_kad_post_vertical_padding','show');
INSERT INTO `wp_postmeta` VALUES (515,64,'_kad_post_feature','hide');
INSERT INTO `wp_postmeta` VALUES (516,64,'rank_math_title','Contact ShineDrive – WhatsApp, Phone & Email');
INSERT INTO `wp_postmeta` VALUES (517,64,'rank_math_description','Contact ShineDrive for car care product questions and orders in Lahore. WhatsApp, phone, email and contact form.');
INSERT INTO `wp_postmeta` VALUES (518,64,'rank_math_focus_keyword','contact ShineDrive');
INSERT INTO `wp_postmeta` VALUES (519,65,'_kad_post_title','normal');
INSERT INTO `wp_postmeta` VALUES (520,65,'_kad_post_layout','narrow');
INSERT INTO `wp_postmeta` VALUES (521,65,'_kad_post_content_style','unboxed');
INSERT INTO `wp_postmeta` VALUES (522,65,'_kad_post_vertical_padding','show');
INSERT INTO `wp_postmeta` VALUES (523,65,'_kad_post_feature','hide');
INSERT INTO `wp_postmeta` VALUES (524,65,'rank_math_title','FAQs – Ordering, Delivery & Car Care Tips | ShineDrive');
INSERT INTO `wp_postmeta` VALUES (525,65,'rank_math_description','Answers about ordering, Cash on Delivery, delivery in Lahore, returns and how to use our car care products.');
INSERT INTO `wp_postmeta` VALUES (526,65,'rank_math_focus_keyword','car care FAQ');
INSERT INTO `wp_postmeta` VALUES (527,66,'_kad_post_title','normal');
INSERT INTO `wp_postmeta` VALUES (528,66,'_kad_post_layout','narrow');
INSERT INTO `wp_postmeta` VALUES (529,66,'_kad_post_content_style','unboxed');
INSERT INTO `wp_postmeta` VALUES (530,66,'_kad_post_vertical_padding','show');
INSERT INTO `wp_postmeta` VALUES (531,66,'_kad_post_feature','hide');
INSERT INTO `wp_postmeta` VALUES (532,10,'_kad_post_title','normal');
INSERT INTO `wp_postmeta` VALUES (533,10,'_kad_post_layout','narrow');
INSERT INTO `wp_postmeta` VALUES (534,10,'_kad_post_content_style','unboxed');
INSERT INTO `wp_postmeta` VALUES (535,10,'_kad_post_vertical_padding','show');
INSERT INTO `wp_postmeta` VALUES (536,10,'_kad_post_feature','hide');
INSERT INTO `wp_postmeta` VALUES (537,68,'_kad_post_title','normal');
INSERT INTO `wp_postmeta` VALUES (538,68,'_kad_post_layout','narrow');
INSERT INTO `wp_postmeta` VALUES (539,68,'_kad_post_content_style','unboxed');
INSERT INTO `wp_postmeta` VALUES (540,68,'_kad_post_vertical_padding','show');
INSERT INTO `wp_postmeta` VALUES (541,68,'_kad_post_feature','hide');
INSERT INTO `wp_postmeta` VALUES (542,69,'_kad_post_title','normal');
INSERT INTO `wp_postmeta` VALUES (543,69,'_kad_post_layout','narrow');
INSERT INTO `wp_postmeta` VALUES (544,69,'_kad_post_content_style','unboxed');
INSERT INTO `wp_postmeta` VALUES (545,69,'_kad_post_vertical_padding','show');
INSERT INTO `wp_postmeta` VALUES (546,69,'_kad_post_feature','hide');
INSERT INTO `wp_postmeta` VALUES (547,70,'_kad_post_title','normal');
INSERT INTO `wp_postmeta` VALUES (548,70,'_kad_post_layout','narrow');
INSERT INTO `wp_postmeta` VALUES (549,70,'_kad_post_content_style','unboxed');
INSERT INTO `wp_postmeta` VALUES (550,70,'_kad_post_vertical_padding','show');
INSERT INTO `wp_postmeta` VALUES (551,70,'_kad_post_feature','hide');
INSERT INTO `wp_postmeta` VALUES (552,71,'_kad_post_title','normal');
INSERT INTO `wp_postmeta` VALUES (553,71,'_kad_post_layout','narrow');
INSERT INTO `wp_postmeta` VALUES (554,71,'_kad_post_content_style','unboxed');
INSERT INTO `wp_postmeta` VALUES (555,71,'_kad_post_vertical_padding','show');
INSERT INTO `wp_postmeta` VALUES (556,71,'_kad_post_feature','hide');
INSERT INTO `wp_postmeta` VALUES (557,71,'rank_math_robots','a:1:{i:0;s:7:\"noindex\";}');
INSERT INTO `wp_postmeta` VALUES (558,72,'_kad_post_title','normal');
INSERT INTO `wp_postmeta` VALUES (559,72,'_kad_post_layout','normal');
INSERT INTO `wp_postmeta` VALUES (560,72,'_kad_post_content_style','unboxed');
INSERT INTO `wp_postmeta` VALUES (561,72,'_kad_post_vertical_padding','show');
INSERT INTO `wp_postmeta` VALUES (562,72,'_kad_post_feature','hide');
INSERT INTO `wp_postmeta` VALUES (565,73,'_thumbnail_id','19');
INSERT INTO `wp_postmeta` VALUES (566,73,'rank_math_title','How to Wash Your Car at Home in Lahore – Step-by-Step Guide');
INSERT INTO `wp_postmeta` VALUES (567,73,'rank_math_description','A simple step-by-step guide to washing your car at home in Lahore\'s dust: what you need, the right order and common mistakes.');
INSERT INTO `wp_postmeta` VALUES (568,73,'rank_math_focus_keyword','how to wash car at home');
INSERT INTO `wp_postmeta` VALUES (571,74,'_thumbnail_id','18');
INSERT INTO `wp_postmeta` VALUES (572,74,'rank_math_title','Microfiber vs Cotton Cloth for Car Cleaning | ShineDrive');
INSERT INTO `wp_postmeta` VALUES (573,74,'rank_math_description','Why microfiber cloths are better than cotton for washing, drying and cleaning your car — and how to care for them.');
INSERT INTO `wp_postmeta` VALUES (574,74,'rank_math_focus_keyword','microfiber cloth for car');
INSERT INTO `wp_postmeta` VALUES (575,75,'_menu_item_type','post_type');
INSERT INTO `wp_postmeta` VALUES (576,75,'_menu_item_menu_item_parent','0');
INSERT INTO `wp_postmeta` VALUES (577,75,'_menu_item_object_id','62');
INSERT INTO `wp_postmeta` VALUES (578,75,'_menu_item_object','page');
INSERT INTO `wp_postmeta` VALUES (579,75,'_menu_item_target','');
INSERT INTO `wp_postmeta` VALUES (580,75,'_menu_item_classes','a:1:{i:0;s:0:\"\";}');
INSERT INTO `wp_postmeta` VALUES (581,75,'_menu_item_xfn','');
INSERT INTO `wp_postmeta` VALUES (582,75,'_menu_item_url','');
INSERT INTO `wp_postmeta` VALUES (583,76,'_menu_item_type','post_type');
INSERT INTO `wp_postmeta` VALUES (584,76,'_menu_item_menu_item_parent','0');
INSERT INTO `wp_postmeta` VALUES (585,76,'_menu_item_object_id','6');
INSERT INTO `wp_postmeta` VALUES (586,76,'_menu_item_object','page');
INSERT INTO `wp_postmeta` VALUES (587,76,'_menu_item_target','');
INSERT INTO `wp_postmeta` VALUES (588,76,'_menu_item_classes','a:1:{i:0;s:0:\"\";}');
INSERT INTO `wp_postmeta` VALUES (589,76,'_menu_item_xfn','');
INSERT INTO `wp_postmeta` VALUES (590,76,'_menu_item_url','');
INSERT INTO `wp_postmeta` VALUES (591,77,'_menu_item_type','taxonomy');
INSERT INTO `wp_postmeta` VALUES (592,77,'_menu_item_menu_item_parent','76');
INSERT INTO `wp_postmeta` VALUES (593,77,'_menu_item_object_id','16');
INSERT INTO `wp_postmeta` VALUES (594,77,'_menu_item_object','product_cat');
INSERT INTO `wp_postmeta` VALUES (595,77,'_menu_item_target','');
INSERT INTO `wp_postmeta` VALUES (596,77,'_menu_item_classes','a:1:{i:0;s:0:\"\";}');
INSERT INTO `wp_postmeta` VALUES (597,77,'_menu_item_xfn','');
INSERT INTO `wp_postmeta` VALUES (598,77,'_menu_item_url','');
INSERT INTO `wp_postmeta` VALUES (599,78,'_menu_item_type','taxonomy');
INSERT INTO `wp_postmeta` VALUES (600,78,'_menu_item_menu_item_parent','76');
INSERT INTO `wp_postmeta` VALUES (601,78,'_menu_item_object_id','17');
INSERT INTO `wp_postmeta` VALUES (602,78,'_menu_item_object','product_cat');
INSERT INTO `wp_postmeta` VALUES (603,78,'_menu_item_target','');
INSERT INTO `wp_postmeta` VALUES (604,78,'_menu_item_classes','a:1:{i:0;s:0:\"\";}');
INSERT INTO `wp_postmeta` VALUES (605,78,'_menu_item_xfn','');
INSERT INTO `wp_postmeta` VALUES (606,78,'_menu_item_url','');
INSERT INTO `wp_postmeta` VALUES (607,79,'_menu_item_type','taxonomy');
INSERT INTO `wp_postmeta` VALUES (608,79,'_menu_item_menu_item_parent','76');
INSERT INTO `wp_postmeta` VALUES (609,79,'_menu_item_object_id','18');
INSERT INTO `wp_postmeta` VALUES (610,79,'_menu_item_object','product_cat');
INSERT INTO `wp_postmeta` VALUES (611,79,'_menu_item_target','');
INSERT INTO `wp_postmeta` VALUES (612,79,'_menu_item_classes','a:1:{i:0;s:0:\"\";}');
INSERT INTO `wp_postmeta` VALUES (613,79,'_menu_item_xfn','');
INSERT INTO `wp_postmeta` VALUES (614,79,'_menu_item_url','');
INSERT INTO `wp_postmeta` VALUES (615,80,'_menu_item_type','taxonomy');
INSERT INTO `wp_postmeta` VALUES (616,80,'_menu_item_menu_item_parent','76');
INSERT INTO `wp_postmeta` VALUES (617,80,'_menu_item_object_id','19');
INSERT INTO `wp_postmeta` VALUES (618,80,'_menu_item_object','product_cat');
INSERT INTO `wp_postmeta` VALUES (619,80,'_menu_item_target','');
INSERT INTO `wp_postmeta` VALUES (620,80,'_menu_item_classes','a:1:{i:0;s:0:\"\";}');
INSERT INTO `wp_postmeta` VALUES (621,80,'_menu_item_xfn','');
INSERT INTO `wp_postmeta` VALUES (622,80,'_menu_item_url','');
INSERT INTO `wp_postmeta` VALUES (623,81,'_menu_item_type','taxonomy');
INSERT INTO `wp_postmeta` VALUES (624,81,'_menu_item_menu_item_parent','76');
INSERT INTO `wp_postmeta` VALUES (625,81,'_menu_item_object_id','20');
INSERT INTO `wp_postmeta` VALUES (626,81,'_menu_item_object','product_cat');
INSERT INTO `wp_postmeta` VALUES (627,81,'_menu_item_target','');
INSERT INTO `wp_postmeta` VALUES (628,81,'_menu_item_classes','a:1:{i:0;s:0:\"\";}');
INSERT INTO `wp_postmeta` VALUES (629,81,'_menu_item_xfn','');
INSERT INTO `wp_postmeta` VALUES (630,81,'_menu_item_url','');
INSERT INTO `wp_postmeta` VALUES (631,82,'_menu_item_type','taxonomy');
INSERT INTO `wp_postmeta` VALUES (632,82,'_menu_item_menu_item_parent','76');
INSERT INTO `wp_postmeta` VALUES (633,82,'_menu_item_object_id','21');
INSERT INTO `wp_postmeta` VALUES (634,82,'_menu_item_object','product_cat');
INSERT INTO `wp_postmeta` VALUES (635,82,'_menu_item_target','');
INSERT INTO `wp_postmeta` VALUES (636,82,'_menu_item_classes','a:1:{i:0;s:0:\"\";}');
INSERT INTO `wp_postmeta` VALUES (637,82,'_menu_item_xfn','');
INSERT INTO `wp_postmeta` VALUES (638,82,'_menu_item_url','');
INSERT INTO `wp_postmeta` VALUES (639,83,'_menu_item_type','taxonomy');
INSERT INTO `wp_postmeta` VALUES (640,83,'_menu_item_menu_item_parent','0');
INSERT INTO `wp_postmeta` VALUES (641,83,'_menu_item_object_id','21');
INSERT INTO `wp_postmeta` VALUES (642,83,'_menu_item_object','product_cat');
INSERT INTO `wp_postmeta` VALUES (643,83,'_menu_item_target','');
INSERT INTO `wp_postmeta` VALUES (644,83,'_menu_item_classes','a:1:{i:0;s:0:\"\";}');
INSERT INTO `wp_postmeta` VALUES (645,83,'_menu_item_xfn','');
INSERT INTO `wp_postmeta` VALUES (646,83,'_menu_item_url','');
INSERT INTO `wp_postmeta` VALUES (647,84,'_menu_item_type','post_type');
INSERT INTO `wp_postmeta` VALUES (648,84,'_menu_item_menu_item_parent','0');
INSERT INTO `wp_postmeta` VALUES (649,84,'_menu_item_object_id','72');
INSERT INTO `wp_postmeta` VALUES (650,84,'_menu_item_object','page');
INSERT INTO `wp_postmeta` VALUES (651,84,'_menu_item_target','');
INSERT INTO `wp_postmeta` VALUES (652,84,'_menu_item_classes','a:1:{i:0;s:0:\"\";}');
INSERT INTO `wp_postmeta` VALUES (653,84,'_menu_item_xfn','');
INSERT INTO `wp_postmeta` VALUES (654,84,'_menu_item_url','');
INSERT INTO `wp_postmeta` VALUES (655,85,'_menu_item_type','post_type');
INSERT INTO `wp_postmeta` VALUES (656,85,'_menu_item_menu_item_parent','0');
INSERT INTO `wp_postmeta` VALUES (657,85,'_menu_item_object_id','63');
INSERT INTO `wp_postmeta` VALUES (658,85,'_menu_item_object','page');
INSERT INTO `wp_postmeta` VALUES (659,85,'_menu_item_target','');
INSERT INTO `wp_postmeta` VALUES (660,85,'_menu_item_classes','a:1:{i:0;s:0:\"\";}');
INSERT INTO `wp_postmeta` VALUES (661,85,'_menu_item_xfn','');
INSERT INTO `wp_postmeta` VALUES (662,85,'_menu_item_url','');
INSERT INTO `wp_postmeta` VALUES (663,86,'_menu_item_type','post_type');
INSERT INTO `wp_postmeta` VALUES (664,86,'_menu_item_menu_item_parent','0');
INSERT INTO `wp_postmeta` VALUES (665,86,'_menu_item_object_id','64');
INSERT INTO `wp_postmeta` VALUES (666,86,'_menu_item_object','page');
INSERT INTO `wp_postmeta` VALUES (667,86,'_menu_item_target','');
INSERT INTO `wp_postmeta` VALUES (668,86,'_menu_item_classes','a:1:{i:0;s:0:\"\";}');
INSERT INTO `wp_postmeta` VALUES (669,86,'_menu_item_xfn','');
INSERT INTO `wp_postmeta` VALUES (670,86,'_menu_item_url','');
INSERT INTO `wp_postmeta` VALUES (671,87,'_menu_item_type','taxonomy');
INSERT INTO `wp_postmeta` VALUES (672,87,'_menu_item_menu_item_parent','0');
INSERT INTO `wp_postmeta` VALUES (673,87,'_menu_item_object_id','16');
INSERT INTO `wp_postmeta` VALUES (674,87,'_menu_item_object','product_cat');
INSERT INTO `wp_postmeta` VALUES (675,87,'_menu_item_target','');
INSERT INTO `wp_postmeta` VALUES (676,87,'_menu_item_classes','a:1:{i:0;s:0:\"\";}');
INSERT INTO `wp_postmeta` VALUES (677,87,'_menu_item_xfn','');
INSERT INTO `wp_postmeta` VALUES (678,87,'_menu_item_url','');
INSERT INTO `wp_postmeta` VALUES (679,88,'_menu_item_type','taxonomy');
INSERT INTO `wp_postmeta` VALUES (680,88,'_menu_item_menu_item_parent','0');
INSERT INTO `wp_postmeta` VALUES (681,88,'_menu_item_object_id','17');
INSERT INTO `wp_postmeta` VALUES (682,88,'_menu_item_object','product_cat');
INSERT INTO `wp_postmeta` VALUES (683,88,'_menu_item_target','');
INSERT INTO `wp_postmeta` VALUES (684,88,'_menu_item_classes','a:1:{i:0;s:0:\"\";}');
INSERT INTO `wp_postmeta` VALUES (685,88,'_menu_item_xfn','');
INSERT INTO `wp_postmeta` VALUES (686,88,'_menu_item_url','');
INSERT INTO `wp_postmeta` VALUES (687,89,'_menu_item_type','taxonomy');
INSERT INTO `wp_postmeta` VALUES (688,89,'_menu_item_menu_item_parent','0');
INSERT INTO `wp_postmeta` VALUES (689,89,'_menu_item_object_id','18');
INSERT INTO `wp_postmeta` VALUES (690,89,'_menu_item_object','product_cat');
INSERT INTO `wp_postmeta` VALUES (691,89,'_menu_item_target','');
INSERT INTO `wp_postmeta` VALUES (692,89,'_menu_item_classes','a:1:{i:0;s:0:\"\";}');
INSERT INTO `wp_postmeta` VALUES (693,89,'_menu_item_xfn','');
INSERT INTO `wp_postmeta` VALUES (694,89,'_menu_item_url','');
INSERT INTO `wp_postmeta` VALUES (695,90,'_menu_item_type','taxonomy');
INSERT INTO `wp_postmeta` VALUES (696,90,'_menu_item_menu_item_parent','0');
INSERT INTO `wp_postmeta` VALUES (697,90,'_menu_item_object_id','19');
INSERT INTO `wp_postmeta` VALUES (698,90,'_menu_item_object','product_cat');
INSERT INTO `wp_postmeta` VALUES (699,90,'_menu_item_target','');
INSERT INTO `wp_postmeta` VALUES (700,90,'_menu_item_classes','a:1:{i:0;s:0:\"\";}');
INSERT INTO `wp_postmeta` VALUES (701,90,'_menu_item_xfn','');
INSERT INTO `wp_postmeta` VALUES (702,90,'_menu_item_url','');
INSERT INTO `wp_postmeta` VALUES (703,91,'_menu_item_type','taxonomy');
INSERT INTO `wp_postmeta` VALUES (704,91,'_menu_item_menu_item_parent','0');
INSERT INTO `wp_postmeta` VALUES (705,91,'_menu_item_object_id','20');
INSERT INTO `wp_postmeta` VALUES (706,91,'_menu_item_object','product_cat');
INSERT INTO `wp_postmeta` VALUES (707,91,'_menu_item_target','');
INSERT INTO `wp_postmeta` VALUES (708,91,'_menu_item_classes','a:1:{i:0;s:0:\"\";}');
INSERT INTO `wp_postmeta` VALUES (709,91,'_menu_item_xfn','');
INSERT INTO `wp_postmeta` VALUES (710,91,'_menu_item_url','');
INSERT INTO `wp_postmeta` VALUES (711,92,'_menu_item_type','taxonomy');
INSERT INTO `wp_postmeta` VALUES (712,92,'_menu_item_menu_item_parent','0');
INSERT INTO `wp_postmeta` VALUES (713,92,'_menu_item_object_id','21');
INSERT INTO `wp_postmeta` VALUES (714,92,'_menu_item_object','product_cat');
INSERT INTO `wp_postmeta` VALUES (715,92,'_menu_item_target','');
INSERT INTO `wp_postmeta` VALUES (716,92,'_menu_item_classes','a:1:{i:0;s:0:\"\";}');
INSERT INTO `wp_postmeta` VALUES (717,92,'_menu_item_xfn','');
INSERT INTO `wp_postmeta` VALUES (718,92,'_menu_item_url','');
INSERT INTO `wp_postmeta` VALUES (719,93,'_menu_item_type','post_type');
INSERT INTO `wp_postmeta` VALUES (720,93,'_menu_item_menu_item_parent','0');
INSERT INTO `wp_postmeta` VALUES (721,93,'_menu_item_object_id','65');
INSERT INTO `wp_postmeta` VALUES (722,93,'_menu_item_object','page');
INSERT INTO `wp_postmeta` VALUES (723,93,'_menu_item_target','');
INSERT INTO `wp_postmeta` VALUES (724,93,'_menu_item_classes','a:1:{i:0;s:0:\"\";}');
INSERT INTO `wp_postmeta` VALUES (725,93,'_menu_item_xfn','');
INSERT INTO `wp_postmeta` VALUES (726,93,'_menu_item_url','');
INSERT INTO `wp_postmeta` VALUES (727,94,'_menu_item_type','post_type');
INSERT INTO `wp_postmeta` VALUES (728,94,'_menu_item_menu_item_parent','0');
INSERT INTO `wp_postmeta` VALUES (729,94,'_menu_item_object_id','66');
INSERT INTO `wp_postmeta` VALUES (730,94,'_menu_item_object','page');
INSERT INTO `wp_postmeta` VALUES (731,94,'_menu_item_target','');
INSERT INTO `wp_postmeta` VALUES (732,94,'_menu_item_classes','a:1:{i:0;s:0:\"\";}');
INSERT INTO `wp_postmeta` VALUES (733,94,'_menu_item_xfn','');
INSERT INTO `wp_postmeta` VALUES (734,94,'_menu_item_url','');
INSERT INTO `wp_postmeta` VALUES (735,95,'_menu_item_type','post_type');
INSERT INTO `wp_postmeta` VALUES (736,95,'_menu_item_menu_item_parent','0');
INSERT INTO `wp_postmeta` VALUES (737,95,'_menu_item_object_id','10');
INSERT INTO `wp_postmeta` VALUES (738,95,'_menu_item_object','page');
INSERT INTO `wp_postmeta` VALUES (739,95,'_menu_item_target','');
INSERT INTO `wp_postmeta` VALUES (740,95,'_menu_item_classes','a:1:{i:0;s:0:\"\";}');
INSERT INTO `wp_postmeta` VALUES (741,95,'_menu_item_xfn','');
INSERT INTO `wp_postmeta` VALUES (742,95,'_menu_item_url','');
INSERT INTO `wp_postmeta` VALUES (743,96,'_menu_item_type','post_type');
INSERT INTO `wp_postmeta` VALUES (744,96,'_menu_item_menu_item_parent','0');
INSERT INTO `wp_postmeta` VALUES (745,96,'_menu_item_object_id','70');
INSERT INTO `wp_postmeta` VALUES (746,96,'_menu_item_object','page');
INSERT INTO `wp_postmeta` VALUES (747,96,'_menu_item_target','');
INSERT INTO `wp_postmeta` VALUES (748,96,'_menu_item_classes','a:1:{i:0;s:0:\"\";}');
INSERT INTO `wp_postmeta` VALUES (749,96,'_menu_item_xfn','');
INSERT INTO `wp_postmeta` VALUES (750,96,'_menu_item_url','');
INSERT INTO `wp_postmeta` VALUES (751,97,'_menu_item_type','post_type');
INSERT INTO `wp_postmeta` VALUES (752,97,'_menu_item_menu_item_parent','0');
INSERT INTO `wp_postmeta` VALUES (753,97,'_menu_item_object_id','68');
INSERT INTO `wp_postmeta` VALUES (754,97,'_menu_item_object','page');
INSERT INTO `wp_postmeta` VALUES (755,97,'_menu_item_target','');
INSERT INTO `wp_postmeta` VALUES (756,97,'_menu_item_classes','a:1:{i:0;s:0:\"\";}');
INSERT INTO `wp_postmeta` VALUES (757,97,'_menu_item_xfn','');
INSERT INTO `wp_postmeta` VALUES (758,97,'_menu_item_url','');
INSERT INTO `wp_postmeta` VALUES (759,98,'_menu_item_type','post_type');
INSERT INTO `wp_postmeta` VALUES (760,98,'_menu_item_menu_item_parent','0');
INSERT INTO `wp_postmeta` VALUES (761,98,'_menu_item_object_id','69');
INSERT INTO `wp_postmeta` VALUES (762,98,'_menu_item_object','page');
INSERT INTO `wp_postmeta` VALUES (763,98,'_menu_item_target','');
INSERT INTO `wp_postmeta` VALUES (764,98,'_menu_item_classes','a:1:{i:0;s:0:\"\";}');
INSERT INTO `wp_postmeta` VALUES (765,98,'_menu_item_xfn','');
INSERT INTO `wp_postmeta` VALUES (766,98,'_menu_item_url','');
INSERT INTO `wp_postmeta` VALUES (767,99,'_menu_item_type','post_type');
INSERT INTO `wp_postmeta` VALUES (768,99,'_menu_item_menu_item_parent','0');
INSERT INTO `wp_postmeta` VALUES (769,99,'_menu_item_object_id','9');
INSERT INTO `wp_postmeta` VALUES (770,99,'_menu_item_object','page');
INSERT INTO `wp_postmeta` VALUES (771,99,'_menu_item_target','');
INSERT INTO `wp_postmeta` VALUES (772,99,'_menu_item_classes','a:1:{i:0;s:0:\"\";}');
INSERT INTO `wp_postmeta` VALUES (773,99,'_menu_item_xfn','');
INSERT INTO `wp_postmeta` VALUES (774,99,'_menu_item_url','');
INSERT INTO `wp_postmeta` VALUES (775,13,'_used_by','demo.customer@example.com');
INSERT INTO `wp_postmeta` VALUES (776,53,'_crosssell_ids','a:1:{i:0;i:54;}');
INSERT INTO `wp_postmeta` VALUES (777,51,'_price','749');
INSERT INTO `wp_postmeta` VALUES (778,51,'_price','1199');
INSERT INTO `wp_postmeta` VALUES (779,63,'rank_math_og_content_image','a:2:{s:5:\"check\";s:32:\"7d89e254b47f3beb77236319d62c901a\";s:6:\"images\";a:1:{i:0;i:15;}}');
/*!40000 ALTER TABLE `wp_postmeta` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `wp_posts`
--

LOCK TABLES `wp_posts` WRITE;
/*!40000 ALTER TABLE `wp_posts` DISABLE KEYS */;
INSERT INTO `wp_posts` VALUES (4,0,'2026-12-25 18:59:01','2026-12-25 18:59:01','<!-- wp:page-list /-->','Main','','publish','closed','closed','','navigation','','','2026-12-25 18:59:01','2026-12-25 18:59:01','',0,'http://localhost/shinedrive/index.php/2026/12/25/navigation/',0,'wp_navigation','',0);
INSERT INTO `wp_posts` VALUES (5,1,'2026-12-26 00:00:25','2026-12-25 19:00:25','','woocommerce-placeholder','','inherit','closed','closed','','woocommerce-placeholder','','','2026-12-26 00:00:25','2026-12-25 19:00:25','',0,'http://localhost/shinedrive/wp-content/uploads/2026/12/woocommerce-placeholder.webp',0,'attachment','image/webp',0);
INSERT INTO `wp_posts` VALUES (6,1,'2026-12-26 00:00:27','2026-12-25 19:00:27','','Shop','','publish','closed','closed','','shop','','','2026-12-26 00:00:27','2026-12-25 19:00:27','',0,'http://localhost/shinedrive/shop/',0,'page','',0);
INSERT INTO `wp_posts` VALUES (7,1,'2026-12-26 00:00:27','2026-12-25 19:00:27','<!-- wp:woocommerce/cart -->\n<div class=\"wp-block-woocommerce-cart alignwide is-loading\"><!-- wp:woocommerce/filled-cart-block -->\n<div class=\"wp-block-woocommerce-filled-cart-block\"><!-- wp:woocommerce/cart-items-block -->\n<div class=\"wp-block-woocommerce-cart-items-block\"><!-- wp:woocommerce/cart-line-items-block -->\n<div class=\"wp-block-woocommerce-cart-line-items-block\"></div>\n<!-- /wp:woocommerce/cart-line-items-block -->\n\n<!-- wp:woocommerce/product-collection {\"queryId\":0,\"query\":{\"perPage\":3,\"pages\":1,\"offset\":0,\"postType\":\"product\",\"order\":\"asc\",\"orderBy\":\"title\",\"search\":\"\",\"exclude\":[],\"inherit\":false,\"taxQuery\":{},\"isProductCollectionBlock\":true,\"featured\":false,\"woocommerceOnSale\":false,\"woocommerceStockStatus\":[\"instock\",\"outofstock\",\"onbackorder\"],\"woocommerceAttributes\":[],\"woocommerceHandPickedProducts\":[],\"filterable\":false,\"relatedBy\":{\"categories\":true,\"tags\":true}},\"tagName\":\"div\",\"displayLayout\":{\"type\":\"flex\",\"columns\":3,\"shrinkColumns\":true},\"dimensions\":{\"widthType\":\"fill\"},\"collection\":\"woocommerce/product-collection/cross-sells\",\"hideControls\":[\"filterable\"],\"queryContextIncludes\":[\"collection\"]} -->\n<div class=\"wp-block-woocommerce-product-collection\"><!-- wp:pattern {\"slug\":\"woocommerce/cart-cross-sells-message\"} /-->\n\n<!-- wp:woocommerce/product-template -->\n<!-- wp:woocommerce/product-image {\"showSaleBadge\":false,\"imageSizing\":\"thumbnail\"} -->\n<!-- wp:woocommerce/product-sale-badge {\"align\":\"right\"} /-->\n<!-- /wp:woocommerce/product-image -->\n\n<!-- wp:post-title {\"textAlign\":\"center\",\"isLink\":true,\"style\":{\"spacing\":{\"margin\":{\"bottom\":\"0.75rem\",\"top\":\"0\"}},\"typography\":{\"lineHeight\":\"1.4\"}},\"fontSize\":\"medium\",\"__woocommerceNamespace\":\"woocommerce/product-title\"} /-->\n\n<!-- wp:woocommerce/product-price {\"textAlign\":\"center\",\"fontSize\":\"small\"} /-->\n\n<!-- wp:woocommerce/product-button {\"textAlign\":\"center\",\"fontSize\":\"small\"} /-->\n<!-- /wp:woocommerce/product-template --></div>\n<!-- /wp:woocommerce/product-collection --></div>\n\n<!-- /wp:woocommerce/cart-items-block -->\n\n<!-- wp:woocommerce/cart-totals-block -->\n<div class=\"wp-block-woocommerce-cart-totals-block\"><!-- wp:woocommerce/cart-order-summary-block -->\n<div class=\"wp-block-woocommerce-cart-order-summary-block\"><!-- wp:woocommerce/cart-order-summary-heading-block -->\n<div class=\"wp-block-woocommerce-cart-order-summary-heading-block\"></div>\n<!-- /wp:woocommerce/cart-order-summary-heading-block -->\n\n<!-- wp:woocommerce/cart-order-summary-coupon-form-block -->\n<div class=\"wp-block-woocommerce-cart-order-summary-coupon-form-block\"></div>\n<!-- /wp:woocommerce/cart-order-summary-coupon-form-block -->\n\n<!-- wp:woocommerce/cart-order-summary-subtotal-block -->\n<div class=\"wp-block-woocommerce-cart-order-summary-subtotal-block\"></div>\n<!-- /wp:woocommerce/cart-order-summary-subtotal-block -->\n\n<!-- wp:woocommerce/cart-order-summary-fee-block -->\n<div class=\"wp-block-woocommerce-cart-order-summary-fee-block\"></div>\n<!-- /wp:woocommerce/cart-order-summary-fee-block -->\n\n<!-- wp:woocommerce/cart-order-summary-discount-block -->\n<div class=\"wp-block-woocommerce-cart-order-summary-discount-block\"></div>\n<!-- /wp:woocommerce/cart-order-summary-discount-block -->\n\n<!-- wp:woocommerce/cart-order-summary-shipping-block -->\n<div class=\"wp-block-woocommerce-cart-order-summary-shipping-block\"></div>\n<!-- /wp:woocommerce/cart-order-summary-shipping-block -->\n\n<!-- wp:woocommerce/cart-order-summary-taxes-block -->\n<div class=\"wp-block-woocommerce-cart-order-summary-taxes-block\"></div>\n<!-- /wp:woocommerce/cart-order-summary-taxes-block --></div>\n<!-- /wp:woocommerce/cart-order-summary-block -->\n\n<!-- wp:woocommerce/cart-express-payment-block -->\n<div class=\"wp-block-woocommerce-cart-express-payment-block\"></div>\n<!-- /wp:woocommerce/cart-express-payment-block -->\n\n<!-- wp:woocommerce/proceed-to-checkout-block -->\n<div class=\"wp-block-woocommerce-proceed-to-checkout-block\"></div>\n<!-- /wp:woocommerce/proceed-to-checkout-block -->\n\n<!-- wp:woocommerce/cart-accepted-payment-methods-block -->\n<div class=\"wp-block-woocommerce-cart-accepted-payment-methods-block\"></div>\n<!-- /wp:woocommerce/cart-accepted-payment-methods-block --></div>\n<!-- /wp:woocommerce/cart-totals-block --></div>\n<!-- /wp:woocommerce/filled-cart-block -->\n\n<!-- wp:woocommerce/empty-cart-block -->\n<div class=\"wp-block-woocommerce-empty-cart-block\"><!-- wp:pattern {\"slug\":\"woocommerce/cart-empty-message\"} /-->\n\n<!-- wp:spacer {\"height\":\"40px\"} -->\n<div style=\"height:40px\" aria-hidden=\"true\" class=\"wp-block-spacer\"></div>\n<!-- /wp:spacer -->\n\n<!-- wp:pattern {\"slug\":\"woocommerce/cart-new-in-store-message\"} /-->\n\n<!-- wp:woocommerce/product-new {\"columns\":4,\"rows\":1} /--></div>\n<!-- /wp:woocommerce/empty-cart-block --></div>\n<!-- /wp:woocommerce/cart -->','Cart','','publish','closed','closed','','cart','','','2026-12-26 00:07:47','2026-12-25 19:07:47','',0,'http://localhost/shinedrive/cart/',0,'page','',0);
INSERT INTO `wp_posts` VALUES (8,1,'2026-12-26 00:00:27','2026-12-25 19:00:27','<!-- wp:woocommerce/checkout -->\n<div class=\"wp-block-woocommerce-checkout alignwide wc-block-checkout is-loading\"><!-- wp:woocommerce/checkout-fields-block -->\n<div class=\"wp-block-woocommerce-checkout-fields-block\"><!-- wp:woocommerce/checkout-express-payment-block -->\n<div class=\"wp-block-woocommerce-checkout-express-payment-block\"></div>\n<!-- /wp:woocommerce/checkout-express-payment-block -->\n\n<!-- wp:woocommerce/checkout-contact-information-block -->\n<div class=\"wp-block-woocommerce-checkout-contact-information-block\"></div>\n<!-- /wp:woocommerce/checkout-contact-information-block -->\n\n<!-- wp:woocommerce/checkout-shipping-method-block -->\n<div class=\"wp-block-woocommerce-checkout-shipping-method-block\"></div>\n<!-- /wp:woocommerce/checkout-shipping-method-block -->\n\n<!-- wp:woocommerce/checkout-pickup-options-block -->\n<div class=\"wp-block-woocommerce-checkout-pickup-options-block\"></div>\n<!-- /wp:woocommerce/checkout-pickup-options-block -->\n\n<!-- wp:woocommerce/checkout-shipping-address-block -->\n<div class=\"wp-block-woocommerce-checkout-shipping-address-block\"></div>\n<!-- /wp:woocommerce/checkout-shipping-address-block -->\n\n<!-- wp:woocommerce/checkout-billing-address-block -->\n<div class=\"wp-block-woocommerce-checkout-billing-address-block\"></div>\n<!-- /wp:woocommerce/checkout-billing-address-block -->\n\n<!-- wp:woocommerce/checkout-shipping-methods-block -->\n<div class=\"wp-block-woocommerce-checkout-shipping-methods-block\"></div>\n<!-- /wp:woocommerce/checkout-shipping-methods-block -->\n\n<!-- wp:woocommerce/checkout-payment-block -->\n<div class=\"wp-block-woocommerce-checkout-payment-block\"></div>\n<!-- /wp:woocommerce/checkout-payment-block -->\n\n<!-- wp:woocommerce/checkout-additional-information-block -->\n<div class=\"wp-block-woocommerce-checkout-additional-information-block\"></div>\n<!-- /wp:woocommerce/checkout-additional-information-block -->\n\n<!-- wp:woocommerce/checkout-order-note-block -->\n<div class=\"wp-block-woocommerce-checkout-order-note-block\"></div>\n<!-- /wp:woocommerce/checkout-order-note-block -->\n\n<!-- wp:woocommerce/checkout-actions-block {\"showTerms\":true} -->\n<div class=\"wp-block-woocommerce-checkout-actions-block\"></div>\n<!-- /wp:woocommerce/checkout-actions-block --></div>\n<!-- /wp:woocommerce/checkout-fields-block -->\n\n<!-- wp:woocommerce/checkout-totals-block -->\n<div class=\"wp-block-woocommerce-checkout-totals-block\"><!-- wp:woocommerce/checkout-order-summary-block -->\n<div class=\"wp-block-woocommerce-checkout-order-summary-block\"><!-- wp:woocommerce/checkout-order-summary-cart-items-block -->\n<div class=\"wp-block-woocommerce-checkout-order-summary-cart-items-block\"></div>\n<!-- /wp:woocommerce/checkout-order-summary-cart-items-block -->\n\n<!-- wp:woocommerce/checkout-order-summary-coupon-form-block -->\n<div class=\"wp-block-woocommerce-checkout-order-summary-coupon-form-block\"></div>\n<!-- /wp:woocommerce/checkout-order-summary-coupon-form-block -->\n\n<!-- wp:woocommerce/checkout-order-summary-subtotal-block -->\n<div class=\"wp-block-woocommerce-checkout-order-summary-subtotal-block\"></div>\n<!-- /wp:woocommerce/checkout-order-summary-subtotal-block -->\n\n<!-- wp:woocommerce/checkout-order-summary-fee-block -->\n<div class=\"wp-block-woocommerce-checkout-order-summary-fee-block\"></div>\n<!-- /wp:woocommerce/checkout-order-summary-fee-block -->\n\n<!-- wp:woocommerce/checkout-order-summary-discount-block -->\n<div class=\"wp-block-woocommerce-checkout-order-summary-discount-block\"></div>\n<!-- /wp:woocommerce/checkout-order-summary-discount-block -->\n\n<!-- wp:woocommerce/checkout-order-summary-shipping-block -->\n<div class=\"wp-block-woocommerce-checkout-order-summary-shipping-block\"></div>\n<!-- /wp:woocommerce/checkout-order-summary-shipping-block -->\n\n<!-- wp:woocommerce/checkout-order-summary-taxes-block -->\n<div class=\"wp-block-woocommerce-checkout-order-summary-taxes-block\"></div>\n<!-- /wp:woocommerce/checkout-order-summary-taxes-block --></div>\n<!-- /wp:woocommerce/checkout-order-summary-block --></div>\n<!-- /wp:woocommerce/checkout-totals-block --></div>\n<!-- /wp:woocommerce/checkout -->','Checkout','','publish','closed','closed','','checkout','','','2026-12-26 00:00:27','2026-12-25 19:00:27','',0,'http://localhost/shinedrive/checkout/',0,'page','',0);
INSERT INTO `wp_posts` VALUES (9,1,'2026-12-26 00:00:27','2026-12-25 19:00:27','<!-- wp:shortcode -->[woocommerce_my_account]<!-- /wp:shortcode -->','My account','','publish','closed','closed','','my-account','','','2026-12-26 00:00:27','2026-12-25 19:00:27','',0,'http://localhost/shinedrive/my-account/',0,'page','',0);
INSERT INTO `wp_posts` VALUES (10,1,'2026-12-26 00:22:38','2026-12-25 19:22:38','<!-- wp:paragraph {\"className\":\"sd-notice\"} -->\n<p class=\"sd-notice\"><strong>Sample policy for demonstration.</strong> This text will be reviewed and finalised before the store launches.</p>\n<!-- /wp:paragraph -->\n<!-- wp:heading {\"level\":3} -->\n<h3 class=\"wp-block-heading\">Returns</h3>\n<!-- /wp:heading -->\n<!-- wp:paragraph -->\n<p>Unopened and unused products in their original packaging may be returned within 7 days of delivery.</p>\n<!-- /wp:paragraph -->\n<!-- wp:heading {\"level\":3} -->\n<h3 class=\"wp-block-heading\">Damaged or incorrect items</h3>\n<!-- /wp:heading -->\n<!-- wp:paragraph -->\n<p>If your order arrives damaged, leaking or incorrect, please contact us within 48 hours of delivery with photos and your order number. We will arrange a replacement or refund.</p>\n<!-- /wp:paragraph -->\n<!-- wp:heading {\"level\":3} -->\n<h3 class=\"wp-block-heading\">Non-returnable items</h3>\n<!-- /wp:heading -->\n<!-- wp:list -->\n<ul class=\"wp-block-list\"><!-- wp:list-item -->\n<li>Opened or used liquid products (for hygiene and safety reasons)</li>\n<!-- /wp:list-item -->\n<!-- wp:list-item -->\n<li>Used microfiber cloths</li>\n<!-- /wp:list-item -->\n</ul>\n<!-- /wp:list -->\n<!-- wp:heading {\"level\":3} -->\n<h3 class=\"wp-block-heading\">Refunds</h3>\n<!-- /wp:heading -->\n<!-- wp:paragraph -->\n<p>Approved refunds for Cash on Delivery orders are paid by bank transfer or mobile wallet within 7 working days of receiving the returned item.</p>\n<!-- /wp:paragraph -->\n<!-- wp:heading {\"level\":3} -->\n<h3 class=\"wp-block-heading\">How to start a return</h3>\n<!-- /wp:heading -->\n<!-- wp:paragraph -->\n<p>Message us on WhatsApp or use the <a href=\"http://localhost/shinedrive/contact-us/\">contact form</a> with your order number and reason for return.</p>\n<!-- /wp:paragraph -->\n','Returns & Refunds Policy','','publish','closed','closed','','refund_returns','','','2026-12-26 00:22:38','2026-12-25 19:22:38','',0,'http://localhost/shinedrive/?page_id=10',11,'page','',0);
INSERT INTO `wp_posts` VALUES (11,1,'2026-12-26 00:05:24','2026-12-25 19:05:24','<label> Your name\n    [text* your-name autocomplete:name] </label>\n\n<label> Your email\n    [email* your-email autocomplete:email] </label>\n\n<label> Subject\n    [text* your-subject] </label>\n\n<label> Your message (optional)\n    [textarea your-message] </label>\n\n[submit \"Submit\"]\n[_site_title] \"[your-subject]\"\n[_site_title] <admin@shinedrive.local>\nFrom: [your-name] [your-email]\nSubject: [your-subject]\n\nMessage Body:\n[your-message]\n\n-- \nThis is a notification that a contact form was submitted on your website ([_site_title] [_site_url]).\n[_site_admin_email]\nReply-To: [your-email]\n\n0\n0\n\n[_site_title] \"[your-subject]\"\n[_site_title] <admin@shinedrive.local>\nMessage Body:\n[your-message]\n\n-- \nThis email is a receipt for your contact form submission on our website ([_site_title] [_site_url]) in which your email address was used. If that was not you, please ignore this message.\n[your-email]\nReply-To: [_site_admin_email]\n\n0\n0\nThank you for your message. It has been sent.\nThere was an error trying to send your message. Please try again later.\nOne or more fields have an error. Please check and try again.\nThere was an error trying to send your message. Please try again later.\nYou must accept the terms and conditions before sending your message.\nPlease fill out this field.\nThis field has a too long input.\nThis field has a too short input.\nThere was an unknown error uploading the file.\nYou are not allowed to upload files of this type.\nThe uploaded file is too large.\nThere was an error uploading the file.','Contact form 1','','publish','closed','closed','','contact-form-1','','','2026-12-26 00:05:24','2026-12-25 19:05:24','',0,'http://localhost/shinedrive/?post_type=wpcf7_contact_form&p=11',0,'wpcf7_contact_form','',0);
INSERT INTO `wp_posts` VALUES (12,0,'2026-12-26 00:07:43','2026-12-25 19:07:43','<!-- wp:woocommerce/cart -->\n<div class=\"wp-block-woocommerce-cart alignwide is-loading\"><!-- wp:woocommerce/filled-cart-block -->\n<div class=\"wp-block-woocommerce-filled-cart-block\"><!-- wp:woocommerce/cart-items-block -->\n<div class=\"wp-block-woocommerce-cart-items-block\"><!-- wp:woocommerce/cart-line-items-block -->\n<div class=\"wp-block-woocommerce-cart-line-items-block\"></div>\n<!-- /wp:woocommerce/cart-line-items-block -->\n\n<!-- wp:woocommerce/product-collection {\"queryId\":0,\"query\":{\"perPage\":3,\"pages\":1,\"offset\":0,\"postType\":\"product\",\"order\":\"asc\",\"orderBy\":\"title\",\"search\":\"\",\"exclude\":[],\"inherit\":false,\"taxQuery\":{},\"isProductCollectionBlock\":true,\"featured\":false,\"woocommerceOnSale\":false,\"woocommerceStockStatus\":[\"instock\",\"outofstock\",\"onbackorder\"],\"woocommerceAttributes\":[],\"woocommerceHandPickedProducts\":[],\"filterable\":false,\"relatedBy\":{\"categories\":true,\"tags\":true}},\"tagName\":\"div\",\"displayLayout\":{\"type\":\"flex\",\"columns\":3,\"shrinkColumns\":true},\"dimensions\":{\"widthType\":\"fill\"},\"collection\":\"woocommerce/product-collection/cross-sells\",\"hideControls\":[\"filterable\"],\"queryContextIncludes\":[\"collection\"]} -->\n<div class=\"wp-block-woocommerce-product-collection\"><!-- wp:pattern {\"slug\":\"woocommerce/cart-cross-sells-message\"} /-->\n\n<!-- wp:woocommerce/product-template -->\n<!-- wp:woocommerce/product-image {\"showSaleBadge\":false,\"imageSizing\":\"thumbnail\"} -->\n<!-- wp:woocommerce/product-sale-badge {\"align\":\"right\"} /-->\n<!-- /wp:woocommerce/product-image -->\n\n<!-- wp:post-title {\"textAlign\":\"center\",\"isLink\":true,\"style\":{\"spacing\":{\"margin\":{\"bottom\":\"0.75rem\",\"top\":\"0\"}},\"typography\":{\"lineHeight\":\"1.4\"}},\"fontSize\":\"medium\",\"__woocommerceNamespace\":\"woocommerce/product-title\"} /-->\n\n<!-- wp:woocommerce/product-price {\"textAlign\":\"center\",\"fontSize\":\"small\"} /-->\n\n<!-- wp:woocommerce/product-button {\"textAlign\":\"center\",\"fontSize\":\"small\"} /-->\n<!-- /wp:woocommerce/product-template --></div>\n<!-- /wp:woocommerce/product-collection --></div>\n\n<!-- /wp:woocommerce/cart-items-block -->\n\n<!-- wp:woocommerce/cart-totals-block -->\n<div class=\"wp-block-woocommerce-cart-totals-block\"><!-- wp:woocommerce/cart-order-summary-block -->\n<div class=\"wp-block-woocommerce-cart-order-summary-block\"><!-- wp:woocommerce/cart-order-summary-heading-block -->\n<div class=\"wp-block-woocommerce-cart-order-summary-heading-block\"></div>\n<!-- /wp:woocommerce/cart-order-summary-heading-block -->\n\n<!-- wp:woocommerce/cart-order-summary-coupon-form-block -->\n<div class=\"wp-block-woocommerce-cart-order-summary-coupon-form-block\"></div>\n<!-- /wp:woocommerce/cart-order-summary-coupon-form-block -->\n\n<!-- wp:woocommerce/cart-order-summary-subtotal-block -->\n<div class=\"wp-block-woocommerce-cart-order-summary-subtotal-block\"></div>\n<!-- /wp:woocommerce/cart-order-summary-subtotal-block -->\n\n<!-- wp:woocommerce/cart-order-summary-fee-block -->\n<div class=\"wp-block-woocommerce-cart-order-summary-fee-block\"></div>\n<!-- /wp:woocommerce/cart-order-summary-fee-block -->\n\n<!-- wp:woocommerce/cart-order-summary-discount-block -->\n<div class=\"wp-block-woocommerce-cart-order-summary-discount-block\"></div>\n<!-- /wp:woocommerce/cart-order-summary-discount-block -->\n\n<!-- wp:woocommerce/cart-order-summary-shipping-block -->\n<div class=\"wp-block-woocommerce-cart-order-summary-shipping-block\"></div>\n<!-- /wp:woocommerce/cart-order-summary-shipping-block -->\n\n<!-- wp:woocommerce/cart-order-summary-taxes-block -->\n<div class=\"wp-block-woocommerce-cart-order-summary-taxes-block\"></div>\n<!-- /wp:woocommerce/cart-order-summary-taxes-block --></div>\n<!-- /wp:woocommerce/cart-order-summary-block -->\n\n<!-- wp:woocommerce/cart-express-payment-block -->\n<div class=\"wp-block-woocommerce-cart-express-payment-block\"></div>\n<!-- /wp:woocommerce/cart-express-payment-block -->\n\n<!-- wp:woocommerce/proceed-to-checkout-block -->\n<div class=\"wp-block-woocommerce-proceed-to-checkout-block\"></div>\n<!-- /wp:woocommerce/proceed-to-checkout-block -->\n\n<!-- wp:woocommerce/cart-accepted-payment-methods-block -->\n<div class=\"wp-block-woocommerce-cart-accepted-payment-methods-block\"></div>\n<!-- /wp:woocommerce/cart-accepted-payment-methods-block --></div>\n<!-- /wp:woocommerce/cart-totals-block --></div>\n<!-- /wp:woocommerce/filled-cart-block -->\n\n<!-- wp:woocommerce/empty-cart-block -->\n<div class=\"wp-block-woocommerce-empty-cart-block\"><!-- wp:pattern {\"slug\":\"woocommerce/cart-empty-message\"} /-->\n\n<!-- wp:spacer {\"height\":\"40px\"} -->\n<div style=\"height:40px\" aria-hidden=\"true\" class=\"wp-block-spacer\"></div>\n<!-- /wp:spacer -->\n\n<!-- wp:pattern {\"slug\":\"woocommerce/cart-new-in-store-message\"} /-->\n\n<!-- wp:woocommerce/product-new {\"columns\":4,\"rows\":1} /--></div>\n<!-- /wp:woocommerce/empty-cart-block --></div>\n<!-- /wp:woocommerce/cart -->','Cart','','inherit','closed','closed','','7-revision-v1','','','2026-12-26 00:07:43','2026-12-25 19:07:43','',7,'http://localhost/shinedrive/?p=12',0,'revision','',0);
INSERT INTO `wp_posts` VALUES (13,0,'2026-12-26 00:09:41','2026-12-25 19:09:41','','welcome10','Demo: 10% off first order (sample coupon - edit or delete anytime)','publish','closed','closed','','welcome10','','','2026-12-26 00:09:41','2026-12-25 19:09:41','',0,'http://localhost/shinedrive/?post_type=shop_coupon&p=13',0,'shop_coupon','',0);
INSERT INTO `wp_posts` VALUES (14,0,'2026-12-26 00:09:41','2026-12-25 19:09:41','','freeship','Demo: free delivery on any order (sample coupon)','publish','closed','closed','','freeship','','','2026-12-26 00:09:41','2026-12-25 19:09:41','',0,'http://localhost/shinedrive/?post_type=shop_coupon&p=14',0,'shop_coupon','',0);
INSERT INTO `wp_posts` VALUES (15,0,'2026-12-26 00:15:02','2026-12-25 19:15:02','','ShineDrive About Lineup','','inherit','closed','closed','','shinedrive-about-lineup','','','2026-12-26 00:15:02','2026-12-25 19:15:02','',0,'http://localhost/shinedrive/wp-content/uploads/2026/12/about-lineup.png',0,'attachment','image/png',0);
INSERT INTO `wp_posts` VALUES (16,0,'2026-12-26 00:15:08','2026-12-25 19:15:08','','ShineDrive All Purpose Cleaner Uses','','inherit','closed','closed','','shinedrive-all-purpose-cleaner-uses','','','2026-12-26 00:15:08','2026-12-25 19:15:08','',0,'http://localhost/shinedrive/wp-content/uploads/2026/12/all-purpose-cleaner-uses.png',0,'attachment','image/png',0);
INSERT INTO `wp_posts` VALUES (17,0,'2026-12-26 00:15:13','2026-12-25 19:15:13','','ShineDrive All Purpose Cleaner','','inherit','closed','closed','','shinedrive-all-purpose-cleaner','','','2026-12-26 00:15:13','2026-12-25 19:15:13','',0,'http://localhost/shinedrive/wp-content/uploads/2026/12/all-purpose-cleaner.png',0,'attachment','image/png',0);
INSERT INTO `wp_posts` VALUES (18,0,'2026-12-26 00:15:18','2026-12-25 19:15:18','','ShineDrive Blog Microfiber','','inherit','closed','closed','','shinedrive-blog-microfiber','','','2026-12-26 00:15:18','2026-12-25 19:15:18','',0,'http://localhost/shinedrive/wp-content/uploads/2026/12/blog-microfiber.png',0,'attachment','image/png',0);
INSERT INTO `wp_posts` VALUES (19,0,'2026-12-26 00:15:23','2026-12-25 19:15:23','','ShineDrive Blog Wash At Home','','inherit','closed','closed','','shinedrive-blog-wash-at-home','','','2026-12-26 00:15:23','2026-12-25 19:15:23','',0,'http://localhost/shinedrive/wp-content/uploads/2026/12/blog-wash-at-home.png',0,'attachment','image/png',0);
INSERT INTO `wp_posts` VALUES (20,0,'2026-12-26 00:15:29','2026-12-25 19:15:29','','ShineDrive Car Shampoo 500','','inherit','closed','closed','','shinedrive-car-shampoo-500','','','2026-12-26 00:15:29','2026-12-25 19:15:29','',0,'http://localhost/shinedrive/wp-content/uploads/2026/12/car-shampoo-500.png',0,'attachment','image/png',0);
INSERT INTO `wp_posts` VALUES (21,0,'2026-12-26 00:15:34','2026-12-25 19:15:34','','ShineDrive Car Shampoo Uses','','inherit','closed','closed','','shinedrive-car-shampoo-uses','','','2026-12-26 00:15:34','2026-12-25 19:15:34','',0,'http://localhost/shinedrive/wp-content/uploads/2026/12/car-shampoo-uses.png',0,'attachment','image/png',0);
INSERT INTO `wp_posts` VALUES (22,0,'2026-12-26 00:15:40','2026-12-25 19:15:40','','ShineDrive Car Shampoo','','inherit','closed','closed','','shinedrive-car-shampoo','','','2026-12-26 00:15:40','2026-12-25 19:15:40','',0,'http://localhost/shinedrive/wp-content/uploads/2026/12/car-shampoo.png',0,'attachment','image/png',0);
INSERT INTO `wp_posts` VALUES (23,0,'2026-12-26 00:15:45','2026-12-25 19:15:45','','ShineDrive Cat Accessories','','inherit','closed','closed','','shinedrive-cat-accessories','','','2026-12-26 00:15:45','2026-12-25 19:15:45','',0,'http://localhost/shinedrive/wp-content/uploads/2026/12/cat-accessories.png',0,'attachment','image/png',0);
INSERT INTO `wp_posts` VALUES (24,0,'2026-12-26 00:15:50','2026-12-25 19:15:50','','ShineDrive Cat Exterior','','inherit','closed','closed','','shinedrive-cat-exterior','','','2026-12-26 00:15:50','2026-12-25 19:15:50','',0,'http://localhost/shinedrive/wp-content/uploads/2026/12/cat-exterior.png',0,'attachment','image/png',0);
INSERT INTO `wp_posts` VALUES (25,0,'2026-12-26 00:15:54','2026-12-25 19:15:54','','ShineDrive Cat Glass','','inherit','closed','closed','','shinedrive-cat-glass','','','2026-12-26 00:15:54','2026-12-25 19:15:54','',0,'http://localhost/shinedrive/wp-content/uploads/2026/12/cat-glass.png',0,'attachment','image/png',0);
INSERT INTO `wp_posts` VALUES (26,0,'2026-12-26 00:15:59','2026-12-25 19:15:59','','ShineDrive Cat Interior','','inherit','closed','closed','','shinedrive-cat-interior','','','2026-12-26 00:15:59','2026-12-25 19:15:59','',0,'http://localhost/shinedrive/wp-content/uploads/2026/12/cat-interior.png',0,'attachment','image/png',0);
INSERT INTO `wp_posts` VALUES (27,0,'2026-12-26 00:16:04','2026-12-25 19:16:04','','ShineDrive Cat Kits','','inherit','closed','closed','','shinedrive-cat-kits','','','2026-12-26 00:16:04','2026-12-25 19:16:04','',0,'http://localhost/shinedrive/wp-content/uploads/2026/12/cat-kits.png',0,'attachment','image/png',0);
INSERT INTO `wp_posts` VALUES (28,0,'2026-12-26 00:16:08','2026-12-25 19:16:08','','ShineDrive Cat Tyre','','inherit','closed','closed','','shinedrive-cat-tyre','','','2026-12-26 00:16:08','2026-12-25 19:16:08','',0,'http://localhost/shinedrive/wp-content/uploads/2026/12/cat-tyre.png',0,'attachment','image/png',0);
INSERT INTO `wp_posts` VALUES (29,0,'2026-12-26 00:16:13','2026-12-25 19:16:13','','ShineDrive Complete Car Care Kit','','inherit','closed','closed','','shinedrive-complete-car-care-kit','','','2026-12-26 00:16:13','2026-12-25 19:16:13','',0,'http://localhost/shinedrive/wp-content/uploads/2026/12/complete-car-care-kit.png',0,'attachment','image/png',0);
INSERT INTO `wp_posts` VALUES (30,0,'2026-12-26 00:16:18','2026-12-25 19:16:18','','ShineDrive Exterior Wash Kit','','inherit','closed','closed','','shinedrive-exterior-wash-kit','','','2026-12-26 00:16:18','2026-12-25 19:16:18','',0,'http://localhost/shinedrive/wp-content/uploads/2026/12/exterior-wash-kit.png',0,'attachment','image/png',0);
INSERT INTO `wp_posts` VALUES (31,0,'2026-12-26 00:16:24','2026-12-25 19:16:24','','ShineDrive Glass Cleanser Uses','','inherit','closed','closed','','shinedrive-glass-cleanser-uses','','','2026-12-26 00:16:24','2026-12-25 19:16:24','',0,'http://localhost/shinedrive/wp-content/uploads/2026/12/glass-cleanser-uses.png',0,'attachment','image/png',0);
INSERT INTO `wp_posts` VALUES (32,0,'2026-12-26 00:16:30','2026-12-25 19:16:30','','ShineDrive Glass Cleanser','','inherit','closed','closed','','shinedrive-glass-cleanser','','','2026-12-26 00:16:30','2026-12-25 19:16:30','',0,'http://localhost/shinedrive/wp-content/uploads/2026/12/glass-cleanser.png',0,'attachment','image/png',0);
INSERT INTO `wp_posts` VALUES (33,0,'2026-12-26 00:16:35','2026-12-25 19:16:35','','ShineDrive Hero Lineup','','inherit','closed','closed','','shinedrive-hero-lineup','','','2026-12-26 00:16:35','2026-12-25 19:16:35','',0,'http://localhost/shinedrive/wp-content/uploads/2026/12/hero-lineup.png',0,'attachment','image/png',0);
INSERT INTO `wp_posts` VALUES (34,0,'2026-12-26 00:16:40','2026-12-25 19:16:40','','ShineDrive Interior Care Kit','','inherit','closed','closed','','shinedrive-interior-care-kit','','','2026-12-26 00:16:40','2026-12-25 19:16:40','',0,'http://localhost/shinedrive/wp-content/uploads/2026/12/interior-care-kit.png',0,'attachment','image/png',0);
INSERT INTO `wp_posts` VALUES (35,0,'2026-12-26 00:16:46','2026-12-25 19:16:46','','ShineDrive Interior Cleanser Uses','','inherit','closed','closed','','shinedrive-interior-cleanser-uses','','','2026-12-26 00:16:46','2026-12-25 19:16:46','',0,'http://localhost/shinedrive/wp-content/uploads/2026/12/interior-cleanser-uses.png',0,'attachment','image/png',0);
INSERT INTO `wp_posts` VALUES (36,0,'2026-12-26 00:16:50','2026-12-25 19:16:50','','ShineDrive Interior Cleanser','','inherit','closed','closed','','shinedrive-interior-cleanser','','','2026-12-26 00:16:50','2026-12-25 19:16:50','',0,'http://localhost/shinedrive/wp-content/uploads/2026/12/interior-cleanser.png',0,'attachment','image/png',0);
INSERT INTO `wp_posts` VALUES (37,0,'2026-12-26 00:16:56','2026-12-25 19:16:56','','ShineDrive Kits Promo','','inherit','closed','closed','','shinedrive-kits-promo','','','2026-12-26 00:16:56','2026-12-25 19:16:56','',0,'http://localhost/shinedrive/wp-content/uploads/2026/12/kits-promo.png',0,'attachment','image/png',0);
INSERT INTO `wp_posts` VALUES (38,0,'2026-12-26 00:17:00','2026-12-25 19:17:00','','ShineDrive Logo Dark','','inherit','closed','closed','','shinedrive-logo-dark','','','2026-12-26 00:17:00','2026-12-25 19:17:00','',0,'http://localhost/shinedrive/wp-content/uploads/2026/12/logo-dark.png',0,'attachment','image/png',0);
INSERT INTO `wp_posts` VALUES (39,0,'2026-12-26 00:17:05','2026-12-25 19:17:05','','ShineDrive Logo Light','','inherit','closed','closed','','shinedrive-logo-light','','','2026-12-26 00:17:05','2026-12-25 19:17:05','',0,'http://localhost/shinedrive/wp-content/uploads/2026/12/logo-light.png',0,'attachment','image/png',0);
INSERT INTO `wp_posts` VALUES (40,0,'2026-12-26 00:17:09','2026-12-25 19:17:09','','ShineDrive Microfiber Cloth 1','','inherit','closed','closed','','shinedrive-microfiber-cloth-1','','','2026-12-26 00:17:09','2026-12-25 19:17:09','',0,'http://localhost/shinedrive/wp-content/uploads/2026/12/microfiber-cloth-1.png',0,'attachment','image/png',0);
INSERT INTO `wp_posts` VALUES (41,0,'2026-12-26 00:17:14','2026-12-25 19:17:14','','ShineDrive Microfiber Cloth 5','','inherit','closed','closed','','shinedrive-microfiber-cloth-5','','','2026-12-26 00:17:14','2026-12-25 19:17:14','',0,'http://localhost/shinedrive/wp-content/uploads/2026/12/microfiber-cloth-5.png',0,'attachment','image/png',0);
INSERT INTO `wp_posts` VALUES (42,0,'2026-12-26 00:17:19','2026-12-25 19:17:19','','ShineDrive Microfiber Cloth Uses','','inherit','closed','closed','','shinedrive-microfiber-cloth-uses','','','2026-12-26 00:17:19','2026-12-25 19:17:19','',0,'http://localhost/shinedrive/wp-content/uploads/2026/12/microfiber-cloth-uses.png',0,'attachment','image/png',0);
INSERT INTO `wp_posts` VALUES (43,0,'2026-12-26 00:17:25','2026-12-25 19:17:25','','ShineDrive Microfiber Cloth','','inherit','closed','closed','','shinedrive-microfiber-cloth','','','2026-12-26 00:17:25','2026-12-25 19:17:25','',0,'http://localhost/shinedrive/wp-content/uploads/2026/12/microfiber-cloth.png',0,'attachment','image/png',0);
INSERT INTO `wp_posts` VALUES (44,0,'2026-12-26 00:17:31','2026-12-25 19:17:31','','ShineDrive Site Icon','','inherit','closed','closed','','shinedrive-site-icon','','','2026-12-26 00:17:31','2026-12-25 19:17:31','',0,'http://localhost/shinedrive/wp-content/uploads/2026/12/site-icon.png',0,'attachment','image/png',0);
INSERT INTO `wp_posts` VALUES (45,0,'2026-12-26 00:17:35','2026-12-25 19:17:35','','ShineDrive Tyre Polisher Uses','','inherit','closed','closed','','shinedrive-tyre-polisher-uses','','','2026-12-26 00:17:35','2026-12-25 19:17:35','',0,'http://localhost/shinedrive/wp-content/uploads/2026/12/tyre-polisher-uses.png',0,'attachment','image/png',0);
INSERT INTO `wp_posts` VALUES (46,0,'2026-12-26 00:17:40','2026-12-25 19:17:40','','ShineDrive Tyre Polisher','','inherit','closed','closed','','shinedrive-tyre-polisher','','','2026-12-26 00:17:40','2026-12-25 19:17:40','',0,'http://localhost/shinedrive/wp-content/uploads/2026/12/tyre-polisher.png',0,'attachment','image/png',0);
INSERT INTO `wp_posts` VALUES (47,1,'2026-12-26 00:19:11','2026-12-25 19:19:11','<h3>Overview</h3><p>A general-purpose cleaner for routine cleaning of suitable vehicle surfaces. Ideal for quick clean-ups between full washes.</p><h3>Suitable for</h3><ul><li>Hard plastic trim</li><li>Door jambs and sills</li><li>Rubber floor mats</li><li>Other surfaces listed on the final product label</li></ul><h3>Avoid using on</h3><ul><li>Hot surfaces or in direct sunlight</li><li>Leather, screens or delicate finishes unless the label allows it</li></ul><h3>Directions</h3><ol><li>Shake well before use.</li><li>Spray onto the surface or onto a microfiber cloth.</li><li>Wipe the area clean.</li><li>For stubborn dirt, repeat and agitate gently with a soft brush.</li><li>Dilution guidance (if any) will follow the supplier label.</li></ol><h3>Precautions</h3><ul><li>Keep out of reach of children.</li><li>Avoid contact with eyes; if contact occurs, rinse with water.</li><li>Do not swallow.</li><li>Store in a cool place away from direct sunlight.</li><li>Always read the product label before use.</li></ul><p><em>Sample product information for demonstration. Final size, ingredients, directions and safety details will be updated from the supplier label.</em></p>','All Purpose Cleaner','<p>A versatile spray cleaner for everyday grime on suitable car surfaces such as plastic trim, door jambs and rubber mats.</p><ul><li>Size: 500 ml (sample)</li><li>Ready-to-use trigger spray</li><li>Pairs well with a microfiber cloth</li></ul>','publish','open','closed','','all-purpose-cleaner','','','2026-12-26 00:19:14','2026-12-25 19:19:14','',0,'http://localhost/shinedrive/product/all-purpose-cleaner/',0,'product','',0);
INSERT INTO `wp_posts` VALUES (48,1,'2026-12-26 00:19:11','2026-12-25 19:19:11','<h3>Overview</h3><p>A tyre dressing that improves the appearance of tyre sidewalls and completes the look of a freshly washed car. Final finish (matte or gloss) will be confirmed from the supplier.</p><h3>Suitable for</h3><ul><li>Tyre sidewalls</li></ul><h3>Avoid using on</h3><ul><li>Tyre tread (the part that touches the road)</li><li>Brake discs, pads or pedals</li><li>Paintwork and glass</li></ul><h3>Directions</h3><ol><li>Wash and dry the tyres first.</li><li>Apply a small amount onto an applicator pad.</li><li>Spread evenly over the sidewall.</li><li>Allow to dry before driving and wipe off any excess.</li></ol><h3>Precautions</h3><ul><li>Do not apply to tread or brake components.</li><li>Keep out of reach of children.</li><li>Avoid contact with eyes; if contact occurs, rinse with water.</li><li>Do not swallow.</li><li>Store in a cool place away from direct sunlight.</li><li>Always read the product label before use.</li></ul><p><em>Sample product information for demonstration. Final size, ingredients, directions and safety details will be updated from the supplier label.</em></p>','Tyre Polisher','<p>Gives tyre sidewalls a clean, finished look after washing.</p><ul><li>Size: 500 ml (sample)</li><li>Apply with an applicator pad or cloth</li><li>For sidewalls only</li></ul>','publish','open','closed','','tyre-polisher','','','2026-12-26 00:19:14','2026-12-25 19:19:14','',0,'http://localhost/shinedrive/product/tyre-polisher/',0,'product','',0);
INSERT INTO `wp_posts` VALUES (49,1,'2026-12-26 00:19:12','2026-12-25 19:19:12','<h3>Overview</h3><p>An interior cleaner for routine cleaning of suitable cabin surfaces. Compatible surfaces depend on the final formula and will be confirmed from the supplier label.</p><h3>Suitable for</h3><ul><li>Dashboard</li><li>Door panels</li><li>Centre console</li><li>Hard interior trim</li></ul><h3>Avoid using on</h3><ul><li>Touchscreens and instrument displays</li><li>Leather or fabric unless the label allows it</li></ul><h3>Directions</h3><ol><li>Spray onto a microfiber cloth (not directly onto electronics).</li><li>Wipe the surface gently.</li><li>Buff dry with a clean, dry cloth.</li></ol><h3>Precautions</h3><ul><li>Keep out of reach of children.</li><li>Avoid contact with eyes; if contact occurs, rinse with water.</li><li>Do not swallow.</li><li>Store in a cool place away from direct sunlight.</li><li>Always read the product label before use.</li></ul><p><em>Sample product information for demonstration. Final size, ingredients, directions and safety details will be updated from the supplier label.</em></p>','Interior Cleanser','<p>For cleaning dashboards, door panels and interior trim, leaving the cabin looking neat.</p><ul><li>Size: 500 ml (sample)</li><li>Spray-and-wipe application</li><li>Test on a hidden area first</li></ul>','publish','open','closed','','interior-cleanser','','','2026-12-26 00:19:14','2026-12-25 19:19:14','',0,'http://localhost/shinedrive/product/interior-cleanser/',0,'product','',0);
INSERT INTO `wp_posts` VALUES (50,1,'2026-12-26 00:19:12','2026-12-25 19:19:12','<h3>Overview</h3><p>A glass cleaner for car windows and mirrors. Helps remove dust, fingerprints and road film.</p><h3>Suitable for</h3><ul><li>Windows</li><li>Windscreen (inside and outside)</li><li>Side and rear-view mirrors</li></ul><h3>Avoid using on</h3><ul><li>Tinted film edges, unless the label allows it</li><li>Hot glass in direct sunlight</li></ul><h3>Directions</h3><ol><li>Spray lightly onto the glass or onto a microfiber cloth.</li><li>Wipe in straight lines.</li><li>Turn the cloth to a dry side and buff.</li></ol><h3>Precautions</h3><ul><li>Keep out of reach of children.</li><li>Avoid contact with eyes; if contact occurs, rinse with water.</li><li>Do not swallow.</li><li>Store in a cool place away from direct sunlight.</li><li>Always read the product label before use.</li></ul><p><em>Sample product information for demonstration. Final size, ingredients, directions and safety details will be updated from the supplier label.</em></p>','Glass Cleanser','<p>Cleans vehicle windows, mirrors and windscreens for a clearer view.</p><ul><li>Size: 500 ml (sample)</li><li>Use inside and outside</li><li>Best with a microfiber cloth</li></ul>','publish','open','closed','','glass-cleanser','','','2026-12-26 00:29:11','2026-12-25 19:29:11','',0,'http://localhost/shinedrive/product/glass-cleanser/',0,'product','',0);
INSERT INTO `wp_posts` VALUES (51,1,'2026-12-26 00:19:12','2026-12-25 19:19:12','<h3>Overview</h3><p>A shampoo made for washing car bodywork. Use it for your regular weekly or bi-weekly wash to lift dust and road dirt.</p><h3>Suitable for</h3><ul><li>Car body paintwork</li><li>Bumpers and plastic exterior parts</li><li>Wheels (routine cleaning)</li></ul><h3>Avoid using on</h3><ul><li>Hot panels or in direct midday sun</li><li>Interior surfaces</li></ul><h3>Directions</h3><ol><li>Rinse the car with water to remove loose dust.</li><li>Add shampoo to a bucket of water as per the label (dilution ratio to be confirmed by supplier).</li><li>Wash from top to bottom with a microfiber cloth or mitt.</li><li>Rinse thoroughly with clean water.</li><li>Dry with a clean microfiber cloth to avoid water spots.</li></ol><h3>Precautions</h3><ul><li>Keep out of reach of children.</li><li>Avoid contact with eyes; if contact occurs, rinse with water.</li><li>Do not swallow.</li><li>Store in a cool place away from direct sunlight.</li><li>Always read the product label before use.</li></ul><p><em>Sample product information for demonstration. Final size, ingredients, directions and safety details will be updated from the supplier label.</em></p>','Car Shampoo – Exterior','<p>A car shampoo for routine exterior washing of your car body at home.</p><ul><li>Available in 500 ml and 1 Litre (sample sizes)</li><li>For bucket washing</li><li>Use with a microfiber cloth or wash mitt</li></ul>','publish','open','closed','','car-shampoo-exterior','','','2026-12-26 00:29:11','2026-12-25 19:29:11','',0,'http://localhost/shinedrive/product/car-shampoo-exterior/',0,'product','',0);
INSERT INTO `wp_posts` VALUES (52,1,'2026-12-26 00:19:12','2026-12-25 19:19:12','','Car Shampoo – Exterior - 500 ml','Size: 500 ml','publish','closed','closed','','car-shampoo-exterior-500-ml','','','2026-12-26 00:19:12','2026-12-25 19:19:12','',51,'http://localhost/shinedrive/?post_type=product_variation&p=52',0,'product_variation','',0);
INSERT INTO `wp_posts` VALUES (53,1,'2026-12-26 00:19:12','2026-12-25 19:19:12','','Car Shampoo – Exterior - 1 Litre','Size: 1 Litre','publish','closed','closed','','car-shampoo-exterior-1-litre','','','2026-12-26 00:29:11','2026-12-25 19:29:11','',51,'http://localhost/shinedrive/?post_type=product_variation&p=53',0,'product_variation','',0);
INSERT INTO `wp_posts` VALUES (54,1,'2026-12-26 00:19:13','2026-12-25 19:19:13','<h3>Overview</h3><p>A must-have accessory for every car-care routine. Use separate cloths for paintwork, glass and interior to avoid transferring dirt.</p><h3>Suitable for</h3><ul><li>Drying paintwork after a wash</li><li>Wiping glass and mirrors</li><li>Dusting dashboards and interior trim</li><li>Buffing tyre dressing or cleaners</li></ul><h3>Directions</h3><ol><li>Use a clean cloth for each area of the car.</li><li>Fold into quarters to get 8 clean sides.</li><li>Wash after use with mild detergent; do not use fabric softener.</li><li>Air dry or tumble dry on low heat.</li></ol><h3>Precautions</h3><ul><li>Keep cloths used on wheels and tyres separate from paintwork cloths.</li><li>Do not use a dropped cloth on paint until it has been washed.</li></ul><p><em>Sample product information for demonstration. Final size, ingredients, directions and safety details will be updated from the supplier label.</em></p>','Microfiber Cloth','<p>Soft, reusable microfiber cloths for washing, drying, wiping and buffing. Buy a single cloth or save with a multipack.</p><ul><li>Size: 40 × 40 cm (sample)</li><li>1, 3 or 5 pack</li><li>Machine washable</li></ul>','publish','open','closed','','microfiber-cloth','','','2026-12-26 00:19:15','2026-12-25 19:19:15','',0,'http://localhost/shinedrive/product/microfiber-cloth/',0,'product','',0);
INSERT INTO `wp_posts` VALUES (55,1,'2026-12-26 00:19:13','2026-12-25 19:19:13','','Microfiber Cloth - 1 Pack','Pack: 1 Pack','publish','closed','closed','','microfiber-cloth-1-pack','','','2026-12-26 00:19:13','2026-12-25 19:19:13','',54,'http://localhost/shinedrive/?post_type=product_variation&p=55',0,'product_variation','',0);
INSERT INTO `wp_posts` VALUES (56,1,'2026-12-26 00:19:13','2026-12-25 19:19:13','','Microfiber Cloth - 3 Pack','Pack: 3 Pack','publish','closed','closed','','microfiber-cloth-3-pack','','','2026-12-26 00:19:13','2026-12-25 19:19:13','',54,'http://localhost/shinedrive/?post_type=product_variation&p=56',0,'product_variation','',0);
INSERT INTO `wp_posts` VALUES (57,1,'2026-12-26 00:19:13','2026-12-25 19:19:13','','Microfiber Cloth - 5 Pack','Pack: 5 Pack','publish','closed','closed','','microfiber-cloth-5-pack','','','2026-12-26 00:19:13','2026-12-25 19:19:13','',54,'http://localhost/shinedrive/?post_type=product_variation&p=57',0,'product_variation','',0);
INSERT INTO `wp_posts` VALUES (58,1,'2026-12-26 00:19:14','2026-12-25 19:19:14','<h3>What\'s in the kit</h3><ul><li>Car Shampoo – Exterior, 1 Litre</li><li>Microfiber Cloth, 1 pack</li></ul><h3>Why buy the kit?</h3><p>Save compared with buying the items separately and get the right cloth to go with your shampoo.</p><p>See each product page for directions and precautions.</p><p><em>Kit contents and pricing are samples for demonstration and will be confirmed before launch.</em></p>','Exterior Wash Kit','<p>Everything you need for a proper home wash, at a bundle price.</p><ul><li>1 × Car Shampoo – Exterior (1 Litre)</li><li>1 × Microfiber Cloth</li></ul>','publish','open','closed','','exterior-wash-kit','','','2026-12-26 00:19:14','2026-12-25 19:19:14','',0,'http://localhost/shinedrive/product/exterior-wash-kit/',0,'product','',0);
INSERT INTO `wp_posts` VALUES (59,1,'2026-12-26 00:19:14','2026-12-25 19:19:14','<h3>What\'s in the kit</h3><ul><li>Interior Cleanser, 500 ml</li><li>Microfiber Cloth, 1 pack</li></ul><h3>Why buy the kit?</h3><p>A cleaner plus a dedicated interior cloth, at a lower price than buying separately.</p><p>See each product page for directions and precautions.</p><p><em>Kit contents and pricing are samples for demonstration and will be confirmed before launch.</em></p>','Interior Care Kit','<p>A simple bundle to keep your dashboard and cabin trim clean.</p><ul><li>1 × Interior Cleanser (500 ml)</li><li>1 × Microfiber Cloth</li></ul>','publish','open','closed','','interior-care-kit','','','2026-12-26 00:19:14','2026-12-25 19:19:14','',0,'http://localhost/shinedrive/product/interior-care-kit/',0,'product','',0);
INSERT INTO `wp_posts` VALUES (60,1,'2026-12-26 00:19:14','2026-12-25 19:19:14','<h3>What\'s in the kit</h3><ul><li>Car Shampoo – Exterior, 1 Litre</li><li>All Purpose Cleaner, 500 ml</li><li>Interior Cleanser, 500 ml</li><li>Glass Cleanser, 500 ml</li><li>Tyre Polisher, 500 ml</li><li>Microfiber Cloth, 3 pack</li></ul><h3>Who is it for?</h3><p>New car owners, first-time home washers, or anyone who wants one simple order that covers the whole car. Also makes a practical gift.</p><p>See each product page for directions and precautions.</p><p><em>Kit contents and pricing are samples for demonstration and will be confirmed before launch.</em></p>','Complete Car Care Kit','<p>Our full set for exterior, interior, glass and tyres — the easiest way to start caring for your car at home.</p><ul><li>Car Shampoo (1 L), All Purpose Cleaner, Interior Cleanser, Glass Cleanser, Tyre Polisher</li><li>Microfiber Cloth 3-pack</li><li>Save Rs 595 vs buying separately (sample)</li></ul>','publish','open','closed','','complete-car-care-kit','','','2026-12-26 01:54:55','2026-12-25 20:54:55','',0,'http://localhost/shinedrive/product/complete-car-care-kit/',0,'product','',0);
INSERT INTO `wp_posts` VALUES (61,1,'2026-12-26 00:22:38','2026-12-25 19:22:38','<div class=\"sd-form\">\n<label> Your name *\n    [text* your-name autocomplete:name placeholder \"e.g. Ali Khan\"] </label>\n\n<label> Phone / WhatsApp *\n    [tel* your-phone placeholder \"03XX XXXXXXX\"] </label>\n\n<label> Email (optional)\n    [email your-email autocomplete:email] </label>\n\n<label> Subject\n    [select your-subject \"Product question\" \"Order status\" \"Bulk / wholesale enquiry\" \"Other\"] </label>\n\n<label> Your message *\n    [textarea* your-message placeholder \"How can we help?\"] </label>\n\n[submit \"Send Message\"]\n</div>\n1\n[ShineDrive] [your-subject] from [your-name]\nShineDrive Website <wordpress@shinedrive.pk>\n[_site_admin_email]\nName: [your-name]\nPhone: [your-phone]\nEmail: [your-email]\nSubject: [your-subject]\n\nMessage:\n[your-message]\n\n-- \nSent from the ShineDrive contact form\nReply-To: [your-email]\n\n\n\n\n[_site_title] \"[your-subject]\"\n[_site_title] <admin@shinedrive.local>\nMessage Body:\n[your-message]\n\n-- \nThis email is a receipt for your contact form submission on our website ([_site_title] [_site_url]) in which your email address was used. If that was not you, please ignore this message.\n[your-email]\nReply-To: [_site_admin_email]\n\n0\n0\nThank you! Your message has been sent. We will reply on WhatsApp or phone soon.\nThere was an error trying to send your message. Please try again later.\nOne or more fields have an error. Please check and try again.\nThere was an error trying to send your message. Please try again later.\nYou must accept the terms and conditions before sending your message.\nPlease fill out this field.\nThis field has a too long input.\nThis field has a too short input.\nThere was an unknown error uploading the file.\nYou are not allowed to upload files of this type.\nThe uploaded file is too large.\nThere was an error uploading the file.\nPlease enter a date in YYYY-MM-DD format.\nThis field has a too early date.\nThis field has a too late date.\nPlease enter a number.\nThis field has a too small number.\nThis field has a too large number.\nThe answer to the quiz is incorrect.\nYour entered code is incorrect.\nPlease enter an email address.\nPlease enter a URL.\nPlease enter a telephone number.','ShineDrive Contact Form','','publish','closed','closed','','shinedrive-contact-form','','','2026-12-26 00:22:38','2026-12-25 19:22:38','',0,'http://localhost/shinedrive/?post_type=wpcf7_contact_form&#038;p=61',0,'wpcf7_contact_form','',0);
INSERT INTO `wp_posts` VALUES (62,1,'2026-12-26 00:22:38','2026-12-25 19:22:38','<!-- wp:group {\"align\":\"full\",\"className\":\"sd-hero\",\"layout\":{\"type\":\"constrained\"}} -->\n<div class=\"wp-block-group alignfull sd-hero\"><!-- wp:columns {\"verticalAlignment\":\"center\",\"className\":\"sd-hero-cols\"} -->\n<div class=\"wp-block-columns are-vertically-aligned-center sd-hero-cols\"><!-- wp:column {\"verticalAlignment\":\"center\",\"width\":\"52%\"} -->\n<div class=\"wp-block-column is-vertically-aligned-center\" style=\"flex-basis:52%\"><!-- wp:paragraph {\"className\":\"sd-eyebrow\"} -->\n<p class=\"sd-eyebrow\">Car care products &middot; Delivered in Lahore</p>\n<!-- /wp:paragraph -->\n<!-- wp:heading {\"level\":1,\"className\":\"sd-hero-title\"} -->\n<h1 class=\"wp-block-heading sd-hero-title\">Showroom shine, washed at home.</h1>\n<!-- /wp:heading -->\n<!-- wp:paragraph {\"className\":\"sd-hero-text\"} -->\n<p class=\"sd-hero-text\">Car shampoo, interior and glass cleaners, tyre polish and microfiber cloths — simple products for keeping your car clean, with Cash on Delivery across Lahore.</p>\n<!-- /wp:paragraph -->\n<!-- wp:buttons -->\n<div class=\"wp-block-buttons\"><!-- wp:button -->\n<div class=\"wp-block-button\"><a class=\"wp-block-button__link wp-element-button\" href=\"http://localhost/shinedrive/shop/\">Shop Now</a></div>\n<!-- /wp:button -->\n<!-- wp:button {\"className\":\"is-style-outline\"} -->\n<div class=\"wp-block-button is-style-outline\"><a class=\"wp-block-button__link wp-element-button\" href=\"http://localhost/shinedrive/product-category/car-care-kits/\">View Car Care Kits</a></div>\n<!-- /wp:button -->\n</div>\n<!-- /wp:buttons -->\n<!-- wp:paragraph {\"className\":\"sd-hero-points\"} -->\n<p class=\"sd-hero-points\">✓ Cash on Delivery &nbsp;&nbsp; ✓ WhatsApp support &nbsp;&nbsp; ✓ Easy returns</p>\n<!-- /wp:paragraph -->\n</div>\n<!-- /wp:column -->\n<!-- wp:column {\"verticalAlignment\":\"center\",\"width\":\"48%\"} -->\n<div class=\"wp-block-column is-vertically-aligned-center\" style=\"flex-basis:48%\"><!-- wp:image {\"id\":33,\"sizeSlug\":\"full\",\"linkDestination\":\"none\"} -->\n<figure class=\"wp-block-image size-full\"><img src=\"http://localhost/shinedrive/wp-content/uploads/2026/12/hero-lineup.png\" alt=\"ShineDrive car care product range\" class=\"wp-image-33\"/></figure>\n<!-- /wp:image -->\n</div>\n<!-- /wp:column -->\n</div>\n<!-- /wp:columns -->\n</div>\n<!-- /wp:group -->\n<!-- wp:group {\"align\":\"full\",\"className\":\"sd-trust\",\"layout\":{\"type\":\"constrained\"}} -->\n<div class=\"wp-block-group alignfull sd-trust\"><!-- wp:columns {\"className\":\"sd-trust-cols\"} -->\n<div class=\"wp-block-columns sd-trust-cols\"><!-- wp:column -->\n<div class=\"wp-block-column\"><!-- wp:paragraph {\"className\":\"sd-trust-icon\"} -->\n<p class=\"sd-trust-icon\">💵</p>\n<!-- /wp:paragraph -->\n<!-- wp:heading {\"level\":3} -->\n<h3 class=\"wp-block-heading\">Cash on Delivery</h3>\n<!-- /wp:heading -->\n<!-- wp:paragraph -->\n<p>Pay when your order arrives.</p>\n<!-- /wp:paragraph -->\n</div>\n<!-- /wp:column -->\n<!-- wp:column -->\n<div class=\"wp-block-column\"><!-- wp:paragraph {\"className\":\"sd-trust-icon\"} -->\n<p class=\"sd-trust-icon\">🚚</p>\n<!-- /wp:paragraph -->\n<!-- wp:heading {\"level\":3} -->\n<h3 class=\"wp-block-heading\">Lahore Delivery</h3>\n<!-- /wp:heading -->\n<!-- wp:paragraph -->\n<p>Other cities via courier.</p>\n<!-- /wp:paragraph -->\n</div>\n<!-- /wp:column -->\n<!-- wp:column -->\n<div class=\"wp-block-column\"><!-- wp:paragraph {\"className\":\"sd-trust-icon\"} -->\n<p class=\"sd-trust-icon\">↩️</p>\n<!-- /wp:paragraph -->\n<!-- wp:heading {\"level\":3} -->\n<h3 class=\"wp-block-heading\">Easy Returns</h3>\n<!-- /wp:heading -->\n<!-- wp:paragraph -->\n<p>Unopened items, see policy.</p>\n<!-- /wp:paragraph -->\n</div>\n<!-- /wp:column -->\n<!-- wp:column -->\n<div class=\"wp-block-column\"><!-- wp:paragraph {\"className\":\"sd-trust-icon\"} -->\n<p class=\"sd-trust-icon\">💬</p>\n<!-- /wp:paragraph -->\n<!-- wp:heading {\"level\":3} -->\n<h3 class=\"wp-block-heading\">WhatsApp Support</h3>\n<!-- /wp:heading -->\n<!-- wp:paragraph -->\n<p>Questions? Message us.</p>\n<!-- /wp:paragraph -->\n</div>\n<!-- /wp:column -->\n</div>\n<!-- /wp:columns -->\n</div>\n<!-- /wp:group -->\n<!-- wp:group {\"align\":\"full\",\"className\":\"sd-section\",\"layout\":{\"type\":\"constrained\"}} -->\n<div class=\"wp-block-group alignfull sd-section\"><!-- wp:paragraph {\"className\":\"sd-eyebrow sd-center\"} -->\n<p class=\"sd-eyebrow sd-center\">Shop by category</p>\n<!-- /wp:paragraph -->\n<!-- wp:heading {\"className\":\"sd-center\"} -->\n<h2 class=\"wp-block-heading sd-center\">Everything your car needs, inside and out</h2>\n<!-- /wp:heading -->\n<!-- wp:spacer {\"height\":\"20px\"} -->\n<div style=\"height:20px\" aria-hidden=\"true\" class=\"wp-block-spacer\"></div>\n<!-- /wp:spacer -->\n<!-- wp:columns {\"className\":\"sd-tiles\"} -->\n<div class=\"wp-block-columns sd-tiles\"><!-- wp:column {\"className\":\"sd-tile\"} -->\n<div class=\"wp-block-column sd-tile\"><!-- wp:image {\"id\":24,\"sizeSlug\":\"full\",\"linkDestination\":\"custom\",\"className\":\"sd-tile-img\"} -->\n<figure class=\"wp-block-image size-full sd-tile-img\"><a href=\"http://localhost/shinedrive/product-category/exterior-care/\"><img src=\"http://localhost/shinedrive/wp-content/uploads/2026/12/cat-exterior.png\" alt=\"Exterior Care\" class=\"wp-image-24\"/></a></figure>\n<!-- /wp:image -->\n<!-- wp:heading {\"level\":3,\"className\":\"sd-tile-title\"} -->\n<h3 class=\"wp-block-heading sd-tile-title\"><a href=\"http://localhost/shinedrive/product-category/exterior-care/\">Exterior Care</a></h3>\n<!-- /wp:heading -->\n<!-- wp:paragraph {\"className\":\"sd-tile-text\"} -->\n<p class=\"sd-tile-text\">Shampoo &amp; body cleaning</p>\n<!-- /wp:paragraph -->\n</div>\n<!-- /wp:column -->\n<!-- wp:column {\"className\":\"sd-tile\"} -->\n<div class=\"wp-block-column sd-tile\"><!-- wp:image {\"id\":26,\"sizeSlug\":\"full\",\"linkDestination\":\"custom\",\"className\":\"sd-tile-img\"} -->\n<figure class=\"wp-block-image size-full sd-tile-img\"><a href=\"http://localhost/shinedrive/product-category/interior-care/\"><img src=\"http://localhost/shinedrive/wp-content/uploads/2026/12/cat-interior.png\" alt=\"Interior Care\" class=\"wp-image-26\"/></a></figure>\n<!-- /wp:image -->\n<!-- wp:heading {\"level\":3,\"className\":\"sd-tile-title\"} -->\n<h3 class=\"wp-block-heading sd-tile-title\"><a href=\"http://localhost/shinedrive/product-category/interior-care/\">Interior Care</a></h3>\n<!-- /wp:heading -->\n<!-- wp:paragraph {\"className\":\"sd-tile-text\"} -->\n<p class=\"sd-tile-text\">Dashboard &amp; trim</p>\n<!-- /wp:paragraph -->\n</div>\n<!-- /wp:column -->\n<!-- wp:column {\"className\":\"sd-tile\"} -->\n<div class=\"wp-block-column sd-tile\"><!-- wp:image {\"id\":25,\"sizeSlug\":\"full\",\"linkDestination\":\"custom\",\"className\":\"sd-tile-img\"} -->\n<figure class=\"wp-block-image size-full sd-tile-img\"><a href=\"http://localhost/shinedrive/product-category/glass-care/\"><img src=\"http://localhost/shinedrive/wp-content/uploads/2026/12/cat-glass.png\" alt=\"Glass Care\" class=\"wp-image-25\"/></a></figure>\n<!-- /wp:image -->\n<!-- wp:heading {\"level\":3,\"className\":\"sd-tile-title\"} -->\n<h3 class=\"wp-block-heading sd-tile-title\"><a href=\"http://localhost/shinedrive/product-category/glass-care/\">Glass Care</a></h3>\n<!-- /wp:heading -->\n<!-- wp:paragraph {\"className\":\"sd-tile-text\"} -->\n<p class=\"sd-tile-text\">Windows &amp; mirrors</p>\n<!-- /wp:paragraph -->\n</div>\n<!-- /wp:column -->\n</div>\n<!-- /wp:columns -->\n<!-- wp:columns {\"className\":\"sd-tiles\"} -->\n<div class=\"wp-block-columns sd-tiles\"><!-- wp:column {\"className\":\"sd-tile\"} -->\n<div class=\"wp-block-column sd-tile\"><!-- wp:image {\"id\":28,\"sizeSlug\":\"full\",\"linkDestination\":\"custom\",\"className\":\"sd-tile-img\"} -->\n<figure class=\"wp-block-image size-full sd-tile-img\"><a href=\"http://localhost/shinedrive/product-category/tyre-care/\"><img src=\"http://localhost/shinedrive/wp-content/uploads/2026/12/cat-tyre.png\" alt=\"Tyre Care\" class=\"wp-image-28\"/></a></figure>\n<!-- /wp:image -->\n<!-- wp:heading {\"level\":3,\"className\":\"sd-tile-title\"} -->\n<h3 class=\"wp-block-heading sd-tile-title\"><a href=\"http://localhost/shinedrive/product-category/tyre-care/\">Tyre Care</a></h3>\n<!-- /wp:heading -->\n<!-- wp:paragraph {\"className\":\"sd-tile-text\"} -->\n<p class=\"sd-tile-text\">Sidewall finish</p>\n<!-- /wp:paragraph -->\n</div>\n<!-- /wp:column -->\n<!-- wp:column {\"className\":\"sd-tile\"} -->\n<div class=\"wp-block-column sd-tile\"><!-- wp:image {\"id\":23,\"sizeSlug\":\"full\",\"linkDestination\":\"custom\",\"className\":\"sd-tile-img\"} -->\n<figure class=\"wp-block-image size-full sd-tile-img\"><a href=\"http://localhost/shinedrive/product-category/cleaning-accessories/\"><img src=\"http://localhost/shinedrive/wp-content/uploads/2026/12/cat-accessories.png\" alt=\"Accessories\" class=\"wp-image-23\"/></a></figure>\n<!-- /wp:image -->\n<!-- wp:heading {\"level\":3,\"className\":\"sd-tile-title\"} -->\n<h3 class=\"wp-block-heading sd-tile-title\"><a href=\"http://localhost/shinedrive/product-category/cleaning-accessories/\">Accessories</a></h3>\n<!-- /wp:heading -->\n<!-- wp:paragraph {\"className\":\"sd-tile-text\"} -->\n<p class=\"sd-tile-text\">Microfiber cloths</p>\n<!-- /wp:paragraph -->\n</div>\n<!-- /wp:column -->\n<!-- wp:column {\"className\":\"sd-tile\"} -->\n<div class=\"wp-block-column sd-tile\"><!-- wp:image {\"id\":27,\"sizeSlug\":\"full\",\"linkDestination\":\"custom\",\"className\":\"sd-tile-img\"} -->\n<figure class=\"wp-block-image size-full sd-tile-img\"><a href=\"http://localhost/shinedrive/product-category/car-care-kits/\"><img src=\"http://localhost/shinedrive/wp-content/uploads/2026/12/cat-kits.png\" alt=\"Car Care Kits\" class=\"wp-image-27\"/></a></figure>\n<!-- /wp:image -->\n<!-- wp:heading {\"level\":3,\"className\":\"sd-tile-title\"} -->\n<h3 class=\"wp-block-heading sd-tile-title\"><a href=\"http://localhost/shinedrive/product-category/car-care-kits/\">Car Care Kits</a></h3>\n<!-- /wp:heading -->\n<!-- wp:paragraph {\"className\":\"sd-tile-text\"} -->\n<p class=\"sd-tile-text\">Bundles that save</p>\n<!-- /wp:paragraph -->\n</div>\n<!-- /wp:column -->\n</div>\n<!-- /wp:columns -->\n</div>\n<!-- /wp:group -->\n<!-- wp:group {\"align\":\"full\",\"className\":\"sd-section sd-section-alt\",\"layout\":{\"type\":\"constrained\"}} -->\n<div class=\"wp-block-group alignfull sd-section sd-section-alt\"><!-- wp:paragraph {\"className\":\"sd-eyebrow sd-center\"} -->\n<p class=\"sd-eyebrow sd-center\">Featured products</p>\n<!-- /wp:paragraph -->\n<!-- wp:heading {\"className\":\"sd-center\"} -->\n<h2 class=\"wp-block-heading sd-center\">Start with the essentials</h2>\n<!-- /wp:heading -->\n<!-- wp:spacer {\"height\":\"10px\"} -->\n<div style=\"height:10px\" aria-hidden=\"true\" class=\"wp-block-spacer\"></div>\n<!-- /wp:spacer -->\n<!-- wp:woocommerce/handpicked-products {\"columns\":4,\"products\":[51,54,50,49],\"orderby\":\"menu_order\"} /-->\n<!-- wp:buttons {\"layout\":{\"type\":\"flex\",\"justifyContent\":\"center\"}} -->\n<div class=\"wp-block-buttons\"><!-- wp:button {\"className\":\"is-style-outline\"} -->\n<div class=\"wp-block-button is-style-outline\"><a class=\"wp-block-button__link wp-element-button\" href=\"http://localhost/shinedrive/shop/\">View All Products</a></div>\n<!-- /wp:button -->\n</div>\n<!-- /wp:buttons -->\n</div>\n<!-- /wp:group -->\n<!-- wp:group {\"align\":\"full\",\"className\":\"sd-promo\",\"layout\":{\"type\":\"constrained\"}} -->\n<div class=\"wp-block-group alignfull sd-promo\"><!-- wp:columns {\"verticalAlignment\":\"center\"} -->\n<div class=\"wp-block-columns are-vertically-aligned-center\"><!-- wp:column {\"verticalAlignment\":\"center\",\"width\":\"50%\"} -->\n<div class=\"wp-block-column is-vertically-aligned-center\" style=\"flex-basis:50%\"><!-- wp:paragraph {\"className\":\"sd-eyebrow\"} -->\n<p class=\"sd-eyebrow\">Bundle &amp; save</p>\n<!-- /wp:paragraph -->\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Car care kits — one order, whole car covered</h2>\n<!-- /wp:heading -->\n<!-- wp:paragraph -->\n<p>Our kits put the right products and microfiber cloths together at a lower price than buying separately. A simple way to start washing your car at home — and a practical gift.</p>\n<!-- /wp:paragraph -->\n<!-- wp:list -->\n<ul class=\"wp-block-list\"><!-- wp:list-item -->\n<li>Exterior Wash Kit — shampoo + cloth</li>\n<!-- /wp:list-item -->\n<!-- wp:list-item -->\n<li>Interior Care Kit — cleanser + cloth</li>\n<!-- /wp:list-item -->\n<!-- wp:list-item -->\n<li>Complete Car Care Kit — 5 products + 3 cloths</li>\n<!-- /wp:list-item -->\n</ul>\n<!-- /wp:list -->\n<!-- wp:buttons -->\n<div class=\"wp-block-buttons\"><!-- wp:button -->\n<div class=\"wp-block-button\"><a class=\"wp-block-button__link wp-element-button\" href=\"http://localhost/shinedrive/product-category/car-care-kits/\">Shop Kits</a></div>\n<!-- /wp:button -->\n</div>\n<!-- /wp:buttons -->\n</div>\n<!-- /wp:column -->\n<!-- wp:column {\"verticalAlignment\":\"center\",\"width\":\"50%\"} -->\n<div class=\"wp-block-column is-vertically-aligned-center\" style=\"flex-basis:50%\"><!-- wp:image {\"id\":37,\"sizeSlug\":\"full\",\"linkDestination\":\"none\"} -->\n<figure class=\"wp-block-image size-full\"><img src=\"http://localhost/shinedrive/wp-content/uploads/2026/12/kits-promo.png\" alt=\"ShineDrive Complete Car Care Kit\" class=\"wp-image-37\"/></figure>\n<!-- /wp:image -->\n</div>\n<!-- /wp:column -->\n</div>\n<!-- /wp:columns -->\n</div>\n<!-- /wp:group -->\n<!-- wp:group {\"align\":\"full\",\"className\":\"sd-section\",\"layout\":{\"type\":\"constrained\"}} -->\n<div class=\"wp-block-group alignfull sd-section\"><!-- wp:heading {\"className\":\"sd-center\"} -->\n<h2 class=\"wp-block-heading sd-center\">Our car care kits</h2>\n<!-- /wp:heading -->\n<!-- wp:spacer {\"height\":\"10px\"} -->\n<div style=\"height:10px\" aria-hidden=\"true\" class=\"wp-block-spacer\"></div>\n<!-- /wp:spacer -->\n<!-- wp:woocommerce/handpicked-products {\"columns\":3,\"products\":[58,59,60],\"orderby\":\"menu_order\"} /-->\n</div>\n<!-- /wp:group -->\n<!-- wp:group {\"align\":\"full\",\"className\":\"sd-section sd-section-alt\",\"layout\":{\"type\":\"constrained\"}} -->\n<div class=\"wp-block-group alignfull sd-section sd-section-alt\"><!-- wp:paragraph {\"className\":\"sd-eyebrow sd-center\"} -->\n<p class=\"sd-eyebrow sd-center\">How it works</p>\n<!-- /wp:paragraph -->\n<!-- wp:heading {\"className\":\"sd-center\"} -->\n<h2 class=\"wp-block-heading sd-center\">Clean car in three simple steps</h2>\n<!-- /wp:heading -->\n<!-- wp:spacer {\"height\":\"10px\"} -->\n<div style=\"height:10px\" aria-hidden=\"true\" class=\"wp-block-spacer\"></div>\n<!-- /wp:spacer -->\n<!-- wp:columns -->\n<div class=\"wp-block-columns\"><!-- wp:column {\"className\":\"sd-step\"} -->\n<div class=\"wp-block-column sd-step\"><!-- wp:paragraph {\"className\":\"sd-step-num\"} -->\n<p class=\"sd-step-num\">1</p>\n<!-- /wp:paragraph -->\n<!-- wp:heading {\"level\":3} -->\n<h3 class=\"wp-block-heading\">Choose your products</h3>\n<!-- /wp:heading -->\n<!-- wp:paragraph -->\n<p>Pick single products or a ready-made kit for exterior, interior, glass and tyres.</p>\n<!-- /wp:paragraph -->\n</div>\n<!-- /wp:column -->\n<!-- wp:column {\"className\":\"sd-step\"} -->\n<div class=\"wp-block-column sd-step\"><!-- wp:paragraph {\"className\":\"sd-step-num\"} -->\n<p class=\"sd-step-num\">2</p>\n<!-- /wp:paragraph -->\n<!-- wp:heading {\"level\":3} -->\n<h3 class=\"wp-block-heading\">Order &amp; pay on delivery</h3>\n<!-- /wp:heading -->\n<!-- wp:paragraph -->\n<p>Check out in a minute and pay cash when the parcel reaches your door.</p>\n<!-- /wp:paragraph -->\n</div>\n<!-- /wp:column -->\n<!-- wp:column {\"className\":\"sd-step\"} -->\n<div class=\"wp-block-column sd-step\"><!-- wp:paragraph {\"className\":\"sd-step-num\"} -->\n<p class=\"sd-step-num\">3</p>\n<!-- /wp:paragraph -->\n<!-- wp:heading {\"level\":3} -->\n<h3 class=\"wp-block-heading\">Wash at home</h3>\n<!-- /wp:heading -->\n<!-- wp:paragraph -->\n<p>Follow the simple directions on each product page and enjoy a clean car.</p>\n<!-- /wp:paragraph -->\n</div>\n<!-- /wp:column -->\n</div>\n<!-- /wp:columns -->\n</div>\n<!-- /wp:group -->\n<!-- wp:group {\"align\":\"full\",\"className\":\"sd-section sd-narrow\",\"layout\":{\"type\":\"constrained\"}} -->\n<div class=\"wp-block-group alignfull sd-section sd-narrow\"><!-- wp:heading {\"className\":\"sd-center\"} -->\n<h2 class=\"wp-block-heading sd-center\">Frequently asked questions</h2>\n<!-- /wp:heading -->\n<!-- wp:spacer {\"height\":\"10px\"} -->\n<div style=\"height:10px\" aria-hidden=\"true\" class=\"wp-block-spacer\"></div>\n<!-- /wp:spacer -->\n<!-- wp:details {\"className\":\"sd-faq\"} -->\n<details class=\"wp-block-details sd-faq\"><summary>Do you offer Cash on Delivery?</summary><!-- wp:paragraph -->\n<p>Yes. Cash on Delivery is available on all orders. Please keep the exact amount ready when your parcel arrives.</p>\n<!-- /wp:paragraph -->\n</details>\n<!-- /wp:details -->\n<!-- wp:details {\"className\":\"sd-faq\"} -->\n<details class=\"wp-block-details sd-faq\"><summary>Which areas do you deliver to?</summary><!-- wp:paragraph -->\n<p>We are starting in Lahore. Orders from other cities in Pakistan can be sent by courier — the delivery charge is shown at checkout.</p>\n<!-- /wp:paragraph -->\n</details>\n<!-- /wp:details -->\n<!-- wp:details {\"className\":\"sd-faq\"} -->\n<details class=\"wp-block-details sd-faq\"><summary>How do I know which product to use?</summary><!-- wp:paragraph -->\n<p>Each product page lists suitable surfaces, directions and precautions. You can also message us on WhatsApp and we will help you choose.</p>\n<!-- /wp:paragraph -->\n</details>\n<!-- /wp:details -->\n<!-- wp:buttons {\"layout\":{\"type\":\"flex\",\"justifyContent\":\"center\"}} -->\n<div class=\"wp-block-buttons\"><!-- wp:button {\"className\":\"is-style-outline\"} -->\n<div class=\"wp-block-button is-style-outline\"><a class=\"wp-block-button__link wp-element-button\" href=\"http://localhost/shinedrive/faq/\">See all FAQs</a></div>\n<!-- /wp:button -->\n</div>\n<!-- /wp:buttons -->\n</div>\n<!-- /wp:group -->\n<!-- wp:group {\"align\":\"full\",\"className\":\"sd-cta\",\"layout\":{\"type\":\"constrained\"}} -->\n<div class=\"wp-block-group alignfull sd-cta\"><!-- wp:heading {\"className\":\"sd-center\"} -->\n<h2 class=\"wp-block-heading sd-center\">Not sure what to order?</h2>\n<!-- /wp:heading -->\n<!-- wp:paragraph {\"className\":\"sd-center\"} -->\n<p class=\"sd-center\">Message us on WhatsApp and we will help you pick the right products for your car.</p>\n<!-- /wp:paragraph -->\n<!-- wp:buttons {\"layout\":{\"type\":\"flex\",\"justifyContent\":\"center\"}} -->\n<div class=\"wp-block-buttons\"><!-- wp:button -->\n<div class=\"wp-block-button\"><a class=\"wp-block-button__link wp-element-button\" href=\"https://wa.me/923000000000?text=Hi%20ShineDrive%2C%20I%20want%20to%20place%20an%20order\">Chat on WhatsApp</a></div>\n<!-- /wp:button -->\n<!-- wp:button {\"className\":\"is-style-outline\"} -->\n<div class=\"wp-block-button is-style-outline\"><a class=\"wp-block-button__link wp-element-button\" href=\"http://localhost/shinedrive/contact-us/\">Contact Us</a></div>\n<!-- /wp:button -->\n</div>\n<!-- /wp:buttons -->\n</div>\n<!-- /wp:group -->\n','Home','','publish','closed','closed','','home','','','2026-12-26 00:22:38','2026-12-25 19:22:38','',0,'http://localhost/shinedrive/home/',0,'page','',0);
INSERT INTO `wp_posts` VALUES (63,1,'2026-12-26 00:22:38','2026-12-25 19:22:38','<!-- wp:image {\"id\":15,\"sizeSlug\":\"full\",\"linkDestination\":\"none\"} -->\n<figure class=\"wp-block-image size-full\"><img src=\"http://localhost/shinedrive/wp-content/uploads/2026/12/about-lineup.png\" alt=\"ShineDrive car care product range\" class=\"wp-image-15\"/></figure>\n<!-- /wp:image -->\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Practical car care, made simple</h2>\n<!-- /wp:heading -->\n<!-- wp:paragraph -->\n<p>ShineDrive is an online store for everyday car cleaning products, starting in Lahore. We focus on a small, easy-to-understand range that helps car owners wash and look after their cars at home — exterior, interior, glass and tyres.</p>\n<!-- /wp:paragraph -->\n<!-- wp:paragraph -->\n<p>Many people in Lahore wash their cars themselves, but finding the right products often means visiting several shops, guessing what to buy, or settling for whatever is available. We want to make that easier: clear products, clear instructions and delivery to your door.</p>\n<!-- /wp:paragraph -->\n<!-- wp:heading {\"level\":3} -->\n<h3 class=\"wp-block-heading\">What we sell</h3>\n<!-- /wp:heading -->\n<!-- wp:list -->\n<ul class=\"wp-block-list\"><!-- wp:list-item -->\n<li>Car Shampoo for routine exterior washing</li>\n<!-- /wp:list-item -->\n<!-- wp:list-item -->\n<li>Interior Cleanser for dashboard and trim</li>\n<!-- /wp:list-item -->\n<!-- wp:list-item -->\n<li>Glass Cleanser for windows and mirrors</li>\n<!-- /wp:list-item -->\n<!-- wp:list-item -->\n<li>Tyre Polisher for a finished sidewall look</li>\n<!-- /wp:list-item -->\n<!-- wp:list-item -->\n<li>All Purpose Cleaner for everyday grime</li>\n<!-- /wp:list-item -->\n<!-- wp:list-item -->\n<li>Microfiber Cloths and money-saving kits</li>\n<!-- /wp:list-item -->\n</ul>\n<!-- /wp:list -->\n<!-- wp:heading {\"level\":3} -->\n<h3 class=\"wp-block-heading\">How we work</h3>\n<!-- /wp:heading -->\n<!-- wp:list -->\n<ul class=\"wp-block-list\"><!-- wp:list-item -->\n<li><strong>Careful sourcing:</strong> we compare suppliers on quality, labels and reliability before listing a product.</li>\n<!-- /wp:list-item -->\n<!-- wp:list-item -->\n<li><strong>Honest information:</strong> product pages show directions and precautions from the product label — no exaggerated claims.</li>\n<!-- /wp:list-item -->\n<!-- wp:list-item -->\n<li><strong>Easy ordering:</strong> simple checkout and Cash on Delivery.</li>\n<!-- /wp:list-item -->\n<!-- wp:list-item -->\n<li><strong>Real support:</strong> message us on WhatsApp with any question before or after you order.</li>\n<!-- /wp:list-item -->\n</ul>\n<!-- /wp:list -->\n<!-- wp:heading {\"level\":3} -->\n<h3 class=\"wp-block-heading\">Where we are going</h3>\n<!-- /wp:heading -->\n<!-- wp:paragraph -->\n<p>We are starting with Lahore and a focused range. Over time we plan to add more detailing products, expand delivery to more cities, and develop our own consistent product line.</p>\n<!-- /wp:paragraph -->\n<!-- wp:buttons -->\n<div class=\"wp-block-buttons\"><!-- wp:button -->\n<div class=\"wp-block-button\"><a class=\"wp-block-button__link wp-element-button\" href=\"http://localhost/shinedrive/shop/\">Shop Products</a></div>\n<!-- /wp:button -->\n<!-- wp:button {\"className\":\"is-style-outline\"} -->\n<div class=\"wp-block-button is-style-outline\"><a class=\"wp-block-button__link wp-element-button\" href=\"http://localhost/shinedrive/contact-us/\">Contact Us</a></div>\n<!-- /wp:button -->\n</div>\n<!-- /wp:buttons -->\n','About Us','','publish','closed','closed','','about-us','','','2026-12-26 00:22:38','2026-12-25 19:22:38','',0,'http://localhost/shinedrive/about-us/',0,'page','',0);
INSERT INTO `wp_posts` VALUES (64,1,'2026-12-26 00:22:38','2026-12-25 19:22:38','<!-- wp:paragraph -->\n<p>Have a question about a product or your order? Send us a message or reach us directly on WhatsApp.</p>\n<!-- /wp:paragraph -->\n<!-- wp:columns -->\n<div class=\"wp-block-columns\"><!-- wp:column {\"width\":\"40%\",\"className\":\"sd-contact-info\"} -->\n<div class=\"wp-block-column sd-contact-info\" style=\"flex-basis:40%\"><!-- wp:heading {\"level\":3} -->\n<h3 class=\"wp-block-heading\">Get in touch</h3>\n<!-- /wp:heading -->\n<!-- wp:paragraph -->\n<p><strong>WhatsApp:</strong> <a href=\"https://wa.me/923000000000?text=Hi%20ShineDrive%2C%20I%20want%20to%20place%20an%20order\">+92 300 0000000</a></p>\n<!-- /wp:paragraph -->\n<!-- wp:paragraph -->\n<p><strong>Phone:</strong> <a href=\"tel:+923000000000\">+92 300 0000000</a></p>\n<!-- /wp:paragraph -->\n<!-- wp:paragraph -->\n<p><strong>Email:</strong> <a href=\"mailto:hello@shinedrive.pk\">hello@shinedrive.pk</a></p>\n<!-- /wp:paragraph -->\n<!-- wp:paragraph -->\n<p><strong>Location:</strong> Lahore, Pakistan (online store)</p>\n<!-- /wp:paragraph -->\n<!-- wp:paragraph -->\n<p><strong>Hours:</strong> Monday – Saturday, 10:00 am – 7:00 pm</p>\n<!-- /wp:paragraph -->\n<!-- wp:heading {\"level\":3} -->\n<h3 class=\"wp-block-heading\">Follow us</h3>\n<!-- /wp:heading -->\n<!-- wp:paragraph -->\n<p><a href=\"https://instagram.com/\">Instagram</a> &nbsp;·&nbsp; <a href=\"https://facebook.com/\">Facebook</a> &nbsp;·&nbsp; <a href=\"https://tiktok.com/\">TikTok</a></p>\n<!-- /wp:paragraph -->\n<!-- wp:buttons -->\n<div class=\"wp-block-buttons\"><!-- wp:button -->\n<div class=\"wp-block-button\"><a class=\"wp-block-button__link wp-element-button\" href=\"https://wa.me/923000000000?text=Hi%20ShineDrive%2C%20I%20want%20to%20place%20an%20order\">Chat on WhatsApp</a></div>\n<!-- /wp:button -->\n</div>\n<!-- /wp:buttons -->\n<!-- wp:paragraph {\"className\":\"sd-notice\"} -->\n<p class=\"sd-notice\">Contact details above are placeholders and will be updated before launch.</p>\n<!-- /wp:paragraph -->\n</div>\n<!-- /wp:column -->\n<!-- wp:column {\"width\":\"60%\",\"className\":\"sd-contact-form\"} -->\n<div class=\"wp-block-column sd-contact-form\" style=\"flex-basis:60%\"><!-- wp:heading {\"level\":3} -->\n<h3 class=\"wp-block-heading\">Send us a message</h3>\n<!-- /wp:heading -->\n<!-- wp:shortcode -->\n[contact-form-7 id=\"42046ee\" title=\"ShineDrive Contact Form\"]\n<!-- /wp:shortcode -->\n</div>\n<!-- /wp:column -->\n</div>\n<!-- /wp:columns -->\n','Contact Us','','publish','closed','closed','','contact-us','','','2026-12-26 00:22:38','2026-12-25 19:22:38','',0,'http://localhost/shinedrive/contact-us/',0,'page','',0);
INSERT INTO `wp_posts` VALUES (65,1,'2026-12-26 00:22:38','2026-12-25 19:22:38','<!-- wp:paragraph -->\n<p>Answers to common questions about ordering, delivery, payment and using our products.</p>\n<!-- /wp:paragraph -->\n<!-- wp:heading {\"level\":3} -->\n<h3 class=\"wp-block-heading\">Ordering</h3>\n<!-- /wp:heading -->\n<!-- wp:details {\"className\":\"sd-faq\"} -->\n<details class=\"wp-block-details sd-faq\"><summary>How do I place an order?</summary><!-- wp:paragraph -->\n<p>Add products to your cart, go to checkout, enter your name, phone number and address, choose Cash on Delivery and place your order. We will contact you to confirm.</p>\n<!-- /wp:paragraph -->\n</details>\n<!-- /wp:details -->\n<!-- wp:details {\"className\":\"sd-faq\"} -->\n<details class=\"wp-block-details sd-faq\"><summary>Do I need to create an account?</summary><!-- wp:paragraph -->\n<p>No. You can check out as a guest. Creating an account lets you view your order history.</p>\n<!-- /wp:paragraph -->\n</details>\n<!-- /wp:details -->\n<!-- wp:details {\"className\":\"sd-faq\"} -->\n<details class=\"wp-block-details sd-faq\"><summary>Can I change or cancel my order?</summary><!-- wp:paragraph -->\n<p>Yes, before it is dispatched. Message us on WhatsApp with your order number as soon as possible.</p>\n<!-- /wp:paragraph -->\n</details>\n<!-- /wp:details -->\n<!-- wp:heading {\"level\":3} -->\n<h3 class=\"wp-block-heading\">Delivery</h3>\n<!-- /wp:heading -->\n<!-- wp:details {\"className\":\"sd-faq\"} -->\n<details class=\"wp-block-details sd-faq\"><summary>Where do you deliver?</summary><!-- wp:paragraph -->\n<p>We are starting in Lahore. Orders from other cities in Pakistan can be sent through a courier partner where coverage is available.</p>\n<!-- /wp:paragraph -->\n</details>\n<!-- /wp:details -->\n<!-- wp:details {\"className\":\"sd-faq\"} -->\n<details class=\"wp-block-details sd-faq\"><summary>How much is delivery?</summary><!-- wp:paragraph -->\n<p>Delivery charges are shown at checkout before you place your order. Lahore orders above the free-delivery amount shown at checkout get free delivery.</p>\n<!-- /wp:paragraph -->\n</details>\n<!-- /wp:details -->\n<!-- wp:details {\"className\":\"sd-faq\"} -->\n<details class=\"wp-block-details sd-faq\"><summary>How long does delivery take?</summary><!-- wp:paragraph -->\n<p>Lahore orders are usually delivered within a few working days. Delivery times for other cities depend on the courier. Exact timelines will be confirmed once courier arrangements are final.</p>\n<!-- /wp:paragraph -->\n</details>\n<!-- /wp:details -->\n<!-- wp:heading {\"level\":3} -->\n<h3 class=\"wp-block-heading\">Payment</h3>\n<!-- /wp:heading -->\n<!-- wp:details {\"className\":\"sd-faq\"} -->\n<details class=\"wp-block-details sd-faq\"><summary>Which payment methods do you accept?</summary><!-- wp:paragraph -->\n<p>Cash on Delivery. Online payment options may be added later.</p>\n<!-- /wp:paragraph -->\n</details>\n<!-- /wp:details -->\n<!-- wp:details {\"className\":\"sd-faq\"} -->\n<details class=\"wp-block-details sd-faq\"><summary>Do you have discount codes?</summary><!-- wp:paragraph -->\n<p>We occasionally offer coupon codes. Enter your code in the cart or at checkout to apply it.</p>\n<!-- /wp:paragraph -->\n</details>\n<!-- /wp:details -->\n<!-- wp:heading {\"level\":3} -->\n<h3 class=\"wp-block-heading\">Returns</h3>\n<!-- /wp:heading -->\n<!-- wp:details {\"className\":\"sd-faq\"} -->\n<details class=\"wp-block-details sd-faq\"><summary>Can I return a product?</summary><!-- wp:paragraph -->\n<p>Unopened, unused products can be returned according to our <a href=\"http://localhost/shinedrive/refund_returns/\">Returns &amp; Refunds Policy</a>. Damaged or incorrect items should be reported within 48 hours of delivery.</p>\n<!-- /wp:paragraph -->\n</details>\n<!-- /wp:details -->\n<!-- wp:heading {\"level\":3} -->\n<h3 class=\"wp-block-heading\">Using our products</h3>\n<!-- /wp:heading -->\n<!-- wp:details {\"className\":\"sd-faq\"} -->\n<details class=\"wp-block-details sd-faq\"><summary>Which products do I need for a basic wash?</summary><!-- wp:paragraph -->\n<p>For a basic wash you need Car Shampoo and a few Microfiber Cloths. Add Glass Cleanser and Tyre Polisher for a complete finish — or choose the Complete Car Care Kit.</p>\n<!-- /wp:paragraph -->\n</details>\n<!-- /wp:details -->\n<!-- wp:details {\"className\":\"sd-faq\"} -->\n<details class=\"wp-block-details sd-faq\"><summary>Can I wash my car in direct sunlight?</summary><!-- wp:paragraph -->\n<p>It is best to wash in the shade or early morning/evening. Hot panels can cause products to dry too quickly and leave marks.</p>\n<!-- /wp:paragraph -->\n</details>\n<!-- /wp:details -->\n<!-- wp:details {\"className\":\"sd-faq\"} -->\n<details class=\"wp-block-details sd-faq\"><summary>Can I use the same cloth for everything?</summary><!-- wp:paragraph -->\n<p>We recommend separate cloths for paintwork, glass, interior and tyres so dirt is not transferred between surfaces.</p>\n<!-- /wp:paragraph -->\n</details>\n<!-- /wp:details -->\n<!-- wp:details {\"className\":\"sd-faq\"} -->\n<details class=\"wp-block-details sd-faq\"><summary>Are the products safe for my car?</summary><!-- wp:paragraph -->\n<p>Always follow the directions and precautions on the product page and label, and test on a small hidden area first if you are unsure.</p>\n<!-- /wp:paragraph -->\n</details>\n<!-- /wp:details -->\n','FAQs','','publish','closed','closed','','faq','','','2026-12-26 00:22:38','2026-12-25 19:22:38','',0,'http://localhost/shinedrive/faq/',0,'page','',0);
INSERT INTO `wp_posts` VALUES (66,1,'2026-12-26 00:22:38','2026-12-25 19:22:38','<!-- wp:paragraph {\"className\":\"sd-notice\"} -->\n<p class=\"sd-notice\"><strong>Sample policy for demonstration.</strong> This text will be reviewed and finalised before the store launches.</p>\n<!-- /wp:paragraph -->\n<!-- wp:heading {\"level\":3} -->\n<h3 class=\"wp-block-heading\">Delivery areas</h3>\n<!-- /wp:heading -->\n<!-- wp:paragraph -->\n<p>We currently focus on delivery within Lahore. Orders from other cities in Pakistan may be accepted where courier coverage is available.</p>\n<!-- /wp:paragraph -->\n<!-- wp:heading {\"level\":3} -->\n<h3 class=\"wp-block-heading\">Delivery charges</h3>\n<!-- /wp:heading -->\n<!-- wp:list -->\n<ul class=\"wp-block-list\"><!-- wp:list-item -->\n<li>Lahore: flat delivery charge shown at checkout</li>\n<!-- /wp:list-item -->\n<!-- wp:list-item -->\n<li>Lahore orders above the free-delivery threshold: free delivery</li>\n<!-- /wp:list-item -->\n<!-- wp:list-item -->\n<li>Other cities: courier delivery charge shown at checkout</li>\n<!-- /wp:list-item -->\n</ul>\n<!-- /wp:list -->\n<!-- wp:heading {\"level\":3} -->\n<h3 class=\"wp-block-heading\">Delivery times</h3>\n<!-- /wp:heading -->\n<!-- wp:paragraph -->\n<p>Lahore orders are usually delivered within 1–3 working days after confirmation. Other cities depend on the courier. These are estimates and not guaranteed.</p>\n<!-- /wp:paragraph -->\n<!-- wp:heading {\"level\":3} -->\n<h3 class=\"wp-block-heading\">Order confirmation</h3>\n<!-- /wp:heading -->\n<!-- wp:paragraph -->\n<p>After you place an order we will call or WhatsApp you to confirm your address and order before dispatch.</p>\n<!-- /wp:paragraph -->\n','Shipping & Delivery','','publish','closed','closed','','shipping-delivery','','','2026-12-26 00:22:38','2026-12-25 19:22:38','',0,'http://localhost/shinedrive/shipping-delivery/',10,'page','',0);
INSERT INTO `wp_posts` VALUES (67,1,'2026-12-26 00:22:38','2026-12-25 19:22:38','<!-- wp:paragraph {\"className\":\"sd-notice\"} -->\n<p class=\"sd-notice\"><strong>Sample policy for demonstration.</strong> This text will be reviewed and finalised before the store launches.</p>\n<!-- /wp:paragraph -->\n<!-- wp:heading {\"level\":3} -->\n<h3 class=\"wp-block-heading\">Returns</h3>\n<!-- /wp:heading -->\n<!-- wp:paragraph -->\n<p>Unopened and unused products in their original packaging may be returned within 7 days of delivery.</p>\n<!-- /wp:paragraph -->\n<!-- wp:heading {\"level\":3} -->\n<h3 class=\"wp-block-heading\">Damaged or incorrect items</h3>\n<!-- /wp:heading -->\n<!-- wp:paragraph -->\n<p>If your order arrives damaged, leaking or incorrect, please contact us within 48 hours of delivery with photos and your order number. We will arrange a replacement or refund.</p>\n<!-- /wp:paragraph -->\n<!-- wp:heading {\"level\":3} -->\n<h3 class=\"wp-block-heading\">Non-returnable items</h3>\n<!-- /wp:heading -->\n<!-- wp:list -->\n<ul class=\"wp-block-list\"><!-- wp:list-item -->\n<li>Opened or used liquid products (for hygiene and safety reasons)</li>\n<!-- /wp:list-item -->\n<!-- wp:list-item -->\n<li>Used microfiber cloths</li>\n<!-- /wp:list-item -->\n</ul>\n<!-- /wp:list -->\n<!-- wp:heading {\"level\":3} -->\n<h3 class=\"wp-block-heading\">Refunds</h3>\n<!-- /wp:heading -->\n<!-- wp:paragraph -->\n<p>Approved refunds for Cash on Delivery orders are paid by bank transfer or mobile wallet within 7 working days of receiving the returned item.</p>\n<!-- /wp:paragraph -->\n<!-- wp:heading {\"level\":3} -->\n<h3 class=\"wp-block-heading\">How to start a return</h3>\n<!-- /wp:heading -->\n<!-- wp:paragraph -->\n<p>Message us on WhatsApp or use the <a href=\"http://localhost/shinedrive/contact-us/\">contact form</a> with your order number and reason for return.</p>\n<!-- /wp:paragraph -->\n','Returns & Refunds Policy','','inherit','closed','closed','','10-revision-v1','','','2026-12-26 00:22:38','2026-12-25 19:22:38','',10,'http://localhost/shinedrive/?p=67',0,'revision','',0);
INSERT INTO `wp_posts` VALUES (68,1,'2026-12-26 00:22:38','2026-12-25 19:22:38','<!-- wp:paragraph {\"className\":\"sd-notice\"} -->\n<p class=\"sd-notice\"><strong>Sample policy for demonstration.</strong> This text will be reviewed and finalised before the store launches.</p>\n<!-- /wp:paragraph -->\n<!-- wp:heading {\"level\":3} -->\n<h3 class=\"wp-block-heading\">What we collect</h3>\n<!-- /wp:heading -->\n<!-- wp:paragraph -->\n<p>When you place an order or contact us, we collect your name, phone number, email (if provided), delivery address and order details.</p>\n<!-- /wp:paragraph -->\n<!-- wp:heading {\"level\":3} -->\n<h3 class=\"wp-block-heading\">How we use it</h3>\n<!-- /wp:heading -->\n<!-- wp:list -->\n<ul class=\"wp-block-list\"><!-- wp:list-item -->\n<li>To process, confirm and deliver your order</li>\n<!-- /wp:list-item -->\n<!-- wp:list-item -->\n<li>To contact you about your order or enquiry</li>\n<!-- /wp:list-item -->\n<!-- wp:list-item -->\n<li>To improve our store and products</li>\n<!-- /wp:list-item -->\n</ul>\n<!-- /wp:list -->\n<!-- wp:heading {\"level\":3} -->\n<h3 class=\"wp-block-heading\">Sharing</h3>\n<!-- /wp:heading -->\n<!-- wp:paragraph -->\n<p>We share delivery details only with our courier partners to deliver your order. We do not sell your personal information.</p>\n<!-- /wp:paragraph -->\n<!-- wp:heading {\"level\":3} -->\n<h3 class=\"wp-block-heading\">Cookies</h3>\n<!-- /wp:heading -->\n<!-- wp:paragraph -->\n<p>Our website uses cookies to keep your cart working and to understand how the site is used.</p>\n<!-- /wp:paragraph -->\n<!-- wp:heading {\"level\":3} -->\n<h3 class=\"wp-block-heading\">Your choices</h3>\n<!-- /wp:heading -->\n<!-- wp:paragraph -->\n<p>You can ask us to update or delete your information at any time by contacting us.</p>\n<!-- /wp:paragraph -->\n','Privacy Policy','','publish','closed','closed','','privacy-policy','','','2026-12-26 00:22:38','2026-12-25 19:22:38','',0,'http://localhost/shinedrive/privacy-policy/',12,'page','',0);
INSERT INTO `wp_posts` VALUES (69,1,'2026-12-26 00:22:38','2026-12-25 19:22:38','<!-- wp:paragraph {\"className\":\"sd-notice\"} -->\n<p class=\"sd-notice\"><strong>Sample policy for demonstration.</strong> This text will be reviewed and finalised before the store launches.</p>\n<!-- /wp:paragraph -->\n<!-- wp:heading {\"level\":3} -->\n<h3 class=\"wp-block-heading\">General</h3>\n<!-- /wp:heading -->\n<!-- wp:paragraph -->\n<p>By using this website and placing an order, you agree to these terms.</p>\n<!-- /wp:paragraph -->\n<!-- wp:heading {\"level\":3} -->\n<h3 class=\"wp-block-heading\">Products and prices</h3>\n<!-- /wp:heading -->\n<!-- wp:paragraph -->\n<p>Product images are for illustration. Prices are in Pakistani Rupees (PKR) and may change without notice. We reserve the right to cancel orders in case of pricing errors or stock unavailability.</p>\n<!-- /wp:paragraph -->\n<!-- wp:heading {\"level\":3} -->\n<h3 class=\"wp-block-heading\">Orders</h3>\n<!-- /wp:heading -->\n<!-- wp:paragraph -->\n<p>An order is accepted once we confirm it by phone or WhatsApp. We may refuse orders that cannot be confirmed.</p>\n<!-- /wp:paragraph -->\n<!-- wp:heading {\"level\":3} -->\n<h3 class=\"wp-block-heading\">Product use</h3>\n<!-- /wp:heading -->\n<!-- wp:paragraph -->\n<p>Customers must follow the directions and precautions on the product label. ShineDrive is not responsible for damage caused by misuse.</p>\n<!-- /wp:paragraph -->\n<!-- wp:heading {\"level\":3} -->\n<h3 class=\"wp-block-heading\">Contact</h3>\n<!-- /wp:heading -->\n<!-- wp:paragraph -->\n<p>Questions about these terms can be sent through our <a href=\"http://localhost/shinedrive/contact-us/\">contact page</a>.</p>\n<!-- /wp:paragraph -->\n','Terms & Conditions','','publish','closed','closed','','terms-conditions','','','2026-12-26 00:22:38','2026-12-25 19:22:38','',0,'http://localhost/shinedrive/terms-conditions/',13,'page','',0);
INSERT INTO `wp_posts` VALUES (70,1,'2026-12-26 00:22:38','2026-12-25 19:22:38','<!-- wp:paragraph -->\n<p>Want to know where your order is? Here is how to check.</p>\n<!-- /wp:paragraph -->\n<!-- wp:list {\"ordered\":true} -->\n<ol class=\"wp-block-list\"><!-- wp:list-item -->\n<li>After placing your order you will see an order number on the confirmation page — keep it handy.</li>\n<!-- /wp:list-item -->\n<!-- wp:list-item -->\n<li>We will call or WhatsApp you to confirm your order before dispatch.</li>\n<!-- /wp:list-item -->\n<!-- wp:list-item -->\n<li>Once dispatched, we will share your courier tracking number on WhatsApp (for courier deliveries).</li>\n<!-- /wp:list-item -->\n<!-- wp:list-item -->\n<li>If you created an account, you can see your order status under <a href=\"http://localhost/shinedrive/my-account/\">My Account</a>.</li>\n<!-- /wp:list-item -->\n</ol>\n<!-- /wp:list -->\n<!-- wp:paragraph -->\n<p>Still need help? <a href=\"https://wa.me/923000000000?text=Hi%20ShineDrive%2C%20I%20want%20to%20place%20an%20order\">Message us on WhatsApp</a> with your order number.</p>\n<!-- /wp:paragraph -->\n','Order Tracking','','publish','closed','closed','','order-tracking','','','2026-12-26 00:22:38','2026-12-25 19:22:38','',0,'http://localhost/shinedrive/order-tracking/',14,'page','',0);
INSERT INTO `wp_posts` VALUES (71,1,'2026-12-26 00:22:38','2026-12-25 19:22:38','<!-- wp:list -->\n<ul class=\"wp-block-list\"><!-- wp:list-item -->\n<li><strong>Lahore:</strong> usually delivered within 1–3 working days after confirmation.</li>\n<!-- /wp:list-item -->\n<!-- wp:list-item -->\n<li><strong>Other cities:</strong> sent by courier where coverage is available; timing depends on the courier.</li>\n<!-- /wp:list-item -->\n<!-- wp:list-item -->\n<li><strong>Delivery charge:</strong> shown at checkout. Free delivery on Lahore orders above the threshold shown at checkout.</li>\n<!-- /wp:list-item -->\n<!-- wp:list-item -->\n<li><strong>Payment:</strong> Cash on Delivery.</li>\n<!-- /wp:list-item -->\n<!-- wp:list-item -->\n<li><strong>Returns:</strong> unopened items within 7 days. Damaged or incorrect items must be reported within 48 hours.</li>\n<!-- /wp:list-item -->\n</ul>\n<!-- /wp:list -->\n<!-- wp:paragraph -->\n<p>Read our full <a href=\"http://localhost/shinedrive/shipping-delivery/\">Shipping &amp; Delivery</a> and <a href=\"http://localhost/shinedrive/refund_returns/\">Returns &amp; Refunds</a> policies.</p>\n<!-- /wp:paragraph -->\n','Product Delivery & Returns Info','','publish','closed','closed','','product-delivery-returns-info','','','2026-12-26 00:22:38','2026-12-25 19:22:38','',0,'http://localhost/shinedrive/product-delivery-returns-info/',99,'page','',0);
INSERT INTO `wp_posts` VALUES (72,1,'2026-12-26 00:22:38','2026-12-25 19:22:38','','Car Care Tips','','publish','closed','closed','','blog','','','2026-12-26 00:22:38','2026-12-25 19:22:38','',0,'http://localhost/shinedrive/blog/',0,'page','',0);
INSERT INTO `wp_posts` VALUES (73,1,'2026-12-26 00:22:38','2026-12-25 19:22:38','<!-- wp:paragraph -->\n<p>Lahore\'s dust settles on a car within hours — so most car owners wash far more often than in other cities. The good news: a proper wash at home takes about 30–40 minutes once you have the right routine.</p>\n<!-- /wp:paragraph -->\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">What you need</h2>\n<!-- /wp:heading -->\n<!-- wp:list -->\n<ul class=\"wp-block-list\"><!-- wp:list-item -->\n<li><a href=\"http://localhost/shinedrive/product/car-shampoo-exterior/\">Car Shampoo</a> (not dishwashing liquid)</li>\n<!-- /wp:list-item -->\n<!-- wp:list-item -->\n<li>Two buckets of water</li>\n<!-- /wp:list-item -->\n<!-- wp:list-item -->\n<li>3–5 <a href=\"http://localhost/shinedrive/product/microfiber-cloth/\">Microfiber Cloths</a></li>\n<!-- /wp:list-item -->\n<!-- wp:list-item -->\n<li><a href=\"http://localhost/shinedrive/product/glass-cleanser/\">Glass Cleanser</a> and <a href=\"http://localhost/shinedrive/product/tyre-polisher/\">Tyre Polisher</a> for the finish</li>\n<!-- /wp:list-item -->\n</ul>\n<!-- /wp:list -->\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Step-by-step</h2>\n<!-- /wp:heading -->\n<!-- wp:list {\"ordered\":true} -->\n<ol class=\"wp-block-list\"><!-- wp:list-item -->\n<li><strong>Park in the shade.</strong> Hot panels dry soap too fast and leave marks.</li>\n<!-- /wp:list-item -->\n<!-- wp:list-item -->\n<li><strong>Rinse first.</strong> Remove loose dust with plain water so you do not rub grit into the paint.</li>\n<!-- /wp:list-item -->\n<!-- wp:list-item -->\n<li><strong>Wash top to bottom</strong> with shampoo solution, rinsing your cloth often in the second bucket.</li>\n<!-- /wp:list-item -->\n<!-- wp:list-item -->\n<li><strong>Rinse thoroughly</strong> before the soap dries.</li>\n<!-- /wp:list-item -->\n<!-- wp:list-item -->\n<li><strong>Dry with microfiber</strong> to avoid water spots.</li>\n<!-- /wp:list-item -->\n<!-- wp:list-item -->\n<li><strong>Finish</strong> with glass cleaner on windows and tyre polisher on the sidewalls.</li>\n<!-- /wp:list-item -->\n</ol>\n<!-- /wp:list -->\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Common mistakes to avoid</h2>\n<!-- /wp:heading -->\n<!-- wp:list -->\n<ul class=\"wp-block-list\"><!-- wp:list-item -->\n<li>Using dishwashing liquid — it is not made for car paint.</li>\n<!-- /wp:list-item -->\n<!-- wp:list-item -->\n<li>Using one dirty cloth for the whole car.</li>\n<!-- /wp:list-item -->\n<!-- wp:list-item -->\n<li>Washing in direct midday sun.</li>\n<!-- /wp:list-item -->\n</ul>\n<!-- /wp:list -->\n<!-- wp:paragraph -->\n<p>Want everything in one order? The <a href=\"http://localhost/shinedrive/product/complete-car-care-kit/\">Complete Car Care Kit</a> includes all of the above.</p>\n<!-- /wp:paragraph -->\n','How to Wash Your Car at Home in Lahore\'s Dust (Step-by-Step)','A simple 6-step routine to wash your car at home — and the common mistakes that leave marks.','publish','closed','closed','','how-to-wash-your-car-at-home-in-lahore','','','2026-12-26 00:22:38','2026-12-25 19:22:38','',0,'http://localhost/shinedrive/C:/Program%20Files/Git/how-to-wash-your-car-at-home-in-lahore/',0,'post','',0);
INSERT INTO `wp_posts` VALUES (74,1,'2026-12-26 00:22:38','2026-12-25 19:22:38','<!-- wp:paragraph -->\n<p>Many people in Pakistan still clean their cars with old cotton cloths or towels. Here is why microfiber cloths are a better choice for car care.</p>\n<!-- /wp:paragraph -->\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">What is microfiber?</h2>\n<!-- /wp:heading -->\n<!-- wp:paragraph -->\n<p>Microfiber is made from very fine synthetic fibres. The tiny fibres trap dust and dirt instead of pushing it around the surface.</p>\n<!-- /wp:paragraph -->\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Microfiber vs cotton</h2>\n<!-- /wp:heading -->\n<!-- wp:list -->\n<ul class=\"wp-block-list\"><!-- wp:list-item -->\n<li><strong>Dust pick-up:</strong> microfiber traps dust; cotton tends to spread it.</li>\n<!-- /wp:list-item -->\n<!-- wp:list-item -->\n<li><strong>Drying:</strong> microfiber absorbs water quickly, helping avoid water spots.</li>\n<!-- /wp:list-item -->\n<!-- wp:list-item -->\n<li><strong>Glass:</strong> microfiber leaves fewer streaks and lint on windows.</li>\n<!-- /wp:list-item -->\n<!-- wp:list-item -->\n<li><strong>Reusable:</strong> microfiber can be washed and reused many times.</li>\n<!-- /wp:list-item -->\n</ul>\n<!-- /wp:list -->\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">How to care for microfiber cloths</h2>\n<!-- /wp:heading -->\n<!-- wp:list -->\n<ul class=\"wp-block-list\"><!-- wp:list-item -->\n<li>Wash separately from cotton items.</li>\n<!-- /wp:list-item -->\n<!-- wp:list-item -->\n<li>Do not use fabric softener — it clogs the fibres.</li>\n<!-- /wp:list-item -->\n<!-- wp:list-item -->\n<li>Keep separate cloths for paint, glass, interior and tyres.</li>\n<!-- /wp:list-item -->\n</ul>\n<!-- /wp:list -->\n<!-- wp:paragraph -->\n<p>Shop our <a href=\"http://localhost/shinedrive/product/microfiber-cloth/\">Microfiber Cloths</a> in 1, 3 and 5 packs.</p>\n<!-- /wp:paragraph -->\n','Microfiber vs Cotton Cloth: Which Is Better for Your Car?','Why car enthusiasts switch from cotton to microfiber — and how to look after your cloths.','publish','closed','closed','','microfiber-vs-cotton-cloth-for-car-cleaning','','','2026-12-26 00:22:38','2026-12-25 19:22:38','',0,'http://localhost/shinedrive/C:/Program%20Files/Git/microfiber-vs-cotton-cloth-for-car-cleaning/',0,'post','',0);
INSERT INTO `wp_posts` VALUES (75,1,'2026-12-26 00:25:00','2026-12-25 19:25:00',' ','','','publish','closed','closed','','75','','','2026-12-26 00:25:00','2026-12-25 19:25:00','',0,'http://localhost/shinedrive/C:/Program%20Files/Git/75/',0,'nav_menu_item','',0);
INSERT INTO `wp_posts` VALUES (76,1,'2026-12-26 00:25:01','2026-12-25 19:25:01',' ','','','publish','closed','closed','','76','','','2026-12-26 00:25:01','2026-12-25 19:25:01','',0,'http://localhost/shinedrive/C:/Program%20Files/Git/76/',2,'nav_menu_item','',0);
INSERT INTO `wp_posts` VALUES (77,1,'2026-12-26 00:25:01','2026-12-25 19:25:01',' ','','','publish','closed','closed','','77','','','2026-12-26 00:25:01','2026-12-25 19:25:01','',0,'http://localhost/shinedrive/C:/Program%20Files/Git/77/',3,'nav_menu_item','',0);
INSERT INTO `wp_posts` VALUES (78,1,'2026-12-26 00:25:01','2026-12-25 19:25:01',' ','','','publish','closed','closed','','78','','','2026-12-26 00:25:01','2026-12-25 19:25:01','',0,'http://localhost/shinedrive/C:/Program%20Files/Git/78/',4,'nav_menu_item','',0);
INSERT INTO `wp_posts` VALUES (79,1,'2026-12-26 00:25:01','2026-12-25 19:25:01',' ','','','publish','closed','closed','','79','','','2026-12-26 00:25:01','2026-12-25 19:25:01','',0,'http://localhost/shinedrive/C:/Program%20Files/Git/79/',5,'nav_menu_item','',0);
INSERT INTO `wp_posts` VALUES (80,1,'2026-12-26 00:25:01','2026-12-25 19:25:01',' ','','','publish','closed','closed','','80','','','2026-12-26 00:25:01','2026-12-25 19:25:01','',0,'http://localhost/shinedrive/C:/Program%20Files/Git/80/',6,'nav_menu_item','',0);
INSERT INTO `wp_posts` VALUES (81,1,'2026-12-26 00:25:01','2026-12-25 19:25:01',' ','','','publish','closed','closed','','81','','','2026-12-26 00:25:01','2026-12-25 19:25:01','',0,'http://localhost/shinedrive/C:/Program%20Files/Git/81/',7,'nav_menu_item','',0);
INSERT INTO `wp_posts` VALUES (82,1,'2026-12-26 00:25:01','2026-12-25 19:25:01',' ','','','publish','closed','closed','','82','','','2026-12-26 00:25:01','2026-12-25 19:25:01','',0,'http://localhost/shinedrive/C:/Program%20Files/Git/82/',8,'nav_menu_item','',0);
INSERT INTO `wp_posts` VALUES (83,1,'2026-12-26 00:25:01','2026-12-25 19:25:01','','Kits','','publish','closed','closed','','kits','','','2026-12-26 00:25:01','2026-12-25 19:25:01','',0,'http://localhost/shinedrive/C:/Program%20Files/Git/kits/',9,'nav_menu_item','',0);
INSERT INTO `wp_posts` VALUES (84,1,'2026-12-26 00:25:01','2026-12-25 19:25:01',' ','','','publish','closed','closed','','84','','','2026-12-26 00:25:01','2026-12-25 19:25:01','',0,'http://localhost/shinedrive/C:/Program%20Files/Git/84/',10,'nav_menu_item','',0);
INSERT INTO `wp_posts` VALUES (85,1,'2026-12-26 00:25:01','2026-12-25 19:25:01','','About','','publish','closed','closed','','about','','','2026-12-26 00:25:01','2026-12-25 19:25:01','',0,'http://localhost/shinedrive/C:/Program%20Files/Git/about/',11,'nav_menu_item','',0);
INSERT INTO `wp_posts` VALUES (86,1,'2026-12-26 00:25:01','2026-12-25 19:25:01','','Contact','','publish','closed','closed','','contact','','','2026-12-26 00:25:01','2026-12-25 19:25:01','',0,'http://localhost/shinedrive/C:/Program%20Files/Git/contact/',12,'nav_menu_item','',0);
INSERT INTO `wp_posts` VALUES (87,1,'2026-12-26 00:25:01','2026-12-25 19:25:01',' ','','','publish','closed','closed','','87','','','2026-12-26 00:25:01','2026-12-25 19:25:01','',0,'http://localhost/shinedrive/C:/Program%20Files/Git/87/',0,'nav_menu_item','',0);
INSERT INTO `wp_posts` VALUES (88,1,'2026-12-26 00:25:01','2026-12-25 19:25:01',' ','','','publish','closed','closed','','88','','','2026-12-26 00:25:01','2026-12-25 19:25:01','',0,'http://localhost/shinedrive/C:/Program%20Files/Git/88/',2,'nav_menu_item','',0);
INSERT INTO `wp_posts` VALUES (89,1,'2026-12-26 00:25:01','2026-12-25 19:25:01',' ','','','publish','closed','closed','','89','','','2026-12-26 00:25:01','2026-12-25 19:25:01','',0,'http://localhost/shinedrive/C:/Program%20Files/Git/89/',3,'nav_menu_item','',0);
INSERT INTO `wp_posts` VALUES (90,1,'2026-12-26 00:25:02','2026-12-25 19:25:02',' ','','','publish','closed','closed','','90','','','2026-12-26 00:25:02','2026-12-25 19:25:02','',0,'http://localhost/shinedrive/C:/Program%20Files/Git/90/',4,'nav_menu_item','',0);
INSERT INTO `wp_posts` VALUES (91,1,'2026-12-26 00:25:02','2026-12-25 19:25:02','','Accessories','','publish','closed','closed','','accessories','','','2026-12-26 00:25:02','2026-12-25 19:25:02','',0,'http://localhost/shinedrive/C:/Program%20Files/Git/accessories/',5,'nav_menu_item','',0);
INSERT INTO `wp_posts` VALUES (92,1,'2026-12-26 00:25:02','2026-12-25 19:25:02',' ','','','publish','closed','closed','','92','','','2026-12-26 00:25:02','2026-12-25 19:25:02','',0,'http://localhost/shinedrive/C:/Program%20Files/Git/92/',6,'nav_menu_item','',0);
INSERT INTO `wp_posts` VALUES (93,1,'2026-12-26 00:25:02','2026-12-25 19:25:02',' ','','','publish','closed','closed','','93','','','2026-12-26 00:25:02','2026-12-25 19:25:02','',0,'http://localhost/shinedrive/C:/Program%20Files/Git/93/',0,'nav_menu_item','',0);
INSERT INTO `wp_posts` VALUES (94,1,'2026-12-26 00:25:02','2026-12-25 19:25:02',' ','','','publish','closed','closed','','94','','','2026-12-26 00:25:02','2026-12-25 19:25:02','',0,'http://localhost/shinedrive/C:/Program%20Files/Git/94/',2,'nav_menu_item','',0);
INSERT INTO `wp_posts` VALUES (95,1,'2026-12-26 00:25:02','2026-12-25 19:25:02','','Returns & Refunds','','publish','closed','closed','','returns-refunds','','','2026-12-26 00:25:02','2026-12-25 19:25:02','',0,'http://localhost/shinedrive/C:/Program%20Files/Git/returns-refunds/',3,'nav_menu_item','',0);
INSERT INTO `wp_posts` VALUES (96,1,'2026-12-26 00:25:02','2026-12-25 19:25:02',' ','','','publish','closed','closed','','96','','','2026-12-26 00:25:02','2026-12-25 19:25:02','',0,'http://localhost/shinedrive/C:/Program%20Files/Git/96/',4,'nav_menu_item','',0);
INSERT INTO `wp_posts` VALUES (97,1,'2026-12-26 00:25:02','2026-12-25 19:25:02',' ','','','publish','closed','closed','','97','','','2026-12-26 00:25:02','2026-12-25 19:25:02','',0,'http://localhost/shinedrive/C:/Program%20Files/Git/97/',5,'nav_menu_item','',0);
INSERT INTO `wp_posts` VALUES (98,1,'2026-12-26 00:25:02','2026-12-25 19:25:02',' ','','','publish','closed','closed','','98','','','2026-12-26 00:25:02','2026-12-25 19:25:02','',0,'http://localhost/shinedrive/C:/Program%20Files/Git/98/',6,'nav_menu_item','',0);
INSERT INTO `wp_posts` VALUES (99,1,'2026-12-26 00:25:02','2026-12-25 19:25:02','','My Account','','publish','closed','closed','','my-account','','','2026-12-26 00:25:02','2026-12-25 19:25:02','',0,'http://localhost/shinedrive/C:/Program%20Files/Git/my-account/',7,'nav_menu_item','',0);
INSERT INTO `wp_posts` VALUES (100,0,'2026-12-26 00:25:55','2026-12-25 19:25:55','/* =========================================================\n   ShineDrive – section styles\n   Colours use the Kadence Global Palette (Customizer > Colors),\n   so changing the palette there updates the whole site.\n   palette1 = accent blue, palette3/4 = charcoal, palette8 = light bg\n   ========================================================= */\n\n/* ---------- Shared ---------- */\n.sd-center { text-align: center; }\n.sd-eyebrow { color: var(--global-palette1); font-weight: 700; font-size: 13px !important; letter-spacing: .14em; text-transform: uppercase; margin-bottom: 8px !important; }\n.sd-section { padding: 72px 24px; }\n.sd-section-alt { background: var(--global-palette8); }\n.sd-narrow .wp-block-group__inner-container { max-width: 820px; margin: 0 auto; }\n.sd-notice { background: #FFF8E6; border-left: 4px solid #F5A524; padding: 12px 16px; border-radius: 8px; font-size: 14px; color: #6B5310; }\n.entry-content .wp-block-button__link { border-radius: 10px; font-weight: 600; }\n.wp-block-button.is-style-outline .wp-block-button__link { border: 2px solid currentColor; background: transparent; }\n\n/* ---------- Hero ---------- */\n.sd-hero { background: radial-gradient(1200px 600px at 85% 40%, rgba(30,111,217,.35), transparent 60%), linear-gradient(135deg, var(--global-palette3) 0%, var(--global-palette4) 100%); padding: 64px 24px 40px; color: #fff; }\n.sd-hero .sd-hero-cols { max-width: 1240px; margin: 0 auto; gap: 40px; }\n.sd-hero .sd-eyebrow { color: #8DB8F2; }\n.sd-hero h1.sd-hero-title { color: #fff; font-size: clamp(34px, 5vw, 58px); line-height: 1.08; margin: 0 0 18px; letter-spacing: -.02em; }\n.sd-hero .sd-hero-text { color: #C9D2DE; font-size: 18px; max-width: 560px; }\n.sd-hero .sd-hero-points { color: #AEB8C6; font-size: 14px; margin-top: 18px; }\n.sd-hero .wp-block-button.is-style-outline .wp-block-button__link { color: #fff; }\n.sd-hero .wp-block-button.is-style-outline .wp-block-button__link:hover { background: #fff; color: var(--global-palette3); }\n.sd-hero figure { margin: 0; }\n\n/* ---------- Trust bar ---------- */\n.sd-trust { background: #fff; border-bottom: 1px solid var(--global-palette7); padding: 28px 24px; }\n.sd-trust .sd-trust-cols { max-width: 1240px; margin: 0 auto; gap: 24px; }\n.sd-trust .wp-block-column { display: grid; grid-template-columns: 48px 1fr; column-gap: 14px; align-items: center; }\n.sd-trust .sd-trust-icon { grid-row: span 2; width: 48px; height: 48px; border-radius: 12px; background: var(--global-palette8); display: flex; align-items: center; justify-content: center; font-size: 22px; margin: 0; }\n.sd-trust h3 { font-size: 16px !important; margin: 0 !important; }\n.sd-trust p:not(.sd-trust-icon) { margin: 0; font-size: 14px; color: var(--global-palette6); }\n\n/* ---------- Category tiles ---------- */\n.sd-tiles { max-width: 1240px; margin: 0 auto 24px !important; gap: 24px !important; }\n.sd-tile { background: #fff; border: 1px solid var(--global-palette7); border-radius: 16px; overflow: hidden; text-align: center; padding-bottom: 18px; transition: transform .2s ease, box-shadow .2s ease; }\n.sd-tile:hover { transform: translateY(-4px); box-shadow: 0 14px 30px rgba(17,24,39,.08); }\n.sd-tile figure { margin: 0 0 12px !important; }\n.sd-tile img { width: 100%; height: auto; display: block; }\n.sd-tile .sd-tile-title { font-size: 19px !important; margin: 0 0 4px !important; }\n.sd-tile .sd-tile-title a { color: var(--global-palette3); text-decoration: none; }\n.sd-tile .sd-tile-text { color: var(--global-palette6); font-size: 14px; margin: 0; }\n\n/* ---------- Product grids on pages ---------- */\n.sd-section .wc-block-grid { max-width: 1240px; margin: 0 auto 24px; }\n.wc-block-grid__product { background: #fff; border: 1px solid var(--global-palette7); border-radius: 14px; padding: 14px 14px 20px !important; }\n.wc-block-grid__product-image img { border-radius: 10px; }\n.wc-block-grid__product-title { font-weight: 700; color: var(--global-palette3); font-size: 16px !important; }\n.wc-block-grid__product-price { color: var(--global-palette1); font-weight: 700; }\n.wc-block-grid__products { gap: 0; }\n\n/* ---------- Kit promo ---------- */\n.sd-promo { background: linear-gradient(135deg, var(--global-palette1) 0%, var(--global-palette2) 100%); padding: 64px 24px; color: #fff; }\n.sd-promo .wp-block-columns { max-width: 1240px; margin: 0 auto; gap: 40px; }\n.sd-promo h2, .sd-promo .sd-eyebrow { color: #fff; }\n.sd-promo .sd-eyebrow { opacity: .8; }\n.sd-promo p, .sd-promo li { color: #E3ECFA; }\n.sd-promo .wp-block-button__link { background: #fff !important; color: var(--global-palette1) !important; }\n.sd-promo figure { margin: 0; }\n\n/* ---------- Steps ---------- */\n.sd-section .wp-block-columns { max-width: 1240px; margin-left: auto; margin-right: auto; gap: 24px; }\n.sd-step { background: #fff; border-radius: 16px; padding: 28px; border: 1px solid var(--global-palette7); }\n.sd-step-num { width: 44px; height: 44px; border-radius: 50%; background: var(--global-palette1); color: #fff; font-weight: 800; display: flex; align-items: center; justify-content: center; font-size: 18px; margin-bottom: 14px !important; }\n.sd-step h3 { font-size: 19px !important; }\n\n/* ---------- FAQ accordion ---------- */\n.sd-faq { border: 1px solid var(--global-palette7); border-radius: 12px; padding: 0; margin-bottom: 12px !important; background: #fff; }\n.sd-faq summary { cursor: pointer; padding: 16px 20px; font-weight: 600; color: var(--global-palette3); list-style: none; position: relative; padding-right: 48px; }\n.sd-faq summary::-webkit-details-marker { display: none; }\n.sd-faq summary::after { content: \"+\"; position: absolute; right: 20px; top: 50%; transform: translateY(-50%); font-size: 22px; color: var(--global-palette1); }\n.sd-faq[open] summary::after { content: \"–\"; }\n.sd-faq > p { padding: 0 20px 16px; margin: 0; }\n\n/* ---------- CTA ---------- */\n.sd-cta { background: var(--global-palette8); padding: 64px 24px; border-top: 1px solid var(--global-palette7); }\n\n/* ---------- Contact ---------- */\n.sd-contact-info { background: var(--global-palette8); border-radius: 16px; padding: 28px !important; }\n.sd-contact-form { background: #fff; border: 1px solid var(--global-palette7); border-radius: 16px; padding: 28px !important; }\n.sd-form label { display: block; font-weight: 600; color: var(--global-palette3); font-size: 14px; margin-bottom: 14px; }\n.sd-form input:not([type=submit]), .sd-form select, .sd-form textarea { width: 100%; margin-top: 6px; border-radius: 10px; border: 1px solid var(--global-palette7); padding: 12px 14px; font-weight: 400; }\n.sd-form textarea { height: 140px; }\n.sd-form input[type=submit] { width: 100%; }\n\n/* ---------- Shop / product pages ---------- */\n.woocommerce ul.products li.product { border: 1px solid var(--global-palette7); border-radius: 14px; padding: 12px 12px 16px; background: #fff; }\n.woocommerce ul.products li.product .woocommerce-loop-product__title { font-size: 16px; font-weight: 700; }\n.woocommerce ul.products li.product .price { color: var(--global-palette1); font-weight: 700; }\n.woocommerce span.onsale { background: #E11D48; border-radius: 999px; }\n.single-product div.product .price { color: var(--global-palette1); font-weight: 700; }\n.single-product .woocommerce-product-details__short-description ul { padding-left: 18px; }\n.woocommerce div.product .stock.in-stock { color: #13612e; font-weight: 600; }\n.woocommerce div.product .stock.out-of-stock { color: #b82105; font-weight: 600; }\n.primary-sidebar .widget { margin-bottom: 28px; }\n.primary-sidebar h4 { font-size: 15px; text-transform: uppercase; letter-spacing: .08em; }\n\n/* ---------- Footer ---------- */\n.site-footer h4 { color: #fff; font-size: 16px; margin-bottom: 14px; }\n.site-footer .widget_nav_menu ul { list-style: none; padding: 0; margin: 0; }\n.site-footer .widget_nav_menu li { margin-bottom: 8px; }\n\n/* ---------- Mobile ---------- */\n@media (max-width: 781px) {\n	.sd-section, .sd-promo, .sd-cta { padding: 48px 18px; }\n	.sd-hero { padding: 40px 18px 24px; text-align: left; }\n	.sd-hero .sd-hero-text { font-size: 16px; }\n	.sd-trust .sd-trust-cols { display: grid !important; grid-template-columns: 1fr 1fr; gap: 16px; }\n	.sd-trust .wp-block-column { grid-template-columns: 40px 1fr; }\n	.sd-trust .sd-trust-icon { width: 40px; height: 40px; font-size: 18px; }\n	.sd-tiles { display: grid !important; grid-template-columns: 1fr 1fr; gap: 14px !important; margin-bottom: 14px !important; }\n	.sd-tile .sd-tile-title { font-size: 16px !important; }\n	.sd-tile .sd-tile-text { font-size: 12px; padding: 0 6px; }\n}\n\n/* Shop sidebar widget titles */\n.primary-sidebar .widget-title, .primary-sidebar h2.widgettitle { font-size: 15px; text-transform: uppercase; letter-spacing: .08em; }\n.primary-sidebar ul.wp-block-list, .primary-sidebar .wc-block-product-categories-list { padding-left: 0; list-style: none; }\n.primary-sidebar li { margin-bottom: 6px; }\n\n/* Side padding inside full-width sections (keeps text off the screen edge) */\n.sd-hero > .wp-block-group__inner-container, .sd-trust > .wp-block-group__inner-container,\n.sd-section > .wp-block-group__inner-container, .sd-promo > .wp-block-group__inner-container,\n.sd-cta > .wp-block-group__inner-container { padding-left: 24px; padding-right: 24px; }\n@media (max-width: 781px) {\n	.sd-hero, .sd-trust, .sd-section, .sd-promo, .sd-cta { padding-left: 0 !important; padding-right: 0 !important; }\n	.sd-hero > .wp-block-group__inner-container, .sd-trust > .wp-block-group__inner-container,\n	.sd-section > .wp-block-group__inner-container, .sd-promo > .wp-block-group__inner-container,\n	.sd-cta > .wp-block-group__inner-container { padding-left: 18px; padding-right: 18px; }\n	.sd-tiles { grid-template-columns: repeat(3, 1fr) !important; gap: 10px !important; margin-bottom: 10px !important; }\n	.sd-tile { border-radius: 12px; padding-bottom: 10px; }\n	.sd-tile .sd-tile-title { font-size: 13px !important; line-height: 1.25; padding: 0 4px; }\n	.sd-tile .sd-tile-text { display: none; }\n	.sd-hero h1.sd-hero-title { font-size: 36px; }\n	.sd-hero .wp-block-buttons .wp-block-button__link { padding: 12px 18px; font-size: 14px; }\n}\n','kadence','','publish','closed','closed','','kadence','','','2026-12-26 00:30:37','2026-12-25 19:30:37','',0,'http://localhost/shinedrive/C:/Program%20Files/Git/kadence/',0,'custom_css','',0);
INSERT INTO `wp_posts` VALUES (101,0,'2026-12-26 00:25:55','2026-12-25 19:25:55','/* =========================================================\n   ShineDrive – section styles\n   Colours use the Kadence Global Palette (Customizer > Colors),\n   so changing the palette there updates the whole site.\n   palette1 = accent blue, palette3/4 = charcoal, palette8 = light bg\n   ========================================================= */\n\n/* ---------- Shared ---------- */\n.sd-center { text-align: center; }\n.sd-eyebrow { color: var(--global-palette1); font-weight: 700; font-size: 13px !important; letter-spacing: .14em; text-transform: uppercase; margin-bottom: 8px !important; }\n.sd-section { padding: 72px 24px; }\n.sd-section-alt { background: var(--global-palette8); }\n.sd-narrow > * { max-width: 820px !important; }\n.sd-notice { background: #FFF8E6; border-left: 4px solid #F5A524; padding: 12px 16px; border-radius: 8px; font-size: 14px; color: #6B5310; }\n.entry-content .wp-block-button__link { border-radius: 10px; font-weight: 600; }\n.wp-block-button.is-style-outline .wp-block-button__link { border: 2px solid currentColor; background: transparent; }\n\n/* ---------- Hero ---------- */\n.sd-hero { background: radial-gradient(1200px 600px at 85% 40%, rgba(30,111,217,.35), transparent 60%), linear-gradient(135deg, var(--global-palette3) 0%, var(--global-palette4) 100%); padding: 64px 24px 40px; color: #fff; }\n.sd-hero .sd-hero-cols { max-width: 1240px; margin: 0 auto; gap: 40px; }\n.sd-hero .sd-eyebrow { color: #8DB8F2; }\n.sd-hero h1.sd-hero-title { color: #fff; font-size: clamp(34px, 5vw, 58px); line-height: 1.08; margin: 0 0 18px; letter-spacing: -.02em; }\n.sd-hero .sd-hero-text { color: #C9D2DE; font-size: 18px; max-width: 560px; }\n.sd-hero .sd-hero-points { color: #AEB8C6; font-size: 14px; margin-top: 18px; }\n.sd-hero .wp-block-button.is-style-outline .wp-block-button__link { color: #fff; }\n.sd-hero .wp-block-button.is-style-outline .wp-block-button__link:hover { background: #fff; color: var(--global-palette3); }\n.sd-hero figure { margin: 0; }\n\n/* ---------- Trust bar ---------- */\n.sd-trust { background: #fff; border-bottom: 1px solid var(--global-palette7); padding: 28px 24px; }\n.sd-trust .sd-trust-cols { max-width: 1240px; margin: 0 auto; gap: 24px; }\n.sd-trust .wp-block-column { display: grid; grid-template-columns: 48px 1fr; column-gap: 14px; align-items: center; }\n.sd-trust .sd-trust-icon { grid-row: span 2; width: 48px; height: 48px; border-radius: 12px; background: var(--global-palette8); display: flex; align-items: center; justify-content: center; font-size: 22px; margin: 0; }\n.sd-trust h3 { font-size: 16px !important; margin: 0 !important; }\n.sd-trust p:not(.sd-trust-icon) { margin: 0; font-size: 14px; color: var(--global-palette6); }\n\n/* ---------- Category tiles ---------- */\n.sd-tiles { max-width: 1240px; margin: 0 auto 24px !important; gap: 24px !important; }\n.sd-tile { background: #fff; border: 1px solid var(--global-palette7); border-radius: 16px; overflow: hidden; text-align: center; padding-bottom: 18px; transition: transform .2s ease, box-shadow .2s ease; }\n.sd-tile:hover { transform: translateY(-4px); box-shadow: 0 14px 30px rgba(17,24,39,.08); }\n.sd-tile figure { margin: 0 0 12px !important; }\n.sd-tile img { width: 100%; height: auto; display: block; }\n.sd-tile .sd-tile-title { font-size: 19px !important; margin: 0 0 4px !important; }\n.sd-tile .sd-tile-title a { color: var(--global-palette3); text-decoration: none; }\n.sd-tile .sd-tile-text { color: var(--global-palette6); font-size: 14px; margin: 0; }\n\n/* ---------- Product grids on pages ---------- */\n.sd-section .wc-block-grid { max-width: 1240px; margin: 0 auto 24px; }\n.wc-block-grid__product { background: #fff; border: 1px solid var(--global-palette7); border-radius: 14px; padding: 14px 14px 20px !important; }\n.wc-block-grid__product-image img { border-radius: 10px; }\n.wc-block-grid__product-title { font-weight: 700; color: var(--global-palette3); font-size: 16px !important; }\n.wc-block-grid__product-price { color: var(--global-palette1); font-weight: 700; }\n.wc-block-grid__products { gap: 0; }\n\n/* ---------- Kit promo ---------- */\n.sd-promo { background: linear-gradient(135deg, var(--global-palette1) 0%, var(--global-palette2) 100%); padding: 64px 24px; color: #fff; }\n.sd-promo > .wp-block-columns { max-width: 1240px; margin: 0 auto; gap: 40px; }\n.sd-promo h2, .sd-promo .sd-eyebrow { color: #fff; }\n.sd-promo .sd-eyebrow { opacity: .8; }\n.sd-promo p, .sd-promo li { color: #E3ECFA; }\n.sd-promo .wp-block-button__link { background: #fff !important; color: var(--global-palette1) !important; }\n.sd-promo figure { margin: 0; }\n\n/* ---------- Steps ---------- */\n.sd-section > .wp-block-columns { max-width: 1240px; margin-left: auto; margin-right: auto; gap: 24px; }\n.sd-step { background: #fff; border-radius: 16px; padding: 28px; border: 1px solid var(--global-palette7); }\n.sd-step-num { width: 44px; height: 44px; border-radius: 50%; background: var(--global-palette1); color: #fff; font-weight: 800; display: flex; align-items: center; justify-content: center; font-size: 18px; margin-bottom: 14px !important; }\n.sd-step h3 { font-size: 19px !important; }\n\n/* ---------- FAQ accordion ---------- */\n.sd-faq { border: 1px solid var(--global-palette7); border-radius: 12px; padding: 0; margin-bottom: 12px !important; background: #fff; }\n.sd-faq summary { cursor: pointer; padding: 16px 20px; font-weight: 600; color: var(--global-palette3); list-style: none; position: relative; padding-right: 48px; }\n.sd-faq summary::-webkit-details-marker { display: none; }\n.sd-faq summary::after { content: \"+\"; position: absolute; right: 20px; top: 50%; transform: translateY(-50%); font-size: 22px; color: var(--global-palette1); }\n.sd-faq[open] summary::after { content: \"–\"; }\n.sd-faq > p { padding: 0 20px 16px; margin: 0; }\n\n/* ---------- CTA ---------- */\n.sd-cta { background: var(--global-palette8); padding: 64px 24px; border-top: 1px solid var(--global-palette7); }\n\n/* ---------- Contact ---------- */\n.sd-contact-info { background: var(--global-palette8); border-radius: 16px; padding: 28px !important; }\n.sd-contact-form { background: #fff; border: 1px solid var(--global-palette7); border-radius: 16px; padding: 28px !important; }\n.sd-form label { display: block; font-weight: 600; color: var(--global-palette3); font-size: 14px; margin-bottom: 14px; }\n.sd-form input:not([type=submit]), .sd-form select, .sd-form textarea { width: 100%; margin-top: 6px; border-radius: 10px; border: 1px solid var(--global-palette7); padding: 12px 14px; font-weight: 400; }\n.sd-form textarea { height: 140px; }\n.sd-form input[type=submit] { width: 100%; }\n\n/* ---------- Shop / product pages ---------- */\n.woocommerce ul.products li.product { border: 1px solid var(--global-palette7); border-radius: 14px; padding: 12px 12px 16px; background: #fff; }\n.woocommerce ul.products li.product .woocommerce-loop-product__title { font-size: 16px; font-weight: 700; }\n.woocommerce ul.products li.product .price { color: var(--global-palette1); font-weight: 700; }\n.woocommerce span.onsale { background: #E11D48; border-radius: 999px; }\n.single-product div.product .price { color: var(--global-palette1); font-weight: 700; }\n.single-product .woocommerce-product-details__short-description ul { padding-left: 18px; }\n.woocommerce div.product .stock.in-stock { color: #13612e; font-weight: 600; }\n.woocommerce div.product .stock.out-of-stock { color: #b82105; font-weight: 600; }\n.primary-sidebar .widget { margin-bottom: 28px; }\n.primary-sidebar h4 { font-size: 15px; text-transform: uppercase; letter-spacing: .08em; }\n\n/* ---------- Footer ---------- */\n.site-footer h4 { color: #fff; font-size: 16px; margin-bottom: 14px; }\n.site-footer .widget_nav_menu ul { list-style: none; padding: 0; margin: 0; }\n.site-footer .widget_nav_menu li { margin-bottom: 8px; }\n\n/* ---------- Mobile ---------- */\n@media (max-width: 781px) {\n	.sd-section, .sd-promo, .sd-cta { padding: 48px 18px; }\n	.sd-hero { padding: 40px 18px 24px; text-align: left; }\n	.sd-hero .sd-hero-text { font-size: 16px; }\n	.sd-trust .sd-trust-cols { display: grid !important; grid-template-columns: 1fr 1fr; gap: 16px; }\n	.sd-trust .wp-block-column { grid-template-columns: 40px 1fr; }\n	.sd-trust .sd-trust-icon { width: 40px; height: 40px; font-size: 18px; }\n	.sd-tiles { display: grid !important; grid-template-columns: 1fr 1fr; gap: 14px !important; margin-bottom: 14px !important; }\n	.sd-tile .sd-tile-title { font-size: 16px !important; }\n	.sd-tile .sd-tile-text { font-size: 12px; padding: 0 6px; }\n}\n','kadence','','inherit','closed','closed','','100-revision-v1','','','2026-12-26 00:25:55','2026-12-25 19:25:55','',100,'http://localhost/shinedrive/?p=101',0,'revision','',0);
INSERT INTO `wp_posts` VALUES (102,0,'2026-12-26 00:26:23','2026-12-25 19:26:23','/* =========================================================\n   ShineDrive – section styles\n   Colours use the Kadence Global Palette (Customizer > Colors),\n   so changing the palette there updates the whole site.\n   palette1 = accent blue, palette3/4 = charcoal, palette8 = light bg\n   ========================================================= */\n\n/* ---------- Shared ---------- */\n.sd-center { text-align: center; }\n.sd-eyebrow { color: var(--global-palette1); font-weight: 700; font-size: 13px !important; letter-spacing: .14em; text-transform: uppercase; margin-bottom: 8px !important; }\n.sd-section { padding: 72px 24px; }\n.sd-section-alt { background: var(--global-palette8); }\n.sd-narrow .wp-block-group__inner-container { max-width: 820px; margin: 0 auto; }\n.sd-notice { background: #FFF8E6; border-left: 4px solid #F5A524; padding: 12px 16px; border-radius: 8px; font-size: 14px; color: #6B5310; }\n.entry-content .wp-block-button__link { border-radius: 10px; font-weight: 600; }\n.wp-block-button.is-style-outline .wp-block-button__link { border: 2px solid currentColor; background: transparent; }\n\n/* ---------- Hero ---------- */\n.sd-hero { background: radial-gradient(1200px 600px at 85% 40%, rgba(30,111,217,.35), transparent 60%), linear-gradient(135deg, var(--global-palette3) 0%, var(--global-palette4) 100%); padding: 64px 24px 40px; color: #fff; }\n.sd-hero .sd-hero-cols { max-width: 1240px; margin: 0 auto; gap: 40px; }\n.sd-hero .sd-eyebrow { color: #8DB8F2; }\n.sd-hero h1.sd-hero-title { color: #fff; font-size: clamp(34px, 5vw, 58px); line-height: 1.08; margin: 0 0 18px; letter-spacing: -.02em; }\n.sd-hero .sd-hero-text { color: #C9D2DE; font-size: 18px; max-width: 560px; }\n.sd-hero .sd-hero-points { color: #AEB8C6; font-size: 14px; margin-top: 18px; }\n.sd-hero .wp-block-button.is-style-outline .wp-block-button__link { color: #fff; }\n.sd-hero .wp-block-button.is-style-outline .wp-block-button__link:hover { background: #fff; color: var(--global-palette3); }\n.sd-hero figure { margin: 0; }\n\n/* ---------- Trust bar ---------- */\n.sd-trust { background: #fff; border-bottom: 1px solid var(--global-palette7); padding: 28px 24px; }\n.sd-trust .sd-trust-cols { max-width: 1240px; margin: 0 auto; gap: 24px; }\n.sd-trust .wp-block-column { display: grid; grid-template-columns: 48px 1fr; column-gap: 14px; align-items: center; }\n.sd-trust .sd-trust-icon { grid-row: span 2; width: 48px; height: 48px; border-radius: 12px; background: var(--global-palette8); display: flex; align-items: center; justify-content: center; font-size: 22px; margin: 0; }\n.sd-trust h3 { font-size: 16px !important; margin: 0 !important; }\n.sd-trust p:not(.sd-trust-icon) { margin: 0; font-size: 14px; color: var(--global-palette6); }\n\n/* ---------- Category tiles ---------- */\n.sd-tiles { max-width: 1240px; margin: 0 auto 24px !important; gap: 24px !important; }\n.sd-tile { background: #fff; border: 1px solid var(--global-palette7); border-radius: 16px; overflow: hidden; text-align: center; padding-bottom: 18px; transition: transform .2s ease, box-shadow .2s ease; }\n.sd-tile:hover { transform: translateY(-4px); box-shadow: 0 14px 30px rgba(17,24,39,.08); }\n.sd-tile figure { margin: 0 0 12px !important; }\n.sd-tile img { width: 100%; height: auto; display: block; }\n.sd-tile .sd-tile-title { font-size: 19px !important; margin: 0 0 4px !important; }\n.sd-tile .sd-tile-title a { color: var(--global-palette3); text-decoration: none; }\n.sd-tile .sd-tile-text { color: var(--global-palette6); font-size: 14px; margin: 0; }\n\n/* ---------- Product grids on pages ---------- */\n.sd-section .wc-block-grid { max-width: 1240px; margin: 0 auto 24px; }\n.wc-block-grid__product { background: #fff; border: 1px solid var(--global-palette7); border-radius: 14px; padding: 14px 14px 20px !important; }\n.wc-block-grid__product-image img { border-radius: 10px; }\n.wc-block-grid__product-title { font-weight: 700; color: var(--global-palette3); font-size: 16px !important; }\n.wc-block-grid__product-price { color: var(--global-palette1); font-weight: 700; }\n.wc-block-grid__products { gap: 0; }\n\n/* ---------- Kit promo ---------- */\n.sd-promo { background: linear-gradient(135deg, var(--global-palette1) 0%, var(--global-palette2) 100%); padding: 64px 24px; color: #fff; }\n.sd-promo .wp-block-columns { max-width: 1240px; margin: 0 auto; gap: 40px; }\n.sd-promo h2, .sd-promo .sd-eyebrow { color: #fff; }\n.sd-promo .sd-eyebrow { opacity: .8; }\n.sd-promo p, .sd-promo li { color: #E3ECFA; }\n.sd-promo .wp-block-button__link { background: #fff !important; color: var(--global-palette1) !important; }\n.sd-promo figure { margin: 0; }\n\n/* ---------- Steps ---------- */\n.sd-section .wp-block-columns { max-width: 1240px; margin-left: auto; margin-right: auto; gap: 24px; }\n.sd-step { background: #fff; border-radius: 16px; padding: 28px; border: 1px solid var(--global-palette7); }\n.sd-step-num { width: 44px; height: 44px; border-radius: 50%; background: var(--global-palette1); color: #fff; font-weight: 800; display: flex; align-items: center; justify-content: center; font-size: 18px; margin-bottom: 14px !important; }\n.sd-step h3 { font-size: 19px !important; }\n\n/* ---------- FAQ accordion ---------- */\n.sd-faq { border: 1px solid var(--global-palette7); border-radius: 12px; padding: 0; margin-bottom: 12px !important; background: #fff; }\n.sd-faq summary { cursor: pointer; padding: 16px 20px; font-weight: 600; color: var(--global-palette3); list-style: none; position: relative; padding-right: 48px; }\n.sd-faq summary::-webkit-details-marker { display: none; }\n.sd-faq summary::after { content: \"+\"; position: absolute; right: 20px; top: 50%; transform: translateY(-50%); font-size: 22px; color: var(--global-palette1); }\n.sd-faq[open] summary::after { content: \"–\"; }\n.sd-faq > p { padding: 0 20px 16px; margin: 0; }\n\n/* ---------- CTA ---------- */\n.sd-cta { background: var(--global-palette8); padding: 64px 24px; border-top: 1px solid var(--global-palette7); }\n\n/* ---------- Contact ---------- */\n.sd-contact-info { background: var(--global-palette8); border-radius: 16px; padding: 28px !important; }\n.sd-contact-form { background: #fff; border: 1px solid var(--global-palette7); border-radius: 16px; padding: 28px !important; }\n.sd-form label { display: block; font-weight: 600; color: var(--global-palette3); font-size: 14px; margin-bottom: 14px; }\n.sd-form input:not([type=submit]), .sd-form select, .sd-form textarea { width: 100%; margin-top: 6px; border-radius: 10px; border: 1px solid var(--global-palette7); padding: 12px 14px; font-weight: 400; }\n.sd-form textarea { height: 140px; }\n.sd-form input[type=submit] { width: 100%; }\n\n/* ---------- Shop / product pages ---------- */\n.woocommerce ul.products li.product { border: 1px solid var(--global-palette7); border-radius: 14px; padding: 12px 12px 16px; background: #fff; }\n.woocommerce ul.products li.product .woocommerce-loop-product__title { font-size: 16px; font-weight: 700; }\n.woocommerce ul.products li.product .price { color: var(--global-palette1); font-weight: 700; }\n.woocommerce span.onsale { background: #E11D48; border-radius: 999px; }\n.single-product div.product .price { color: var(--global-palette1); font-weight: 700; }\n.single-product .woocommerce-product-details__short-description ul { padding-left: 18px; }\n.woocommerce div.product .stock.in-stock { color: #13612e; font-weight: 600; }\n.woocommerce div.product .stock.out-of-stock { color: #b82105; font-weight: 600; }\n.primary-sidebar .widget { margin-bottom: 28px; }\n.primary-sidebar h4 { font-size: 15px; text-transform: uppercase; letter-spacing: .08em; }\n\n/* ---------- Footer ---------- */\n.site-footer h4 { color: #fff; font-size: 16px; margin-bottom: 14px; }\n.site-footer .widget_nav_menu ul { list-style: none; padding: 0; margin: 0; }\n.site-footer .widget_nav_menu li { margin-bottom: 8px; }\n\n/* ---------- Mobile ---------- */\n@media (max-width: 781px) {\n	.sd-section, .sd-promo, .sd-cta { padding: 48px 18px; }\n	.sd-hero { padding: 40px 18px 24px; text-align: left; }\n	.sd-hero .sd-hero-text { font-size: 16px; }\n	.sd-trust .sd-trust-cols { display: grid !important; grid-template-columns: 1fr 1fr; gap: 16px; }\n	.sd-trust .wp-block-column { grid-template-columns: 40px 1fr; }\n	.sd-trust .sd-trust-icon { width: 40px; height: 40px; font-size: 18px; }\n	.sd-tiles { display: grid !important; grid-template-columns: 1fr 1fr; gap: 14px !important; margin-bottom: 14px !important; }\n	.sd-tile .sd-tile-title { font-size: 16px !important; }\n	.sd-tile .sd-tile-text { font-size: 12px; padding: 0 6px; }\n}\n','kadence','','inherit','closed','closed','','100-revision-v1','','','2026-12-26 00:26:23','2026-12-25 19:26:23','',100,'http://localhost/shinedrive/?p=102',0,'revision','',0);
INSERT INTO `wp_posts` VALUES (103,0,'2026-12-26 00:28:43','2026-12-25 19:28:43','/* =========================================================\n   ShineDrive – section styles\n   Colours use the Kadence Global Palette (Customizer > Colors),\n   so changing the palette there updates the whole site.\n   palette1 = accent blue, palette3/4 = charcoal, palette8 = light bg\n   ========================================================= */\n\n/* ---------- Shared ---------- */\n.sd-center { text-align: center; }\n.sd-eyebrow { color: var(--global-palette1); font-weight: 700; font-size: 13px !important; letter-spacing: .14em; text-transform: uppercase; margin-bottom: 8px !important; }\n.sd-section { padding: 72px 24px; }\n.sd-section-alt { background: var(--global-palette8); }\n.sd-narrow .wp-block-group__inner-container { max-width: 820px; margin: 0 auto; }\n.sd-notice { background: #FFF8E6; border-left: 4px solid #F5A524; padding: 12px 16px; border-radius: 8px; font-size: 14px; color: #6B5310; }\n.entry-content .wp-block-button__link { border-radius: 10px; font-weight: 600; }\n.wp-block-button.is-style-outline .wp-block-button__link { border: 2px solid currentColor; background: transparent; }\n\n/* ---------- Hero ---------- */\n.sd-hero { background: radial-gradient(1200px 600px at 85% 40%, rgba(30,111,217,.35), transparent 60%), linear-gradient(135deg, var(--global-palette3) 0%, var(--global-palette4) 100%); padding: 64px 24px 40px; color: #fff; }\n.sd-hero .sd-hero-cols { max-width: 1240px; margin: 0 auto; gap: 40px; }\n.sd-hero .sd-eyebrow { color: #8DB8F2; }\n.sd-hero h1.sd-hero-title { color: #fff; font-size: clamp(34px, 5vw, 58px); line-height: 1.08; margin: 0 0 18px; letter-spacing: -.02em; }\n.sd-hero .sd-hero-text { color: #C9D2DE; font-size: 18px; max-width: 560px; }\n.sd-hero .sd-hero-points { color: #AEB8C6; font-size: 14px; margin-top: 18px; }\n.sd-hero .wp-block-button.is-style-outline .wp-block-button__link { color: #fff; }\n.sd-hero .wp-block-button.is-style-outline .wp-block-button__link:hover { background: #fff; color: var(--global-palette3); }\n.sd-hero figure { margin: 0; }\n\n/* ---------- Trust bar ---------- */\n.sd-trust { background: #fff; border-bottom: 1px solid var(--global-palette7); padding: 28px 24px; }\n.sd-trust .sd-trust-cols { max-width: 1240px; margin: 0 auto; gap: 24px; }\n.sd-trust .wp-block-column { display: grid; grid-template-columns: 48px 1fr; column-gap: 14px; align-items: center; }\n.sd-trust .sd-trust-icon { grid-row: span 2; width: 48px; height: 48px; border-radius: 12px; background: var(--global-palette8); display: flex; align-items: center; justify-content: center; font-size: 22px; margin: 0; }\n.sd-trust h3 { font-size: 16px !important; margin: 0 !important; }\n.sd-trust p:not(.sd-trust-icon) { margin: 0; font-size: 14px; color: var(--global-palette6); }\n\n/* ---------- Category tiles ---------- */\n.sd-tiles { max-width: 1240px; margin: 0 auto 24px !important; gap: 24px !important; }\n.sd-tile { background: #fff; border: 1px solid var(--global-palette7); border-radius: 16px; overflow: hidden; text-align: center; padding-bottom: 18px; transition: transform .2s ease, box-shadow .2s ease; }\n.sd-tile:hover { transform: translateY(-4px); box-shadow: 0 14px 30px rgba(17,24,39,.08); }\n.sd-tile figure { margin: 0 0 12px !important; }\n.sd-tile img { width: 100%; height: auto; display: block; }\n.sd-tile .sd-tile-title { font-size: 19px !important; margin: 0 0 4px !important; }\n.sd-tile .sd-tile-title a { color: var(--global-palette3); text-decoration: none; }\n.sd-tile .sd-tile-text { color: var(--global-palette6); font-size: 14px; margin: 0; }\n\n/* ---------- Product grids on pages ---------- */\n.sd-section .wc-block-grid { max-width: 1240px; margin: 0 auto 24px; }\n.wc-block-grid__product { background: #fff; border: 1px solid var(--global-palette7); border-radius: 14px; padding: 14px 14px 20px !important; }\n.wc-block-grid__product-image img { border-radius: 10px; }\n.wc-block-grid__product-title { font-weight: 700; color: var(--global-palette3); font-size: 16px !important; }\n.wc-block-grid__product-price { color: var(--global-palette1); font-weight: 700; }\n.wc-block-grid__products { gap: 0; }\n\n/* ---------- Kit promo ---------- */\n.sd-promo { background: linear-gradient(135deg, var(--global-palette1) 0%, var(--global-palette2) 100%); padding: 64px 24px; color: #fff; }\n.sd-promo .wp-block-columns { max-width: 1240px; margin: 0 auto; gap: 40px; }\n.sd-promo h2, .sd-promo .sd-eyebrow { color: #fff; }\n.sd-promo .sd-eyebrow { opacity: .8; }\n.sd-promo p, .sd-promo li { color: #E3ECFA; }\n.sd-promo .wp-block-button__link { background: #fff !important; color: var(--global-palette1) !important; }\n.sd-promo figure { margin: 0; }\n\n/* ---------- Steps ---------- */\n.sd-section .wp-block-columns { max-width: 1240px; margin-left: auto; margin-right: auto; gap: 24px; }\n.sd-step { background: #fff; border-radius: 16px; padding: 28px; border: 1px solid var(--global-palette7); }\n.sd-step-num { width: 44px; height: 44px; border-radius: 50%; background: var(--global-palette1); color: #fff; font-weight: 800; display: flex; align-items: center; justify-content: center; font-size: 18px; margin-bottom: 14px !important; }\n.sd-step h3 { font-size: 19px !important; }\n\n/* ---------- FAQ accordion ---------- */\n.sd-faq { border: 1px solid var(--global-palette7); border-radius: 12px; padding: 0; margin-bottom: 12px !important; background: #fff; }\n.sd-faq summary { cursor: pointer; padding: 16px 20px; font-weight: 600; color: var(--global-palette3); list-style: none; position: relative; padding-right: 48px; }\n.sd-faq summary::-webkit-details-marker { display: none; }\n.sd-faq summary::after { content: \"+\"; position: absolute; right: 20px; top: 50%; transform: translateY(-50%); font-size: 22px; color: var(--global-palette1); }\n.sd-faq[open] summary::after { content: \"–\"; }\n.sd-faq > p { padding: 0 20px 16px; margin: 0; }\n\n/* ---------- CTA ---------- */\n.sd-cta { background: var(--global-palette8); padding: 64px 24px; border-top: 1px solid var(--global-palette7); }\n\n/* ---------- Contact ---------- */\n.sd-contact-info { background: var(--global-palette8); border-radius: 16px; padding: 28px !important; }\n.sd-contact-form { background: #fff; border: 1px solid var(--global-palette7); border-radius: 16px; padding: 28px !important; }\n.sd-form label { display: block; font-weight: 600; color: var(--global-palette3); font-size: 14px; margin-bottom: 14px; }\n.sd-form input:not([type=submit]), .sd-form select, .sd-form textarea { width: 100%; margin-top: 6px; border-radius: 10px; border: 1px solid var(--global-palette7); padding: 12px 14px; font-weight: 400; }\n.sd-form textarea { height: 140px; }\n.sd-form input[type=submit] { width: 100%; }\n\n/* ---------- Shop / product pages ---------- */\n.woocommerce ul.products li.product { border: 1px solid var(--global-palette7); border-radius: 14px; padding: 12px 12px 16px; background: #fff; }\n.woocommerce ul.products li.product .woocommerce-loop-product__title { font-size: 16px; font-weight: 700; }\n.woocommerce ul.products li.product .price { color: var(--global-palette1); font-weight: 700; }\n.woocommerce span.onsale { background: #E11D48; border-radius: 999px; }\n.single-product div.product .price { color: var(--global-palette1); font-weight: 700; }\n.single-product .woocommerce-product-details__short-description ul { padding-left: 18px; }\n.woocommerce div.product .stock.in-stock { color: #13612e; font-weight: 600; }\n.woocommerce div.product .stock.out-of-stock { color: #b82105; font-weight: 600; }\n.primary-sidebar .widget { margin-bottom: 28px; }\n.primary-sidebar h4 { font-size: 15px; text-transform: uppercase; letter-spacing: .08em; }\n\n/* ---------- Footer ---------- */\n.site-footer h4 { color: #fff; font-size: 16px; margin-bottom: 14px; }\n.site-footer .widget_nav_menu ul { list-style: none; padding: 0; margin: 0; }\n.site-footer .widget_nav_menu li { margin-bottom: 8px; }\n\n/* ---------- Mobile ---------- */\n@media (max-width: 781px) {\n	.sd-section, .sd-promo, .sd-cta { padding: 48px 18px; }\n	.sd-hero { padding: 40px 18px 24px; text-align: left; }\n	.sd-hero .sd-hero-text { font-size: 16px; }\n	.sd-trust .sd-trust-cols { display: grid !important; grid-template-columns: 1fr 1fr; gap: 16px; }\n	.sd-trust .wp-block-column { grid-template-columns: 40px 1fr; }\n	.sd-trust .sd-trust-icon { width: 40px; height: 40px; font-size: 18px; }\n	.sd-tiles { display: grid !important; grid-template-columns: 1fr 1fr; gap: 14px !important; margin-bottom: 14px !important; }\n	.sd-tile .sd-tile-title { font-size: 16px !important; }\n	.sd-tile .sd-tile-text { font-size: 12px; padding: 0 6px; }\n}\n\n/* Shop sidebar widget titles */\n.primary-sidebar .widget-title, .primary-sidebar h2.widgettitle { font-size: 15px; text-transform: uppercase; letter-spacing: .08em; }\n.primary-sidebar ul.wp-block-list, .primary-sidebar .wc-block-product-categories-list { padding-left: 0; list-style: none; }\n.primary-sidebar li { margin-bottom: 6px; }\n','kadence','','inherit','closed','closed','','100-revision-v1','','','2026-12-26 00:28:43','2026-12-25 19:28:43','',100,'http://localhost/shinedrive/?p=103',0,'revision','',0);
INSERT INTO `wp_posts` VALUES (104,0,'2026-12-26 00:29:10','2026-12-25 19:29:10','','','','draft','closed','closed','','','','','2026-12-26 00:29:10','2026-12-25 19:29:10','',0,'http://localhost/shinedrive/?post_type=shop_order_placehold&p=104',0,'shop_order_placehold','',5);
INSERT INTO `wp_posts` VALUES (105,0,'2026-12-26 00:30:37','2026-12-25 19:30:37','/* =========================================================\n   ShineDrive – section styles\n   Colours use the Kadence Global Palette (Customizer > Colors),\n   so changing the palette there updates the whole site.\n   palette1 = accent blue, palette3/4 = charcoal, palette8 = light bg\n   ========================================================= */\n\n/* ---------- Shared ---------- */\n.sd-center { text-align: center; }\n.sd-eyebrow { color: var(--global-palette1); font-weight: 700; font-size: 13px !important; letter-spacing: .14em; text-transform: uppercase; margin-bottom: 8px !important; }\n.sd-section { padding: 72px 24px; }\n.sd-section-alt { background: var(--global-palette8); }\n.sd-narrow .wp-block-group__inner-container { max-width: 820px; margin: 0 auto; }\n.sd-notice { background: #FFF8E6; border-left: 4px solid #F5A524; padding: 12px 16px; border-radius: 8px; font-size: 14px; color: #6B5310; }\n.entry-content .wp-block-button__link { border-radius: 10px; font-weight: 600; }\n.wp-block-button.is-style-outline .wp-block-button__link { border: 2px solid currentColor; background: transparent; }\n\n/* ---------- Hero ---------- */\n.sd-hero { background: radial-gradient(1200px 600px at 85% 40%, rgba(30,111,217,.35), transparent 60%), linear-gradient(135deg, var(--global-palette3) 0%, var(--global-palette4) 100%); padding: 64px 24px 40px; color: #fff; }\n.sd-hero .sd-hero-cols { max-width: 1240px; margin: 0 auto; gap: 40px; }\n.sd-hero .sd-eyebrow { color: #8DB8F2; }\n.sd-hero h1.sd-hero-title { color: #fff; font-size: clamp(34px, 5vw, 58px); line-height: 1.08; margin: 0 0 18px; letter-spacing: -.02em; }\n.sd-hero .sd-hero-text { color: #C9D2DE; font-size: 18px; max-width: 560px; }\n.sd-hero .sd-hero-points { color: #AEB8C6; font-size: 14px; margin-top: 18px; }\n.sd-hero .wp-block-button.is-style-outline .wp-block-button__link { color: #fff; }\n.sd-hero .wp-block-button.is-style-outline .wp-block-button__link:hover { background: #fff; color: var(--global-palette3); }\n.sd-hero figure { margin: 0; }\n\n/* ---------- Trust bar ---------- */\n.sd-trust { background: #fff; border-bottom: 1px solid var(--global-palette7); padding: 28px 24px; }\n.sd-trust .sd-trust-cols { max-width: 1240px; margin: 0 auto; gap: 24px; }\n.sd-trust .wp-block-column { display: grid; grid-template-columns: 48px 1fr; column-gap: 14px; align-items: center; }\n.sd-trust .sd-trust-icon { grid-row: span 2; width: 48px; height: 48px; border-radius: 12px; background: var(--global-palette8); display: flex; align-items: center; justify-content: center; font-size: 22px; margin: 0; }\n.sd-trust h3 { font-size: 16px !important; margin: 0 !important; }\n.sd-trust p:not(.sd-trust-icon) { margin: 0; font-size: 14px; color: var(--global-palette6); }\n\n/* ---------- Category tiles ---------- */\n.sd-tiles { max-width: 1240px; margin: 0 auto 24px !important; gap: 24px !important; }\n.sd-tile { background: #fff; border: 1px solid var(--global-palette7); border-radius: 16px; overflow: hidden; text-align: center; padding-bottom: 18px; transition: transform .2s ease, box-shadow .2s ease; }\n.sd-tile:hover { transform: translateY(-4px); box-shadow: 0 14px 30px rgba(17,24,39,.08); }\n.sd-tile figure { margin: 0 0 12px !important; }\n.sd-tile img { width: 100%; height: auto; display: block; }\n.sd-tile .sd-tile-title { font-size: 19px !important; margin: 0 0 4px !important; }\n.sd-tile .sd-tile-title a { color: var(--global-palette3); text-decoration: none; }\n.sd-tile .sd-tile-text { color: var(--global-palette6); font-size: 14px; margin: 0; }\n\n/* ---------- Product grids on pages ---------- */\n.sd-section .wc-block-grid { max-width: 1240px; margin: 0 auto 24px; }\n.wc-block-grid__product { background: #fff; border: 1px solid var(--global-palette7); border-radius: 14px; padding: 14px 14px 20px !important; }\n.wc-block-grid__product-image img { border-radius: 10px; }\n.wc-block-grid__product-title { font-weight: 700; color: var(--global-palette3); font-size: 16px !important; }\n.wc-block-grid__product-price { color: var(--global-palette1); font-weight: 700; }\n.wc-block-grid__products { gap: 0; }\n\n/* ---------- Kit promo ---------- */\n.sd-promo { background: linear-gradient(135deg, var(--global-palette1) 0%, var(--global-palette2) 100%); padding: 64px 24px; color: #fff; }\n.sd-promo .wp-block-columns { max-width: 1240px; margin: 0 auto; gap: 40px; }\n.sd-promo h2, .sd-promo .sd-eyebrow { color: #fff; }\n.sd-promo .sd-eyebrow { opacity: .8; }\n.sd-promo p, .sd-promo li { color: #E3ECFA; }\n.sd-promo .wp-block-button__link { background: #fff !important; color: var(--global-palette1) !important; }\n.sd-promo figure { margin: 0; }\n\n/* ---------- Steps ---------- */\n.sd-section .wp-block-columns { max-width: 1240px; margin-left: auto; margin-right: auto; gap: 24px; }\n.sd-step { background: #fff; border-radius: 16px; padding: 28px; border: 1px solid var(--global-palette7); }\n.sd-step-num { width: 44px; height: 44px; border-radius: 50%; background: var(--global-palette1); color: #fff; font-weight: 800; display: flex; align-items: center; justify-content: center; font-size: 18px; margin-bottom: 14px !important; }\n.sd-step h3 { font-size: 19px !important; }\n\n/* ---------- FAQ accordion ---------- */\n.sd-faq { border: 1px solid var(--global-palette7); border-radius: 12px; padding: 0; margin-bottom: 12px !important; background: #fff; }\n.sd-faq summary { cursor: pointer; padding: 16px 20px; font-weight: 600; color: var(--global-palette3); list-style: none; position: relative; padding-right: 48px; }\n.sd-faq summary::-webkit-details-marker { display: none; }\n.sd-faq summary::after { content: \"+\"; position: absolute; right: 20px; top: 50%; transform: translateY(-50%); font-size: 22px; color: var(--global-palette1); }\n.sd-faq[open] summary::after { content: \"–\"; }\n.sd-faq > p { padding: 0 20px 16px; margin: 0; }\n\n/* ---------- CTA ---------- */\n.sd-cta { background: var(--global-palette8); padding: 64px 24px; border-top: 1px solid var(--global-palette7); }\n\n/* ---------- Contact ---------- */\n.sd-contact-info { background: var(--global-palette8); border-radius: 16px; padding: 28px !important; }\n.sd-contact-form { background: #fff; border: 1px solid var(--global-palette7); border-radius: 16px; padding: 28px !important; }\n.sd-form label { display: block; font-weight: 600; color: var(--global-palette3); font-size: 14px; margin-bottom: 14px; }\n.sd-form input:not([type=submit]), .sd-form select, .sd-form textarea { width: 100%; margin-top: 6px; border-radius: 10px; border: 1px solid var(--global-palette7); padding: 12px 14px; font-weight: 400; }\n.sd-form textarea { height: 140px; }\n.sd-form input[type=submit] { width: 100%; }\n\n/* ---------- Shop / product pages ---------- */\n.woocommerce ul.products li.product { border: 1px solid var(--global-palette7); border-radius: 14px; padding: 12px 12px 16px; background: #fff; }\n.woocommerce ul.products li.product .woocommerce-loop-product__title { font-size: 16px; font-weight: 700; }\n.woocommerce ul.products li.product .price { color: var(--global-palette1); font-weight: 700; }\n.woocommerce span.onsale { background: #E11D48; border-radius: 999px; }\n.single-product div.product .price { color: var(--global-palette1); font-weight: 700; }\n.single-product .woocommerce-product-details__short-description ul { padding-left: 18px; }\n.woocommerce div.product .stock.in-stock { color: #13612e; font-weight: 600; }\n.woocommerce div.product .stock.out-of-stock { color: #b82105; font-weight: 600; }\n.primary-sidebar .widget { margin-bottom: 28px; }\n.primary-sidebar h4 { font-size: 15px; text-transform: uppercase; letter-spacing: .08em; }\n\n/* ---------- Footer ---------- */\n.site-footer h4 { color: #fff; font-size: 16px; margin-bottom: 14px; }\n.site-footer .widget_nav_menu ul { list-style: none; padding: 0; margin: 0; }\n.site-footer .widget_nav_menu li { margin-bottom: 8px; }\n\n/* ---------- Mobile ---------- */\n@media (max-width: 781px) {\n	.sd-section, .sd-promo, .sd-cta { padding: 48px 18px; }\n	.sd-hero { padding: 40px 18px 24px; text-align: left; }\n	.sd-hero .sd-hero-text { font-size: 16px; }\n	.sd-trust .sd-trust-cols { display: grid !important; grid-template-columns: 1fr 1fr; gap: 16px; }\n	.sd-trust .wp-block-column { grid-template-columns: 40px 1fr; }\n	.sd-trust .sd-trust-icon { width: 40px; height: 40px; font-size: 18px; }\n	.sd-tiles { display: grid !important; grid-template-columns: 1fr 1fr; gap: 14px !important; margin-bottom: 14px !important; }\n	.sd-tile .sd-tile-title { font-size: 16px !important; }\n	.sd-tile .sd-tile-text { font-size: 12px; padding: 0 6px; }\n}\n\n/* Shop sidebar widget titles */\n.primary-sidebar .widget-title, .primary-sidebar h2.widgettitle { font-size: 15px; text-transform: uppercase; letter-spacing: .08em; }\n.primary-sidebar ul.wp-block-list, .primary-sidebar .wc-block-product-categories-list { padding-left: 0; list-style: none; }\n.primary-sidebar li { margin-bottom: 6px; }\n\n/* Side padding inside full-width sections (keeps text off the screen edge) */\n.sd-hero > .wp-block-group__inner-container, .sd-trust > .wp-block-group__inner-container,\n.sd-section > .wp-block-group__inner-container, .sd-promo > .wp-block-group__inner-container,\n.sd-cta > .wp-block-group__inner-container { padding-left: 24px; padding-right: 24px; }\n@media (max-width: 781px) {\n	.sd-hero, .sd-trust, .sd-section, .sd-promo, .sd-cta { padding-left: 0 !important; padding-right: 0 !important; }\n	.sd-hero > .wp-block-group__inner-container, .sd-trust > .wp-block-group__inner-container,\n	.sd-section > .wp-block-group__inner-container, .sd-promo > .wp-block-group__inner-container,\n	.sd-cta > .wp-block-group__inner-container { padding-left: 18px; padding-right: 18px; }\n	.sd-tiles { grid-template-columns: repeat(3, 1fr) !important; gap: 10px !important; margin-bottom: 10px !important; }\n	.sd-tile { border-radius: 12px; padding-bottom: 10px; }\n	.sd-tile .sd-tile-title { font-size: 13px !important; line-height: 1.25; padding: 0 4px; }\n	.sd-tile .sd-tile-text { display: none; }\n	.sd-hero h1.sd-hero-title { font-size: 36px; }\n	.sd-hero .wp-block-buttons .wp-block-button__link { padding: 12px 18px; font-size: 14px; }\n}\n','kadence','','inherit','closed','closed','','100-revision-v1','','','2026-12-26 00:30:37','2026-12-25 19:30:37','',100,'http://localhost/shinedrive/?p=105',0,'revision','',0);
INSERT INTO `wp_posts` VALUES (106,1,'2026-12-26 00:40:19','0000-00-00 00:00:00','','Auto Draft','','auto-draft','closed','closed','','','','','2026-12-26 00:40:19','0000-00-00 00:00:00','',0,'http://localhost/shinedrive/?p=106',0,'post','',0);
/*!40000 ALTER TABLE `wp_posts` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `wp_rank_math_internal_links`
--

LOCK TABLES `wp_rank_math_internal_links` WRITE;
/*!40000 ALTER TABLE `wp_rank_math_internal_links` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_rank_math_internal_links` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `wp_rank_math_internal_meta`
--

LOCK TABLES `wp_rank_math_internal_meta` WRITE;
/*!40000 ALTER TABLE `wp_rank_math_internal_meta` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_rank_math_internal_meta` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `wp_term_relationships`
--

LOCK TABLES `wp_term_relationships` WRITE;
/*!40000 ALTER TABLE `wp_term_relationships` DISABLE KEYS */;
INSERT INTO `wp_term_relationships` VALUES (47,2,0);
INSERT INTO `wp_term_relationships` VALUES (47,16,0);
INSERT INTO `wp_term_relationships` VALUES (47,17,0);
INSERT INTO `wp_term_relationships` VALUES (48,2,0);
INSERT INTO `wp_term_relationships` VALUES (48,19,0);
INSERT INTO `wp_term_relationships` VALUES (49,2,0);
INSERT INTO `wp_term_relationships` VALUES (49,17,0);
INSERT INTO `wp_term_relationships` VALUES (50,2,0);
INSERT INTO `wp_term_relationships` VALUES (50,8,0);
INSERT INTO `wp_term_relationships` VALUES (50,18,0);
INSERT INTO `wp_term_relationships` VALUES (51,4,0);
INSERT INTO `wp_term_relationships` VALUES (51,8,0);
INSERT INTO `wp_term_relationships` VALUES (51,16,0);
INSERT INTO `wp_term_relationships` VALUES (51,22,0);
INSERT INTO `wp_term_relationships` VALUES (51,23,0);
INSERT INTO `wp_term_relationships` VALUES (54,4,0);
INSERT INTO `wp_term_relationships` VALUES (54,8,0);
INSERT INTO `wp_term_relationships` VALUES (54,20,0);
INSERT INTO `wp_term_relationships` VALUES (54,24,0);
INSERT INTO `wp_term_relationships` VALUES (54,25,0);
INSERT INTO `wp_term_relationships` VALUES (54,26,0);
INSERT INTO `wp_term_relationships` VALUES (57,9,0);
INSERT INTO `wp_term_relationships` VALUES (58,2,0);
INSERT INTO `wp_term_relationships` VALUES (58,16,0);
INSERT INTO `wp_term_relationships` VALUES (58,21,0);
INSERT INTO `wp_term_relationships` VALUES (59,2,0);
INSERT INTO `wp_term_relationships` VALUES (59,17,0);
INSERT INTO `wp_term_relationships` VALUES (59,21,0);
INSERT INTO `wp_term_relationships` VALUES (60,2,0);
INSERT INTO `wp_term_relationships` VALUES (60,8,0);
INSERT INTO `wp_term_relationships` VALUES (60,21,0);
INSERT INTO `wp_term_relationships` VALUES (73,27,0);
INSERT INTO `wp_term_relationships` VALUES (74,27,0);
INSERT INTO `wp_term_relationships` VALUES (75,28,0);
INSERT INTO `wp_term_relationships` VALUES (76,28,0);
INSERT INTO `wp_term_relationships` VALUES (77,28,0);
INSERT INTO `wp_term_relationships` VALUES (78,28,0);
INSERT INTO `wp_term_relationships` VALUES (79,28,0);
INSERT INTO `wp_term_relationships` VALUES (80,28,0);
INSERT INTO `wp_term_relationships` VALUES (81,28,0);
INSERT INTO `wp_term_relationships` VALUES (82,28,0);
INSERT INTO `wp_term_relationships` VALUES (83,28,0);
INSERT INTO `wp_term_relationships` VALUES (84,28,0);
INSERT INTO `wp_term_relationships` VALUES (85,28,0);
INSERT INTO `wp_term_relationships` VALUES (86,28,0);
INSERT INTO `wp_term_relationships` VALUES (87,29,0);
INSERT INTO `wp_term_relationships` VALUES (88,29,0);
INSERT INTO `wp_term_relationships` VALUES (89,29,0);
INSERT INTO `wp_term_relationships` VALUES (90,29,0);
INSERT INTO `wp_term_relationships` VALUES (91,29,0);
INSERT INTO `wp_term_relationships` VALUES (92,29,0);
INSERT INTO `wp_term_relationships` VALUES (93,30,0);
INSERT INTO `wp_term_relationships` VALUES (94,30,0);
INSERT INTO `wp_term_relationships` VALUES (95,30,0);
INSERT INTO `wp_term_relationships` VALUES (96,30,0);
INSERT INTO `wp_term_relationships` VALUES (97,30,0);
INSERT INTO `wp_term_relationships` VALUES (98,30,0);
INSERT INTO `wp_term_relationships` VALUES (99,30,0);
/*!40000 ALTER TABLE `wp_term_relationships` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `wp_term_taxonomy`
--

LOCK TABLES `wp_term_taxonomy` WRITE;
/*!40000 ALTER TABLE `wp_term_taxonomy` DISABLE KEYS */;
INSERT INTO `wp_term_taxonomy` VALUES (1,1,'category','',0,0);
INSERT INTO `wp_term_taxonomy` VALUES (2,2,'product_type','',0,7);
INSERT INTO `wp_term_taxonomy` VALUES (3,3,'product_type','',0,0);
INSERT INTO `wp_term_taxonomy` VALUES (4,4,'product_type','',0,2);
INSERT INTO `wp_term_taxonomy` VALUES (5,5,'product_type','',0,0);
INSERT INTO `wp_term_taxonomy` VALUES (6,6,'product_visibility','',0,0);
INSERT INTO `wp_term_taxonomy` VALUES (7,7,'product_visibility','',0,0);
INSERT INTO `wp_term_taxonomy` VALUES (8,8,'product_visibility','',0,4);
INSERT INTO `wp_term_taxonomy` VALUES (9,9,'product_visibility','',0,1);
INSERT INTO `wp_term_taxonomy` VALUES (10,10,'product_visibility','',0,0);
INSERT INTO `wp_term_taxonomy` VALUES (11,11,'product_visibility','',0,0);
INSERT INTO `wp_term_taxonomy` VALUES (12,12,'product_visibility','',0,0);
INSERT INTO `wp_term_taxonomy` VALUES (13,13,'product_visibility','',0,0);
INSERT INTO `wp_term_taxonomy` VALUES (14,14,'product_visibility','',0,0);
INSERT INTO `wp_term_taxonomy` VALUES (15,15,'product_cat','',0,0);
INSERT INTO `wp_term_taxonomy` VALUES (16,16,'product_cat','Shampoos and cleaners for washing your car body at home.',0,3);
INSERT INTO `wp_term_taxonomy` VALUES (17,17,'product_cat','Cleaners for your dashboard, door panels and interior trim.',0,3);
INSERT INTO `wp_term_taxonomy` VALUES (18,18,'product_cat','Keep windows, mirrors and windscreens clear.',0,1);
INSERT INTO `wp_term_taxonomy` VALUES (19,19,'product_cat','Give tyre sidewalls a neat, finished look.',0,1);
INSERT INTO `wp_term_taxonomy` VALUES (20,20,'product_cat','Reusable microfiber cloths for washing, drying and wiping.',0,1);
INSERT INTO `wp_term_taxonomy` VALUES (21,21,'product_cat','Ready-made bundles that save you money and time.',0,3);
INSERT INTO `wp_term_taxonomy` VALUES (22,22,'pa_size','',0,1);
INSERT INTO `wp_term_taxonomy` VALUES (23,23,'pa_size','',0,1);
INSERT INTO `wp_term_taxonomy` VALUES (24,24,'pa_pack','',0,1);
INSERT INTO `wp_term_taxonomy` VALUES (25,25,'pa_pack','',0,1);
INSERT INTO `wp_term_taxonomy` VALUES (26,26,'pa_pack','',0,1);
INSERT INTO `wp_term_taxonomy` VALUES (27,27,'category','',0,2);
INSERT INTO `wp_term_taxonomy` VALUES (28,28,'nav_menu','',0,12);
INSERT INTO `wp_term_taxonomy` VALUES (29,29,'nav_menu','',0,6);
INSERT INTO `wp_term_taxonomy` VALUES (30,30,'nav_menu','',0,7);
/*!40000 ALTER TABLE `wp_term_taxonomy` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `wp_termmeta`
--

LOCK TABLES `wp_termmeta` WRITE;
/*!40000 ALTER TABLE `wp_termmeta` DISABLE KEYS */;
INSERT INTO `wp_termmeta` VALUES (1,16,'thumbnail_id','24');
INSERT INTO `wp_termmeta` VALUES (2,16,'order','0');
INSERT INTO `wp_termmeta` VALUES (3,17,'thumbnail_id','26');
INSERT INTO `wp_termmeta` VALUES (4,17,'order','1');
INSERT INTO `wp_termmeta` VALUES (5,18,'thumbnail_id','25');
INSERT INTO `wp_termmeta` VALUES (6,18,'order','2');
INSERT INTO `wp_termmeta` VALUES (7,19,'thumbnail_id','28');
INSERT INTO `wp_termmeta` VALUES (8,19,'order','3');
INSERT INTO `wp_termmeta` VALUES (9,20,'thumbnail_id','23');
INSERT INTO `wp_termmeta` VALUES (10,20,'order','4');
INSERT INTO `wp_termmeta` VALUES (11,21,'thumbnail_id','27');
INSERT INTO `wp_termmeta` VALUES (12,21,'order','5');
INSERT INTO `wp_termmeta` VALUES (13,22,'order','0');
INSERT INTO `wp_termmeta` VALUES (14,23,'order','1');
INSERT INTO `wp_termmeta` VALUES (15,24,'order','0');
INSERT INTO `wp_termmeta` VALUES (16,25,'order','1');
INSERT INTO `wp_termmeta` VALUES (17,26,'order','2');
INSERT INTO `wp_termmeta` VALUES (18,16,'product_count_product_cat','3');
INSERT INTO `wp_termmeta` VALUES (19,17,'product_count_product_cat','3');
INSERT INTO `wp_termmeta` VALUES (20,19,'product_count_product_cat','1');
INSERT INTO `wp_termmeta` VALUES (21,18,'product_count_product_cat','1');
INSERT INTO `wp_termmeta` VALUES (22,20,'product_count_product_cat','1');
INSERT INTO `wp_termmeta` VALUES (23,21,'product_count_product_cat','3');
/*!40000 ALTER TABLE `wp_termmeta` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `wp_terms`
--

LOCK TABLES `wp_terms` WRITE;
/*!40000 ALTER TABLE `wp_terms` DISABLE KEYS */;
INSERT INTO `wp_terms` VALUES (1,'Uncategorized','uncategorized',0);
INSERT INTO `wp_terms` VALUES (2,'simple','simple',0);
INSERT INTO `wp_terms` VALUES (3,'grouped','grouped',0);
INSERT INTO `wp_terms` VALUES (4,'variable','variable',0);
INSERT INTO `wp_terms` VALUES (5,'external','external',0);
INSERT INTO `wp_terms` VALUES (6,'exclude-from-search','exclude-from-search',0);
INSERT INTO `wp_terms` VALUES (7,'exclude-from-catalog','exclude-from-catalog',0);
INSERT INTO `wp_terms` VALUES (8,'featured','featured',0);
INSERT INTO `wp_terms` VALUES (9,'outofstock','outofstock',0);
INSERT INTO `wp_terms` VALUES (10,'rated-1','rated-1',0);
INSERT INTO `wp_terms` VALUES (11,'rated-2','rated-2',0);
INSERT INTO `wp_terms` VALUES (12,'rated-3','rated-3',0);
INSERT INTO `wp_terms` VALUES (13,'rated-4','rated-4',0);
INSERT INTO `wp_terms` VALUES (14,'rated-5','rated-5',0);
INSERT INTO `wp_terms` VALUES (15,'Other','other',0);
INSERT INTO `wp_terms` VALUES (16,'Exterior Care','exterior-care',0);
INSERT INTO `wp_terms` VALUES (17,'Interior Care','interior-care',0);
INSERT INTO `wp_terms` VALUES (18,'Glass Care','glass-care',0);
INSERT INTO `wp_terms` VALUES (19,'Tyre Care','tyre-care',0);
INSERT INTO `wp_terms` VALUES (20,'Cleaning Accessories','cleaning-accessories',0);
INSERT INTO `wp_terms` VALUES (21,'Car Care Kits','car-care-kits',0);
INSERT INTO `wp_terms` VALUES (22,'500 ml','500-ml',0);
INSERT INTO `wp_terms` VALUES (23,'1 Litre','1-litre',0);
INSERT INTO `wp_terms` VALUES (24,'1 Pack','1-pack',0);
INSERT INTO `wp_terms` VALUES (25,'3 Pack','3-pack',0);
INSERT INTO `wp_terms` VALUES (26,'5 Pack','5-pack',0);
INSERT INTO `wp_terms` VALUES (27,'Car Care Tips','car-care-tips',0);
INSERT INTO `wp_terms` VALUES (28,'Main Menu','main-menu',0);
INSERT INTO `wp_terms` VALUES (29,'Footer – Shop','footer-shop',0);
INSERT INTO `wp_terms` VALUES (30,'Footer – Help','footer-help',0);
/*!40000 ALTER TABLE `wp_terms` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `wp_usermeta`
--

LOCK TABLES `wp_usermeta` WRITE;
/*!40000 ALTER TABLE `wp_usermeta` DISABLE KEYS */;
INSERT INTO `wp_usermeta` VALUES (1,1,'nickname','admin');
INSERT INTO `wp_usermeta` VALUES (2,1,'first_name','');
INSERT INTO `wp_usermeta` VALUES (3,1,'last_name','');
INSERT INTO `wp_usermeta` VALUES (4,1,'description','');
INSERT INTO `wp_usermeta` VALUES (5,1,'rich_editing','true');
INSERT INTO `wp_usermeta` VALUES (6,1,'syntax_highlighting','true');
INSERT INTO `wp_usermeta` VALUES (7,1,'infinite_scrolling','true');
INSERT INTO `wp_usermeta` VALUES (8,1,'comment_shortcuts','false');
INSERT INTO `wp_usermeta` VALUES (9,1,'admin_color','modern');
INSERT INTO `wp_usermeta` VALUES (10,1,'use_ssl','0');
INSERT INTO `wp_usermeta` VALUES (11,1,'show_admin_bar_front','true');
INSERT INTO `wp_usermeta` VALUES (12,1,'locale','');
INSERT INTO `wp_usermeta` VALUES (13,1,'wp_capabilities','a:1:{s:13:\"administrator\";b:1;}');
INSERT INTO `wp_usermeta` VALUES (14,1,'wp_user_level','10');
INSERT INTO `wp_usermeta` VALUES (15,1,'dismissed_wp_pointers','');
INSERT INTO `wp_usermeta` VALUES (16,1,'show_welcome_panel','1');
INSERT INTO `wp_usermeta` VALUES (21,1,'_woocommerce_tracks_anon_id','woo:NEpzjyHAoMGRjH4QuyJshXtc');
INSERT INTO `wp_usermeta` VALUES (30,1,'_woocommerce_persistent_cart_1','a:1:{s:4:\"cart\";a:1:{s:32:\"66f041e16a60928b05a7e228a89c3799\";a:11:{s:3:\"key\";s:32:\"66f041e16a60928b05a7e228a89c3799\";s:10:\"product_id\";i:58;s:12:\"variation_id\";i:0;s:9:\"variation\";a:0:{}s:8:\"quantity\";i:1;s:9:\"data_hash\";s:32:\"b5c1d5ca8bae6d4896cf1807cdf763f0\";s:13:\"line_tax_data\";a:2:{s:8:\"subtotal\";a:0:{}s:5:\"total\";a:0:{}}s:13:\"line_subtotal\";d:1449;s:17:\"line_subtotal_tax\";d:0;s:10:\"line_total\";d:1449;s:8:\"line_tax\";d:0;}}}');
INSERT INTO `wp_usermeta` VALUES (31,1,'session_tokens','a:2:{s:64:\"09a5653391e7c73f5ea1de3da28d5131ddbd4a750fe1df1080cebf861738c539\";a:4:{s:10:\"expiration\";i:1799437213;s:2:\"ip\";s:3:\"::1\";s:2:\"ua\";s:125:\"Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36 Edg/159.0.0.0\";s:5:\"login\";i:1798227613;}s:64:\"3da22076ba4e32b9b291c724ebc552527bddc323f10343a45dece17e20a63cc4\";a:4:{s:10:\"expiration\";i:1798401761;s:2:\"ip\";s:39:\"2401:ba80:a369:22db:3d0e:4828:9ace:4fcd\";s:2:\"ua\";s:11:\"curl/8.23.0\";s:5:\"login\";i:1798228961;}}');
INSERT INTO `wp_usermeta` VALUES (32,1,'wc_last_active','1798228961');
INSERT INTO `wp_usermeta` VALUES (34,1,'wfls-last-login','1798228961');
INSERT INTO `wp_usermeta` VALUES (35,1,'wp_dashboard_quick_press_last_post_id','106');
INSERT INTO `wp_usermeta` VALUES (36,1,'manageedit-postcolumnshidden','a:3:{i:0;s:0:\"\";i:1;s:15:\"rank_math_title\";i:2;s:21:\"rank_math_description\";}');
INSERT INTO `wp_usermeta` VALUES (37,1,'manageedit-postcolumnshidden','a:3:{i:0;s:0:\"\";i:1;s:15:\"rank_math_title\";i:2;s:21:\"rank_math_description\";}');
INSERT INTO `wp_usermeta` VALUES (38,1,'manageedit-postcolumnshidden','a:3:{i:0;s:0:\"\";i:1;s:15:\"rank_math_title\";i:2;s:21:\"rank_math_description\";}');
INSERT INTO `wp_usermeta` VALUES (39,1,'manageedit-postcolumnshidden','a:3:{i:0;s:0:\"\";i:1;s:15:\"rank_math_title\";i:2;s:21:\"rank_math_description\";}');
INSERT INTO `wp_usermeta` VALUES (40,1,'manageedit-postcolumnshidden_default','1');
INSERT INTO `wp_usermeta` VALUES (41,1,'manageedit-postcolumnshidden_default','1');
INSERT INTO `wp_usermeta` VALUES (42,1,'manageedit-postcolumnshidden_default','1');
INSERT INTO `wp_usermeta` VALUES (43,1,'manageedit-pagecolumnshidden','a:3:{i:0;s:0:\"\";i:1;s:15:\"rank_math_title\";i:2;s:21:\"rank_math_description\";}');
INSERT INTO `wp_usermeta` VALUES (44,1,'manageedit-pagecolumnshidden','a:3:{i:0;s:0:\"\";i:1;s:15:\"rank_math_title\";i:2;s:21:\"rank_math_description\";}');
INSERT INTO `wp_usermeta` VALUES (45,1,'manageedit-pagecolumnshidden_default','1');
INSERT INTO `wp_usermeta` VALUES (46,1,'manageedit-pagecolumnshidden_default','1');
INSERT INTO `wp_usermeta` VALUES (47,1,'manageedit-productcolumnshidden','a:3:{i:0;s:0:\"\";i:1;s:15:\"rank_math_title\";i:2;s:21:\"rank_math_description\";}');
INSERT INTO `wp_usermeta` VALUES (48,1,'manageedit-productcolumnshidden_default','1');
INSERT INTO `wp_usermeta` VALUES (49,1,'manageedit-productcolumnshidden_default','1');
/*!40000 ALTER TABLE `wp_usermeta` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `wp_users`
--

LOCK TABLES `wp_users` WRITE;
/*!40000 ALTER TABLE `wp_users` DISABLE KEYS */;
INSERT INTO `wp_users` VALUES (1,'admin','$wp$2y$10$jWAIXRbBhtb6l768gGbeJ.FXL9OZ69fn9xUDheDV8HyXMYBDq1sdC','admin','admin@shinedrive.local','http://localhost/shinedrive','2026-12-25 18:59:00','',0,'admin');
/*!40000 ALTER TABLE `wp_users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `wp_wc_admin_note_actions`
--

LOCK TABLES `wp_wc_admin_note_actions` WRITE;
/*!40000 ALTER TABLE `wp_wc_admin_note_actions` DISABLE KEYS */;
INSERT INTO `wp_wc_admin_note_actions` VALUES (1,1,'notify-refund-returns-page','Edit page','http://localhost/shinedrive/wp-admin/post.php?post=10&action=edit','actioned','',NULL,NULL);
INSERT INTO `wp_wc_admin_note_actions` VALUES (85,2,'learn-more','Learn more','https://woocommerce.com/posts/ecommerce-shipping-solutions-guide/?utm_source=inbox_note&utm_medium=product&utm_campaign=learn-more','actioned','',NULL,NULL);
INSERT INTO `wp_wc_admin_note_actions` VALUES (86,3,'optimizing-the-checkout-flow','Learn more','https://woocommerce.com/posts/optimizing-woocommerce-checkout?utm_source=inbox_note&utm_medium=product&utm_campaign=optimizing-the-checkout-flow','actioned','',NULL,NULL);
INSERT INTO `wp_wc_admin_note_actions` VALUES (87,4,'qualitative-feedback-from-new-users','Share feedback','https://automattic.survey.fm/woopayments-new-user-feedback','actioned','',NULL,NULL);
INSERT INTO `wp_wc_admin_note_actions` VALUES (88,5,'share-feedback','Share feedback','http://automattic.survey.fm/paypal-feedback','unactioned','',NULL,NULL);
INSERT INTO `wp_wc_admin_note_actions` VALUES (90,7,'update-wc-subscriptions-3-0-15','View latest version','http://localhost/shinedrive/wp-admin/&page=wc-addons&section=helper','actioned','',NULL,NULL);
INSERT INTO `wp_wc_admin_note_actions` VALUES (91,8,'update-wc-core-5-4-0','How to update WooCommerce','https://docs.woocommerce.com/document/how-to-update-woocommerce/','actioned','',NULL,NULL);
INSERT INTO `wp_wc_admin_note_actions` VALUES (92,11,'ppxo-pps-install-paypal-payments-1','View upgrade guide','https://docs.woocommerce.com/document/woocommerce-paypal-payments/paypal-payments-upgrade-guide/','actioned','',NULL,NULL);
INSERT INTO `wp_wc_admin_note_actions` VALUES (93,12,'ppxo-pps-install-paypal-payments-2','View upgrade guide','https://docs.woocommerce.com/document/woocommerce-paypal-payments/paypal-payments-upgrade-guide/','actioned','',NULL,NULL);
INSERT INTO `wp_wc_admin_note_actions` VALUES (94,13,'learn-more','Learn more','https://woocommerce.com/posts/critical-vulnerability-detected-july-2021/?utm_source=inbox_note&utm_medium=product&utm_campaign=learn-more','unactioned','',NULL,NULL);
INSERT INTO `wp_wc_admin_note_actions` VALUES (95,13,'dismiss','Dismiss','','actioned','',NULL,NULL);
INSERT INTO `wp_wc_admin_note_actions` VALUES (96,14,'learn-more','Learn more','https://woocommerce.com/posts/critical-vulnerability-detected-july-2021/?utm_source=inbox_note&utm_medium=product&utm_campaign=learn-more','unactioned','',NULL,NULL);
INSERT INTO `wp_wc_admin_note_actions` VALUES (97,14,'dismiss','Dismiss','','actioned','',NULL,NULL);
INSERT INTO `wp_wc_admin_note_actions` VALUES (98,15,'learn-more','Learn more','https://woocommerce.com/posts/critical-vulnerability-detected-july-2021/?utm_source=inbox_note&utm_medium=product&utm_campaign=learn-more','unactioned','',NULL,NULL);
INSERT INTO `wp_wc_admin_note_actions` VALUES (99,15,'dismiss','Dismiss','','actioned','',NULL,NULL);
INSERT INTO `wp_wc_admin_note_actions` VALUES (100,16,'learn-more','Learn more','https://woocommerce.com/posts/critical-vulnerability-detected-july-2021/?utm_source=inbox_note&utm_medium=product&utm_campaign=learn-more','unactioned','',NULL,NULL);
INSERT INTO `wp_wc_admin_note_actions` VALUES (101,16,'dismiss','Dismiss','','actioned','',NULL,NULL);
INSERT INTO `wp_wc_admin_note_actions` VALUES (103,18,'learn-more','Learn more','https://developer.woocommerce.com/2022/03/10/woocommerce-3-5-10-6-3-1-security-releases/','unactioned','',NULL,NULL);
INSERT INTO `wp_wc_admin_note_actions` VALUES (104,18,'woocommerce-core-paypal-march-2022-dismiss','Dismiss','','actioned','',NULL,NULL);
INSERT INTO `wp_wc_admin_note_actions` VALUES (105,19,'learn-more','Learn more','https://developer.woocommerce.com/2022/03/10/woocommerce-3-5-10-6-3-1-security-releases/','unactioned','',NULL,NULL);
INSERT INTO `wp_wc_admin_note_actions` VALUES (106,19,'dismiss','Dismiss','','actioned','',NULL,NULL);
INSERT INTO `wp_wc_admin_note_actions` VALUES (108,21,'store_setup_survey_survey_q2_2022_share_your_thoughts','Tell us how it’s going','https://automattic.survey.fm/store-setup-survey-2022','actioned','',NULL,NULL);
INSERT INTO `wp_wc_admin_note_actions` VALUES (109,22,'needs-update-eway-payment-gateway-rin-action-button-2022-12-20','See available updates','http://localhost/shinedrive/wp-admin/update-core.php','unactioned','',NULL,NULL);
INSERT INTO `wp_wc_admin_note_actions` VALUES (110,22,'needs-update-eway-payment-gateway-rin-dismiss-button-2022-12-20','Dismiss','#','actioned','',NULL,NULL);
INSERT INTO `wp_wc_admin_note_actions` VALUES (111,23,'updated-eway-payment-gateway-rin-action-button-2022-12-20','See all updates','http://localhost/shinedrive/wp-admin/update-core.php','unactioned','',NULL,NULL);
INSERT INTO `wp_wc_admin_note_actions` VALUES (112,23,'updated-eway-payment-gateway-rin-dismiss-button-2022-12-20','Dismiss','#','actioned','',NULL,NULL);
INSERT INTO `wp_wc_admin_note_actions` VALUES (113,24,'share-navigation-survey-feedback','Share feedback','https://automattic.survey.fm/new-ecommerce-plan-navigation','actioned','',NULL,NULL);
INSERT INTO `wp_wc_admin_note_actions` VALUES (114,25,'woopay-beta-merchantrecruitment-activate-04MAY23','Activate WooPay','http://localhost/shinedrive/wp-admin/admin.php?page=wc-settings&tab=checkout&section=woocommerce_payments&method=platform_checkout','actioned','',NULL,NULL);
INSERT INTO `wp_wc_admin_note_actions` VALUES (115,25,'woopay-beta-merchantrecruitment-activate-learnmore-04MAY23','Learn More','https://woocommerce.com/woopay-businesses/?utm_source=inbox_note&utm_medium=product&utm_campaign=woopay-beta-merchantrecruitment-activate-learnmore-04MAY23','unactioned','',NULL,NULL);
INSERT INTO `wp_wc_admin_note_actions` VALUES (116,26,'woocommerce-wcpay-march-2023-update-needed-button','See Blog Post','https://developer.woocommerce.com/2023/03/23/critical-vulnerability-detected-in-woocommerce-payments-what-you-need-to-know','unactioned','',NULL,NULL);
INSERT INTO `wp_wc_admin_note_actions` VALUES (117,26,'woocommerce-wcpay-march-2023-update-needed-dismiss-button','Dismiss','#','actioned','',NULL,NULL);
INSERT INTO `wp_wc_admin_note_actions` VALUES (119,28,'extension-settings','See available updates','http://localhost/shinedrive/wp-admin/update-core.php','unactioned','',NULL,NULL);
INSERT INTO `wp_wc_admin_note_actions` VALUES (120,28,'dismiss','Dismiss','#','actioned','',NULL,NULL);
INSERT INTO `wp_wc_admin_note_actions` VALUES (121,29,'woopay-beta-merchantrecruitment-update-WCPay-04MAY23','Update WooCommerce Payments','http://localhost/shinedrive/wp-admin/plugins.php?plugin_status=all','unactioned','',NULL,NULL);
INSERT INTO `wp_wc_admin_note_actions` VALUES (122,29,'woopay-beta-merchantrecruitment-update-activate-04MAY23','Activate WooPay','http://localhost/shinedrive/wp-admin/admin.php?page=wc-settings&tab=checkout&section=woocommerce_payments&method=platform_checkout','actioned','',NULL,NULL);
INSERT INTO `wp_wc_admin_note_actions` VALUES (123,30,'woopay-beta-existingmerchants-noaction-documentation-27APR23','Documentation','https://woocommerce.com/document/woopay-merchant-documentation/?utm_source=inbox_note&utm_medium=product&utm_campaign=woopay-beta-existingmerchants-noaction-documentation-27APR23','actioned','',NULL,NULL);
INSERT INTO `wp_wc_admin_note_actions` VALUES (124,31,'woopay-beta-existingmerchants-update-WCPay-27APR23','Update WooCommerce Payments','http://localhost/shinedrive/wp-admin/plugins.php?plugin_status=all','actioned','',NULL,NULL);
INSERT INTO `wp_wc_admin_note_actions` VALUES (125,32,'woopay-beta-merchantrecruitment-short-activate-04MAY23','Activate WooPay','http://localhost/shinedrive/wp-admin/admin.php?page=wc-settings&tab=checkout&section=woocommerce_payments&method=platform_checkout','actioned','',NULL,NULL);
INSERT INTO `wp_wc_admin_note_actions` VALUES (126,32,'woopay-beta-merchantrecruitment-short-activate-learnmore-04MAY23','Learn More','https://woocommerce.com/woopay-businesses/?utm_source=inbox_note&utm_medium=product&utm_campaign=woopay-beta-merchantrecruitment-short-activate-learnmore-04MAY23','actioned','',NULL,NULL);
INSERT INTO `wp_wc_admin_note_actions` VALUES (127,33,'woopay-beta-merchantrecruitment-short-update-WCPay-04MAY23','Update WooCommerce Payments','http://localhost/shinedrive/wp-admin/plugins.php?plugin_status=all','unactioned','',NULL,NULL);
INSERT INTO `wp_wc_admin_note_actions` VALUES (128,33,'woopay-beta-merchantrecruitment-short-update-activate-04MAY23','Activate WooPay','http://localhost/shinedrive/wp-admin/admin.php?page=wc-settings&tab=checkout&section=woocommerce_payments&method=platform_checkout','actioned','',NULL,NULL);
INSERT INTO `wp_wc_admin_note_actions` VALUES (129,34,'woopay-beta-merchantrecruitment-short-activate-button-09MAY23','Activate WooPay','http://localhost/shinedrive/wp-admin/admin.php?page=wc-settings&tab=checkout&section=woocommerce_payments&method=platform_checkout','unactioned','',NULL,NULL);
INSERT INTO `wp_wc_admin_note_actions` VALUES (130,34,'woopay-beta-merchantrecruitment-short-activate-learnmore-button2-09MAY23','Learn More','https://woocommerce.com/woopay-businesses/?utm_source=inbox_note&utm_medium=product&utm_campaign=woopay-beta-merchantrecruitment-short-activate-learnmore-button2-09MAY23','unactioned','',NULL,NULL);
INSERT INTO `wp_wc_admin_note_actions` VALUES (131,35,'woopay-beta-merchantrecruitment-short-update-WCPay-09MAY23','Update WooCommerce Payments','http://localhost/shinedrive/wp-admin/plugins.php?plugin_status=all','unactioned','',NULL,NULL);
INSERT INTO `wp_wc_admin_note_actions` VALUES (132,35,'woopay-beta-merchantrecruitment-short-update-activate-09MAY23','Activate WooPay','http://localhost/shinedrive/wp-admin/admin.php?page=wc-settings&tab=checkout&section=woocommerce_payments&method=platform_checkout','unactioned','',NULL,NULL);
INSERT INTO `wp_wc_admin_note_actions` VALUES (135,37,'woocommerce-WCReturnsWarranty-June-2023-updated-needed','See available updates','http://localhost/shinedrive/wp-admin/plugins.php?plugin_status=all','unactioned','',NULL,NULL);
INSERT INTO `wp_wc_admin_note_actions` VALUES (136,37,'woocommerce-WCReturnsWarranty-June-2023-updated-needed','Dismiss','#','actioned','',NULL,NULL);
INSERT INTO `wp_wc_admin_note_actions` VALUES (137,38,'woocommerce-WCOPC-June-2023-updated-needed','See available updates','http://localhost/shinedrive/wp-admin/plugins.php?plugin_status=all','actioned','',NULL,NULL);
INSERT INTO `wp_wc_admin_note_actions` VALUES (138,38,'woocommerce-WCOPC-June-2023-updated-needed','Dismiss','http://localhost/shinedrive/wp-admin/#','actioned','',NULL,NULL);
INSERT INTO `wp_wc_admin_note_actions` VALUES (139,39,'woocommerce-WCGC-July-2023-update-needed','See available updates','http://localhost/shinedrive/wp-admin/plugins.php?plugin_status=all','unactioned','',NULL,NULL);
INSERT INTO `wp_wc_admin_note_actions` VALUES (140,39,'woocommerce-WCGC-July-2023-update-needed','Dismiss','#','actioned','',NULL,NULL);
INSERT INTO `wp_wc_admin_note_actions` VALUES (141,40,'learn-more','Learn more','https://woocommerce.com/document/fedex/?utm_medium=product&utm_source=inbox_note&utm_campaign=learn-more#july-2023-api-outage','unactioned','',NULL,NULL);
INSERT INTO `wp_wc_admin_note_actions` VALUES (142,41,'plugin-list','See available updates','http://localhost/shinedrive/wp-admin/plugins.php?plugin_status=all','unactioned','',NULL,NULL);
INSERT INTO `wp_wc_admin_note_actions` VALUES (143,41,'dismiss','Dismiss','http://localhost/shinedrive/wp-admin/admin.php?page=wc-admin','actioned','',NULL,NULL);
INSERT INTO `wp_wc_admin_note_actions` VALUES (144,42,'woocommerce-WCStripe-Aug-2023-update-needed','See available updates','http://localhost/shinedrive/wp-admin/update-core.php?','unactioned','',NULL,NULL);
INSERT INTO `wp_wc_admin_note_actions` VALUES (145,42,'dismiss','Dismiss','#','actioned','',NULL,NULL);
INSERT INTO `wp_wc_admin_note_actions` VALUES (146,43,'dismiss','Dismiss','#','actioned','',NULL,NULL);
INSERT INTO `wp_wc_admin_note_actions` VALUES (147,44,'dismiss','Dismiss','#','actioned','',NULL,NULL);
INSERT INTO `wp_wc_admin_note_actions` VALUES (149,46,'woocommerce-usermeta-Sept2023-productvendors','See available updates','http://localhost/shinedrive/wp-admin/plugins.php','unactioned','',NULL,NULL);
INSERT INTO `wp_wc_admin_note_actions` VALUES (150,46,'dismiss','Dismiss','http://localhost/shinedrive/wp-admin/#','actioned','',NULL,NULL);
INSERT INTO `wp_wc_admin_note_actions` VALUES (151,47,'woocommerce-STRIPE-Oct-2023-update-needed','See available updates','http://localhost/shinedrive/wp-admin/update-core.php','unactioned','',NULL,NULL);
INSERT INTO `wp_wc_admin_note_actions` VALUES (152,47,'dismiss','Dismiss','#','actioned','',NULL,NULL);
INSERT INTO `wp_wc_admin_note_actions` VALUES (156,50,'sirt-woo-2024-11-xss-admin','See available updates','http://localhost/shinedrive/wp-admin/update-core.php?','unactioned','',NULL,NULL);
INSERT INTO `wp_wc_admin_note_actions` VALUES (157,50,'sirt-woo-2024-11-xss-admin','Dismiss','#','actioned','',NULL,NULL);
INSERT INTO `wp_wc_admin_note_actions` VALUES (158,51,'paypal-braintree-sdk-depreciation-2025-02-20-button','Upgrade now','http://localhost/shinedrive/wp-admin/wp-admin/plugins.php','actioned','',NULL,NULL);
INSERT INTO `wp_wc_admin_note_actions` VALUES (159,52,'uk-vat-notice-button-2025-04-30','Learn more about this extension','https://wordpress.org/plugins/eu-vat-for-woocommerce/','actioned','',NULL,NULL);
INSERT INTO `wp_wc_admin_note_actions` VALUES (160,53,'paypal-braintree-sdk-depreciation-2025-05-30-button','Update now','http://localhost/shinedrive/wp-admin/wp-admin/plugins.php','unactioned','',NULL,NULL);
INSERT INTO `wp_wc_admin_note_actions` VALUES (162,55,'google-for-woocommerce-mapi-update-button','Update now','http://localhost/shinedrive/wp-admin/plugins.php','unactioned','',NULL,NULL);
INSERT INTO `wp_wc_admin_note_actions` VALUES (163,55,'google-for-woocommerce-mapi-update-dismiss','Dismiss','#','actioned','',NULL,NULL);
INSERT INTO `wp_wc_admin_note_actions` VALUES (164,56,'wcpay_security_update_guidance','View update guidance','https://developer.woocommerce.com/?p=8771721','actioned','',NULL,NULL);
INSERT INTO `wp_wc_admin_note_actions` VALUES (165,57,'my-subscriptions','Update or renew','http://localhost/shinedrive/wp-admin/admin.php?page=wc-addons&section=helper','unactioned','',NULL,NULL);
INSERT INTO `wp_wc_admin_note_actions` VALUES (166,58,'my-subscriptions','Update or renew','http://localhost/shinedrive/wp-admin/admin.php?page=wc-addons&section=helper','unactioned','',NULL,NULL);
INSERT INTO `wp_wc_admin_note_actions` VALUES (167,59,'update-woocommerce','Update WooCommerce','http://localhost/shinedrive/wp-admin/update-core.php','unactioned','',NULL,NULL);
INSERT INTO `wp_wc_admin_note_actions` VALUES (168,60,'learn-more','Learn more','https://woocommerce.com/document/managing-orders/?utm_source=inbox&utm_medium=product','actioned','',NULL,NULL);
/*!40000 ALTER TABLE `wp_wc_admin_note_actions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `wp_wc_admin_notes`
--

LOCK TABLES `wp_wc_admin_notes` WRITE;
/*!40000 ALTER TABLE `wp_wc_admin_notes` DISABLE KEYS */;
INSERT INTO `wp_wc_admin_notes` VALUES (1,'wc-refund-returns-page','info','en_US','Set up a Refund and Returns Policy page to boost your store\'s credibility.','We have created a sample draft Refund and Returns Policy page for you. Please have a look and update it to fit your store.','{}','unactioned','woocommerce-core','2026-12-25 19:02:02',NULL,0,'plain','',0,1,'info');
INSERT INTO `wp_wc_admin_notes` VALUES (2,'your-first-product','info','en_US','Your first product','That’s huge! You’re well on your way to building a successful online store — now it’s time to think about how you’ll fulfill your orders.<br><br>Read our shipping guide to learn best practices and options for putting together your shipping strategy. And for WooCommerce stores in the United States, you can print discounted shipping labels via USPS with <a href=\"https://href.li/?https://woocommerce.com/shipping\" target=\"_blank\">WooCommerce Shipping</a>.','{}','pending','woocommerce.com','2026-12-25 19:04:54',NULL,0,'plain','',0,0,'info');
INSERT INTO `wp_wc_admin_notes` VALUES (3,'wc-admin-optimizing-the-checkout-flow','info','en_US','Optimizing the checkout flow','It’s crucial to get your store’s checkout as smooth as possible to avoid losing sales. Let’s take a look at how you can optimize the checkout experience for your shoppers.','{}','pending','woocommerce.com','2026-12-25 19:04:54',NULL,0,'plain','',0,0,'info');
INSERT INTO `wp_wc_admin_notes` VALUES (4,'wc-payments-qualitative-feedback','info','en_US','WooPayments setup - let us know what you think','Congrats on enabling WooPayments for your store. Please share your feedback in this 2 minute survey to help us improve the setup process.','{}','pending','woocommerce.com','2026-12-25 19:04:54',NULL,0,'plain','',0,0,'info');
INSERT INTO `wp_wc_admin_notes` VALUES (5,'share-your-feedback-on-paypal','info','en_US','Share your feedback on PayPal','Share your feedback in this 2 minute survey about how we can make the process of accepting payments more useful for your store.','{}','pending','woocommerce.com','2026-12-25 19:04:54',NULL,0,'plain','',0,0,'info');
INSERT INTO `wp_wc_admin_notes` VALUES (7,'wc-subscriptions-security-update-3-0-15','info','en_US','WooCommerce Subscriptions security update!','We recently released an important security update to WooCommerce Subscriptions. To ensure your site’s data is protected, please upgrade <strong>WooCommerce Subscriptions to version 3.0.15</strong> or later.<br><br>Click the button below to view and update to the latest Subscriptions version, or log in to <a href=\"https://woocommerce.com/my-dashboard\">WooCommerce.com Dashboard</a> and navigate to your <strong>Downloads</strong> page.<br><br>We recommend always using the latest version of WooCommerce Subscriptions, and other software running on your site, to ensure maximum security.<br><br>If you have any questions we are here to help — just <a href=\"https://woocommerce.com/my-account/create-a-ticket/\">open a ticket</a>.','{}','pending','woocommerce.com','2026-12-25 19:04:54',NULL,0,'plain','',0,0,'info');
INSERT INTO `wp_wc_admin_notes` VALUES (8,'woocommerce-core-update-5-4-0','info','en_US','Update to WooCommerce 5.4.1 now','WooCommerce 5.4.1 addresses a checkout issue discovered in WooCommerce 5.4. We recommend upgrading to WooCommerce 5.4.1 as soon as possible.','{}','pending','woocommerce.com','2026-12-25 19:04:54',NULL,0,'plain','',0,0,'info');
INSERT INTO `wp_wc_admin_notes` VALUES (11,'ppxo-pps-upgrade-paypal-payments-1','info','en_US','Get the latest PayPal extension for WooCommerce','Heads up! There’s a new PayPal on the block!<br><br>Now is a great time to upgrade to our latest <a href=\"https://woocommerce.com/products/woocommerce-paypal-payments/\" target=\"_blank\">PayPal extension</a> to continue to receive support and updates with PayPal.<br><br>Get access to a full suite of PayPal payment methods, extensive currency and country coverage, and pay later options with the all-new PayPal extension for WooCommerce.','{}','pending','woocommerce.com','2026-12-25 19:04:54',NULL,0,'plain','',0,0,'info');
INSERT INTO `wp_wc_admin_notes` VALUES (12,'ppxo-pps-upgrade-paypal-payments-2','info','en_US','Upgrade your PayPal experience!','Get access to a full suite of PayPal payment methods, extensive currency and country coverage, offer subscription and recurring payments, and the new PayPal pay later options.<br><br>Start using our <a href=\"https://woocommerce.com/products/woocommerce-paypal-payments/\" target=\"_blank\">latest PayPal today</a> to continue to receive support and updates.','{}','pending','woocommerce.com','2026-12-25 19:04:54',NULL,0,'plain','',0,0,'info');
INSERT INTO `wp_wc_admin_notes` VALUES (13,'woocommerce-core-sqli-july-2021-need-to-update','update','en_US','Action required: Critical vulnerabilities in WooCommerce','In response to a critical vulnerability identified on July 13, 2021, we are working with the WordPress Plugins Team to deploy software updates to stores running WooCommerce (versions 3.3 to 5.5) and the WooCommerce Blocks feature plugin (versions 2.5 to 5.5).<br><br>Our investigation into this vulnerability is ongoing, but <strong>we wanted to let you know now about the importance of updating immediately</strong>.<br><br>For more information on which actions you should take, as well as answers to FAQs, please urgently review our blog post detailing this issue.','{}','pending','woocommerce.com','2026-12-25 19:04:54',NULL,0,'plain','',0,0,'info');
INSERT INTO `wp_wc_admin_notes` VALUES (14,'woocommerce-blocks-sqli-july-2021-need-to-update','update','en_US','Action required: Critical vulnerabilities in WooCommerce Blocks','In response to a critical vulnerability identified on July 13, 2021, we are working with the WordPress Plugins Team to deploy software updates to stores running WooCommerce (versions 3.3 to 5.5) and the WooCommerce Blocks feature plugin (versions 2.5 to 5.5).<br><br>Our investigation into this vulnerability is ongoing, but <strong>we wanted to let you know now about the importance of updating immediately</strong>.<br><br>For more information on which actions you should take, as well as answers to FAQs, please urgently review our blog post detailing this issue.','{}','pending','woocommerce.com','2026-12-25 19:04:54',NULL,0,'plain','',0,0,'info');
INSERT INTO `wp_wc_admin_notes` VALUES (15,'woocommerce-core-sqli-july-2021-store-patched','update','en_US','Solved: Critical vulnerabilities patched in WooCommerce','In response to a critical vulnerability identified on July 13, 2021, we worked with the WordPress Plugins Team to deploy software updates to stores running WooCommerce (versions 3.3 to 5.5) and the WooCommerce Blocks feature plugin (versions 2.5 to 5.5).<br><br><strong>Your store has been updated to the latest secure version(s)</strong>. For more information and answers to FAQs, please review our blog post detailing this issue.','{}','pending','woocommerce.com','2026-12-25 19:04:54',NULL,0,'plain','',0,0,'info');
INSERT INTO `wp_wc_admin_notes` VALUES (16,'woocommerce-blocks-sqli-july-2021-store-patched','update','en_US','Solved: Critical vulnerabilities patched in WooCommerce Blocks','In response to a critical vulnerability identified on July 13, 2021, we worked with the WordPress Plugins Team to deploy software updates to stores running WooCommerce (versions 3.3 to 5.5) and the WooCommerce Blocks feature plugin (versions 2.5 to 5.5).<br><br><strong>Your store has been updated to the latest secure version(s)</strong>. For more information and answers to FAQs, please review our blog post detailing this issue.','{}','pending','woocommerce.com','2026-12-25 19:04:54',NULL,0,'plain','',0,0,'info');
INSERT INTO `wp_wc_admin_notes` VALUES (18,'woocommerce-core-paypal-march-2022-updated','update','en_US','Security auto-update of WooCommerce','<strong>Your store has been updated to the latest secure version of WooCommerce</strong>. We worked with WordPress to deploy PayPal Standard security updates for stores running WooCommerce (version 3.5 to 6.3). It’s recommended to disable PayPal Standard, and use <a href=\"https://woocommerce.com/products/woocommerce-paypal-payments/\" target=\"_blank\">PayPal Payments</a> to accept PayPal.','{}','pending','woocommerce.com','2026-12-25 19:04:54',NULL,0,'plain','',0,0,'info');
INSERT INTO `wp_wc_admin_notes` VALUES (19,'woocommerce-core-paypal-march-2022-updated-nopp','update','en_US','Security auto-update of WooCommerce','<strong>Your store has been updated to the latest secure version of WooCommerce</strong>. We worked with WordPress to deploy security updates related to PayPal Standard payment gateway for stores running WooCommerce (version 3.5 to 6.3).','{}','pending','woocommerce.com','2026-12-25 19:04:54',NULL,0,'plain','',0,0,'info');
INSERT INTO `wp_wc_admin_notes` VALUES (21,'store_setup_survey_survey_q2_2022','survey','en_US','How is your store setup going?','Our goal is to make sure you have all the right tools to start setting up your store in the smoothest way possible.\nWe’d love to know if we hit our mark and how we can improve. To collect your thoughts, we made a 2-minute survey.','{}','pending','woocommerce.com','2026-12-25 19:04:54',NULL,0,'plain','',0,0,'info');
INSERT INTO `wp_wc_admin_notes` VALUES (22,'needs-update-eway-payment-gateway-rin-2022-12-20','update','en_US','Security vulnerability patched in WooCommerce Eway Gateway','In response to a potential vulnerability identified in WooCommerce Eway Gateway versions 3.1.0 to 3.5.0, we’ve worked to deploy security fixes and have released an updated version.\nNo external exploits have been detected, but we recommend you update to your latest supported version 3.1.26, 3.2.3, 3.3.1, 3.4.6, or 3.5.1','{}','pending','woocommerce.com','2026-12-25 19:04:54',NULL,0,'plain','',0,0,'info');
INSERT INTO `wp_wc_admin_notes` VALUES (23,'updated-eway-payment-gateway-rin-2022-12-20','update','en_US','WooCommerce Eway Gateway has been automatically updated','Your store is now running the latest secure version of WooCommerce Eway Gateway. We worked with the WordPress Plugins team to deploy a software update to stores running WooCommerce Eway Gateway (versions 3.1.0 to 3.5.0) in response to a security vulnerability that was discovered.','{}','pending','woocommerce.com','2026-12-25 19:04:54',NULL,0,'plain','',0,0,'info');
INSERT INTO `wp_wc_admin_notes` VALUES (24,'ecomm-wc-navigation-survey-2023','info','en_US','Navigating WooCommerce on WordPress.com','We are improving the WooCommerce navigation on WordPress.com and would love your help to make it better! Please share your experience with us in this 2-minute survey.','{}','pending','woocommerce.com','2026-12-25 19:04:54',NULL,0,'plain','',0,0,'info');
INSERT INTO `wp_wc_admin_notes` VALUES (25,'woopay-beta-merchantrecruitment-04MAY23','info','en_US','Increase conversions with WooPay — our fastest checkout yet','WooPay, a new express checkout feature built into WooCommerce Payments, is now available —and we’re inviting you to be one of the first to try it. \n<br><br>\nBoost conversions by offering your customers a simple, secure way to pay with a single click.\n<br><br>\nGet started in seconds.','{}','pending','woocommerce.com','2026-12-25 19:04:54',NULL,0,'plain','',0,0,'info');
INSERT INTO `wp_wc_admin_notes` VALUES (26,'woocommerce-wcpay-march-2023-update-needed','update','en_US','Action required: Security update for WooCommerce Payments','<strong>Your store requires a security update for WooCommerce Payments</strong>. Please update to the latest version of WooCommerce Payments immediately to address a potential vulnerability discovered on March 22. For more information on how to update, visit this WooCommerce Developer Blog Post.','{}','pending','woocommerce.com','2026-12-25 19:04:54',NULL,0,'plain','',0,0,'info');
INSERT INTO `wp_wc_admin_notes` VALUES (28,'woocommerce-WCPreOrders-april-2023-update-needed','update','en_US','Action required: Security update of WooCommerce Pre-Orders extension','<strong>Your store requires a security update for the WooCommerce Pre-Orders extension</strong>. Please update the WooCommerce Pre-Orders extension immediately to address a potential vulnerability discovered on April 11.','{}','pending','woocommerce.com','2026-12-25 19:04:54',NULL,0,'plain','',0,0,'info');
INSERT INTO `wp_wc_admin_notes` VALUES (29,'woopay-beta-merchantrecruitment-update-04MAY23','info','en_US','Increase conversions with WooPay — our fastest checkout yet','WooPay, a new express checkout feature built into WooCommerce Payments, is now available — and you’re invited to try it. \n<br><br>\nBoost conversions by offering your customers a simple, secure way to pay with a single click.\n<br><br>\nUpdate WooCommerce Payments to get started.','{}','pending','woocommerce.com','2026-12-25 19:04:54',NULL,0,'plain','',0,0,'info');
INSERT INTO `wp_wc_admin_notes` VALUES (30,'woopay-beta-existingmerchants-noaction-27APR23','info','en_US','WooPay is back!','Thanks for previously trying WooPay, the express checkout feature built into WooCommerce Payments. We’re excited to announce that WooPay availability has resumed. No action is required on your part.\n<br><br>\nYou can now continue boosting conversions by offering your customers a simple, secure way to pay with a single click.','{}','pending','woocommerce.com','2026-12-25 19:04:54',NULL,0,'plain','',0,0,'info');
INSERT INTO `wp_wc_admin_notes` VALUES (31,'woopay-beta-existingmerchants-update-27APR23','info','en_US','WooPay is back!','Thanks for previously trying WooPay, the express checkout feature built into WooCommerce Payments. We’re excited to announce that WooPay availability has resumed.\n<br><br>\n\nUpdate to the latest WooCommerce Payments version to continue boosting conversions by offering your customers a simple, secure way to pay with a single click.','{}','pending','woocommerce.com','2026-12-25 19:04:54',NULL,0,'plain','',0,0,'info');
INSERT INTO `wp_wc_admin_notes` VALUES (32,'woopay-beta-merchantrecruitment-short-04MAY23','info','en_US','Increase conversions with WooPay — our fastest checkout yet','Be one of the first to try WooPay, a new express checkout feature for WooCommerce Payments. \n<br><br>\nBoost conversions by letting customers pay with a single click.','{}','pending','woocommerce.com','2026-12-25 19:04:54',NULL,0,'plain','',0,0,'info');
INSERT INTO `wp_wc_admin_notes` VALUES (33,'woopay-beta-merchantrecruitment-short-update-04MAY23','info','en_US','Increase conversions with WooPay — our fastest checkout yet','Be one of the first to try WooPay, our new express checkout feature. <br>Boost conversions by letting customers pay with a single click. <br><br>Update to the latest version of WooCommerce Payments to get started.','{}','pending','woocommerce.com','2026-12-25 19:04:54',NULL,0,'plain','',0,0,'info');
INSERT INTO `wp_wc_admin_notes` VALUES (34,'woopay-beta-merchantrecruitment-short-09MAY23','info','en_US','Increase conversions with WooPay — our fastest checkout yet','Be one of the first to try WooPay, a new express checkout feature for WooCommerce Payments. \n<br><br>\nBoost conversions by letting customers pay with a single click.','{}','pending','woocommerce.com','2026-12-25 19:04:54',NULL,0,'plain','',0,0,'info');
INSERT INTO `wp_wc_admin_notes` VALUES (35,'woopay-beta-merchantrecruitment-short-update-09MAY23','info','en_US','Increase conversions with WooPay — our fastest checkout yet','Be one of the first to try WooPay, our new express checkout feature. <br>Boost conversions by letting customers pay with a single click. <br><br>Update to the latest version of WooCommerce Payments to get started.','{}','pending','woocommerce.com','2026-12-25 19:04:54',NULL,0,'plain','',0,0,'info');
INSERT INTO `wp_wc_admin_notes` VALUES (37,'woocommerce-WCReturnsWarranty-June-2023-updated-needed','update','en_US','Action required: Security update of WooCommerce Returns and Warranty Requests extension','<strong>Your store requires a security update for the Returns and Warranty Requests extension</strong>.  Please update to the latest version of the WooCommerce Returns and Warranty Requests extension immediately to address a potential vulnerability discovered on May 31.','{}','pending','woocommerce.com','2026-12-25 19:04:54',NULL,0,'plain','',0,0,'info');
INSERT INTO `wp_wc_admin_notes` VALUES (38,'woocommerce-WCOPC-June-2023-updated-needed','update','en_US','Action required: Security update of WooCommerce One Page Checkout','<strong>Your shop requires a security update to address a vulnerability in the WooCommerce One Page Checkout extension</strong>. The fix for this vulnerability was released for this extension on June 13th. Please update immediately.','{}','pending','woocommerce.com','2026-12-25 19:04:54',NULL,0,'plain','',0,0,'info');
INSERT INTO `wp_wc_admin_notes` VALUES (39,'woocommerce-WCGC-July-2023-update-needed','update','en_US','Action required: Security update of WooCommerce GoCardless Extension','<strong>Your shop requires a security update to address a vulnerability in the WooCommerce GoCardless extension</strong>. The fix for this vulnerability was released on July 4th. Please update immediately.','{}','pending','woocommerce.com','2026-12-25 19:04:54',NULL,0,'plain','',0,0,'info');
INSERT INTO `wp_wc_admin_notes` VALUES (40,'woocommerce-shipping-fedex-api-outage-2023-07-16','warning','en_US','Scheduled FedEx API outage — July 2023','On July 16 there will be a full outage of the FedEx API from 04:00 to 08:00 AM UTC. Due to planned maintenance by FedEx, you\'ll be unable to provide FedEx shipping rates during this time. Follow the link below for more information and recommendations on how to minimize impact.','{}','pending','woocommerce.com','2026-12-25 19:04:55',NULL,0,'plain','',0,0,'info');
INSERT INTO `wp_wc_admin_notes` VALUES (41,'wcship-2023-07-hazmat-update-needed','update','en_US','Action required: USPS HAZMAT compliance update for WooCommerce Shipping & Tax extension','<strong>Your store requires an update for the WooCommerce Shipping extension</strong>. Please update to the latest version of the WooCommerce Shipping &amp; Tax extension immediately to ensure compliance with new USPS HAZMAT rules currently in effect.','{}','pending','woocommerce.com','2026-12-25 19:04:55',NULL,0,'plain','',0,0,'info');
INSERT INTO `wp_wc_admin_notes` VALUES (42,'woocommerce-WCStripe-Aug-2023-update-needed','update','en_US','Action required: Security update for WooCommerce Stripe plugin','<strong>Your shop requires an important security update for the  WooCommerce Stripe plugin</strong>. The fix for this vulnerability was released on July 31. Please update immediately.','{}','pending','woocommerce.com','2026-12-25 19:04:55',NULL,0,'plain','',0,0,'info');
INSERT INTO `wp_wc_admin_notes` VALUES (43,'woocommerce-WCStripe-Aug-2023-security-updated','update','en_US','Security update of WooCommerce Stripe plugin','<strong>Your store has been updated to the latest secure version of the WooCommerce Stripe plugin</strong>. This update was released on July 31.','{}','pending','woocommerce.com','2026-12-25 19:04:55',NULL,0,'plain','',0,0,'info');
INSERT INTO `wp_wc_admin_notes` VALUES (44,'woocommerce-WooPayments-Aug-2023-security-updated','update','en_US','Security update of WooPayments (WooCommerce Payments) plugin','<strong>Your store has been updated to the more secure version of WooPayments (WooCommerce Payments)</strong>. This update was released on July 31.','{}','pending','woocommerce.com','2026-12-25 19:04:55',NULL,0,'plain','',0,0,'info');
INSERT INTO `wp_wc_admin_notes` VALUES (46,'woocommerce-usermeta-Sept2023-productvendors','update','en_US','Your store requires a security update','<strong>Your shop needs an update to address a vulnerability in WooCommerce.</strong> The fix was released on Sept 15. Please update WooCommerce to the latest version immediately. <a href=\"https://developer.woocommerce.com/2023/09/16/woocommerce-vulnerability-reintroduced-from-7-0-1/\">Read our developer update</a> for more information.','{}','pending','woocommerce.com','2026-12-25 19:04:55',NULL,0,'plain','',0,0,'info');
INSERT INTO `wp_wc_admin_notes` VALUES (47,'woocommerce-STRIPE-Oct-2023-update-needed','update','en_US','Action required: Security update for WooCommerce Stripe Gateway','<strong>Your shop requires a security update to address a vulnerability in the WooCommerce Stripe Gateway</strong>. The fix for this vulnerability was released on October 17. Please update immediately.','{}','pending','woocommerce.com','2026-12-25 19:04:55',NULL,0,'plain','',0,0,'info');
INSERT INTO `wp_wc_admin_notes` VALUES (50,'sirt-woo-2024-11-xss-admin','update','en_US','An important update is required for WooCommerce','This update addresses a security vulnerability that could allow unauthorized access to administrative privileges on your site. <a href=\"https://developer.woocommerce.com/2024/12/03/woocommerce-9-4-3-and-woocommerce-9-3-4-available-now/\">Learn more</a>.\n<br><br>\n<strong>Please ensure your site is updated to the latest version to stay secure.</strong>','{}','pending','woocommerce.com','2026-12-25 19:04:55',NULL,0,'plain','',0,0,'info');
INSERT INTO `wp_wc_admin_notes` VALUES (51,'paypal-braintree-sdk-depreciation-2025-02-20','update','en_US','Update required for your PayPal Braintree extension','To continue securely accepting payments, you must update your PayPal Braintree extension to version 3.2.4 or newer before June 30, 2025. Your current extension version will not support payment processing after this date due to an SSL certificate update.','{}','pending','woocommerce.com','2026-12-25 19:04:55',NULL,0,'plain','',0,0,'info');
INSERT INTO `wp_wc_admin_notes` VALUES (52,'uk-vat-notice-2025-04-30','warning','en_US','UK VAT numbers are no longer supported','Due to recent HM Revenue &amp; Customs (HMRC) VAT API changes, your EU VAT Number for WooCommerce extension can no longer validate UK VAT numbers. HMRC now requires merchants to register an API key, which this extension does not currently support. We recommend EU/UK VAT Validation Manager for WooCommerce as a replacement','{}','pending','woocommerce.com','2026-12-25 19:04:55',NULL,0,'plain','',0,0,'info');
INSERT INTO `wp_wc_admin_notes` VALUES (53,'paypal-braintree-sdk-depreciation-2025-05-30','update','en_US','Action required: Update the PayPal Braintree extension','Your PayPal Braintree extension is using an outdated SDK and will stop processing payments after June 30, 2025, due to a root SSL certificate expiration. To avoid service disruption, update to version 3.2.4 or newer immediately.','{}','pending','woocommerce.com','2026-12-25 19:04:55',NULL,0,'plain','',0,0,'info');
INSERT INTO `wp_wc_admin_notes` VALUES (55,'google-for-woocommerce-mapi-update','update','en_US','Action Required by October 12, 2026: Your products will stop showing on Google','You need to update Google for WooCommerce to the latest version (3.9.4) to continue syncing your products to Google Merchant Center without issues. The Google for WooCommerce version you have installed uses the legacy Content API which has been deprecated and replaced by the advanced <a href=\"https://support.google.com/merchants/answer/16494522?hl=en\">Google Merchant API</a>.','{}','pending','woocommerce.com','2026-12-25 19:04:55',NULL,0,'plain','',0,0,'info');
INSERT INTO `wp_wc_admin_notes` VALUES (56,'wcpay_security_update_2026_11','update','en_US','Security update for WooPayments','Please update to the latest version of WooPayments now to address a security issue. If the update does not appear or fails, follow the update guidance or contact WooCommerce Support with your installed version.','{}','pending','woocommerce.com','2026-12-25 19:04:55',NULL,0,'plain','',0,0,'info');
INSERT INTO `wp_wc_admin_notes` VALUES (57,'update-request-a-quote','update','en_US','Security update for Request a Quote','Version 2.9.3 of Request a Quote includes an important security fix. Update the plugin as soon as possible. If the update isn’t available on your store, your WooCommerce.com subscription has expired or your store isn’t connected. You can fix both from My Subscriptions.','{}','pending','woocommerce.com','2026-12-25 19:04:55',NULL,0,'plain','',0,0,'info');
INSERT INTO `wp_wc_admin_notes` VALUES (58,'update-b2b','update','en_US','Security update for B2B for WooCommerce','Version 4.2.0 of B2B for WooCommerce includes an important security fix. Update the plugin as soon as possible. If the update isn’t available on your store, your WooCommerce.com subscription has expired or your store isn’t connected. You can fix both from My Subscriptions.','{}','pending','woocommerce.com','2026-12-25 19:04:55',NULL,0,'plain','',0,0,'info');
INSERT INTO `wp_wc_admin_notes` VALUES (59,'wccom-unsupported-wc-version-updates-paused','error','en_US','Unsupported WooCommerce version: some extension updates are paused','This store runs a WooCommerce version older than the two latest releases. Some WooCommerce.com extension updates are paused until you update, because those versions need a newer WooCommerce. Update WooCommerce to keep getting extension updates and security fixes.','{}','pending','woocommerce.com','2026-12-25 19:04:55',NULL,0,'plain','',0,0,'info');
INSERT INTO `wp_wc_admin_notes` VALUES (60,'wc-admin-orders-milestone','info','en_US','First order received','Congratulations on getting your first order! Now is a great time to learn how to manage your orders.','{\"current_milestone\":1}','unactioned','woocommerce-admin','2026-12-25 20:54:47',NULL,0,'plain','',0,0,'info');
/*!40000 ALTER TABLE `wp_wc_admin_notes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `wp_wc_category_lookup`
--

LOCK TABLES `wp_wc_category_lookup` WRITE;
/*!40000 ALTER TABLE `wp_wc_category_lookup` DISABLE KEYS */;
INSERT INTO `wp_wc_category_lookup` VALUES (16,16);
INSERT INTO `wp_wc_category_lookup` VALUES (17,17);
INSERT INTO `wp_wc_category_lookup` VALUES (18,18);
INSERT INTO `wp_wc_category_lookup` VALUES (19,19);
INSERT INTO `wp_wc_category_lookup` VALUES (20,20);
INSERT INTO `wp_wc_category_lookup` VALUES (21,21);
/*!40000 ALTER TABLE `wp_wc_category_lookup` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `wp_wc_customer_lookup`
--

LOCK TABLES `wp_wc_customer_lookup` WRITE;
/*!40000 ALTER TABLE `wp_wc_customer_lookup` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_wc_customer_lookup` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `wp_wc_download_log`
--

LOCK TABLES `wp_wc_download_log` WRITE;
/*!40000 ALTER TABLE `wp_wc_download_log` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_wc_download_log` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `wp_wc_order_addresses`
--

LOCK TABLES `wp_wc_order_addresses` WRITE;
/*!40000 ALTER TABLE `wp_wc_order_addresses` DISABLE KEYS */;
INSERT INTO `wp_wc_order_addresses` VALUES (1,104,'billing','Demo','Customer',NULL,'House 12, Street 5, Model Town',NULL,'Lahore','PB',NULL,'PK','demo.customer@example.com','03001234567');
INSERT INTO `wp_wc_order_addresses` VALUES (2,104,'shipping','Demo','Customer',NULL,'House 12, Street 5, Model Town',NULL,'Lahore','PB',NULL,'PK',NULL,'03001234567');
/*!40000 ALTER TABLE `wp_wc_order_addresses` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `wp_wc_order_coupon_lookup`
--

LOCK TABLES `wp_wc_order_coupon_lookup` WRITE;
/*!40000 ALTER TABLE `wp_wc_order_coupon_lookup` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_wc_order_coupon_lookup` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `wp_wc_order_operational_data`
--

LOCK TABLES `wp_wc_order_operational_data` WRITE;
/*!40000 ALTER TABLE `wp_wc_order_operational_data` DISABLE KEYS */;
INSERT INTO `wp_wc_order_operational_data` VALUES (1,104,'store-api','11.4.1',0,1,1,'8b91c9f9fd7a4bc442e534510f559d2b',1,'wc_order_CbD4NX3dMNfXw',1,NULL,NULL,0.00000000,200.00000000,0.00000000,315.00000000,1);
/*!40000 ALTER TABLE `wp_wc_order_operational_data` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `wp_wc_order_product_lookup`
--

LOCK TABLES `wp_wc_order_product_lookup` WRITE;
/*!40000 ALTER TABLE `wp_wc_order_product_lookup` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_wc_order_product_lookup` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `wp_wc_order_stats`
--

LOCK TABLES `wp_wc_order_stats` WRITE;
/*!40000 ALTER TABLE `wp_wc_order_stats` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_wc_order_stats` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `wp_wc_order_tax_lookup`
--

LOCK TABLES `wp_wc_order_tax_lookup` WRITE;
/*!40000 ALTER TABLE `wp_wc_order_tax_lookup` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_wc_order_tax_lookup` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `wp_wc_orders`
--

LOCK TABLES `wp_wc_orders` WRITE;
/*!40000 ALTER TABLE `wp_wc_orders` DISABLE KEYS */;
INSERT INTO `wp_wc_orders` VALUES (104,'wc-processing','PKR','shop_order',0.00000000,3032.00000000,0,'demo.customer@example.com','2026-12-25 19:29:10','2026-12-25 19:29:11',0,'cod','Cash on Delivery','','::1','curl/8.23.0','Test order - please call before delivery');
/*!40000 ALTER TABLE `wp_wc_orders` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `wp_wc_orders_meta`
--

LOCK TABLES `wp_wc_orders_meta` WRITE;
/*!40000 ALTER TABLE `wp_wc_orders_meta` DISABLE KEYS */;
INSERT INTO `wp_wc_orders_meta` VALUES (1,104,'_line_items_hash','6c285343da1e0c4ce33df2d7f97f343c');
INSERT INTO `wp_wc_orders_meta` VALUES (2,104,'_shipping_hash','bc89c6fbfde031597aef4536cfa9ecd2');
INSERT INTO `wp_wc_orders_meta` VALUES (3,104,'_coupons_hash','a384d9908aec2a30f70f3f029793d229');
INSERT INTO `wp_wc_orders_meta` VALUES (4,104,'_fees_hash','d751713988987e9331980363e24189ce');
INSERT INTO `wp_wc_orders_meta` VALUES (5,104,'_taxes_hash','d751713988987e9331980363e24189ce');
INSERT INTO `wp_wc_orders_meta` VALUES (6,104,'is_vat_exempt','no');
INSERT INTO `wp_wc_orders_meta` VALUES (7,104,'_billing_address_index','Demo Customer  House 12, Street 5, Model Town  Lahore PB  PK demo.customer@example.com 03001234567');
INSERT INTO `wp_wc_orders_meta` VALUES (8,104,'_shipping_address_index','Demo Customer  House 12, Street 5, Model Town  Lahore PB  PK 03001234567');
INSERT INTO `wp_wc_orders_meta` VALUES (11,104,'_coupon_usage_identities','a:1:{i:13;s:25:\"demo.customer@example.com\";}');
/*!40000 ALTER TABLE `wp_wc_orders_meta` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `wp_wc_product_attributes_lookup`
--

LOCK TABLES `wp_wc_product_attributes_lookup` WRITE;
/*!40000 ALTER TABLE `wp_wc_product_attributes_lookup` DISABLE KEYS */;
INSERT INTO `wp_wc_product_attributes_lookup` VALUES (52,51,'pa_size',22,1,1);
INSERT INTO `wp_wc_product_attributes_lookup` VALUES (53,51,'pa_size',23,1,1);
INSERT INTO `wp_wc_product_attributes_lookup` VALUES (55,54,'pa_pack',24,1,1);
INSERT INTO `wp_wc_product_attributes_lookup` VALUES (56,54,'pa_pack',25,1,1);
INSERT INTO `wp_wc_product_attributes_lookup` VALUES (57,54,'pa_pack',26,1,0);
/*!40000 ALTER TABLE `wp_wc_product_attributes_lookup` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `wp_wc_product_download_directories`
--

LOCK TABLES `wp_wc_product_download_directories` WRITE;
/*!40000 ALTER TABLE `wp_wc_product_download_directories` DISABLE KEYS */;
INSERT INTO `wp_wc_product_download_directories` VALUES (1,'file://C:/xampp/htdocs/shinedrive/wp-content/uploads/woocommerce_uploads/',1);
INSERT INTO `wp_wc_product_download_directories` VALUES (2,'http://localhost/shinedrive/wp-content/uploads/woocommerce_uploads/',1);
/*!40000 ALTER TABLE `wp_wc_product_download_directories` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `wp_wc_product_meta_lookup`
--

LOCK TABLES `wp_wc_product_meta_lookup` WRITE;
/*!40000 ALTER TABLE `wp_wc_product_meta_lookup` DISABLE KEYS */;
INSERT INTO `wp_wc_product_meta_lookup` VALUES (47,'SD-APC-500','','',0,0,899.0000,899.0000,0,50,'instock',0,0.00,0,'taxable','');
INSERT INTO `wp_wc_product_meta_lookup` VALUES (48,'SD-TYR-500','','',0,0,999.0000,999.0000,0,50,'instock',0,0.00,0,'taxable','');
INSERT INTO `wp_wc_product_meta_lookup` VALUES (49,'SD-INT-500','','',0,0,949.0000,949.0000,0,50,'instock',0,0.00,0,'taxable','');
INSERT INTO `wp_wc_product_meta_lookup` VALUES (50,'SD-GLS-500','','',0,0,749.0000,749.0000,0,49,'instock',0,0.00,1,'taxable','');
INSERT INTO `wp_wc_product_meta_lookup` VALUES (51,'SD-SHM','','',0,0,749.0000,1199.0000,0,NULL,'instock',0,0.00,2,'taxable','');
INSERT INTO `wp_wc_product_meta_lookup` VALUES (52,'SD-SHM-500','','',0,0,749.0000,749.0000,0,40,'instock',0,0.00,0,'taxable','parent');
INSERT INTO `wp_wc_product_meta_lookup` VALUES (53,'SD-SHM-1000','','',0,0,1199.0000,1199.0000,0,38,'instock',0,0.00,0,'taxable','parent');
INSERT INTO `wp_wc_product_meta_lookup` VALUES (54,'SD-MFC','','',0,0,349.0000,1399.0000,0,NULL,'instock',0,0.00,0,'taxable','');
INSERT INTO `wp_wc_product_meta_lookup` VALUES (55,'SD-MFC-1','','',0,0,349.0000,349.0000,0,100,'instock',0,0.00,0,'taxable','parent');
INSERT INTO `wp_wc_product_meta_lookup` VALUES (56,'SD-MFC-3','','',0,0,899.0000,899.0000,0,60,'instock',0,0.00,0,'taxable','parent');
INSERT INTO `wp_wc_product_meta_lookup` VALUES (57,'SD-MFC-5','','',0,0,1399.0000,1399.0000,0,0,'outofstock',0,0.00,0,'taxable','parent');
INSERT INTO `wp_wc_product_meta_lookup` VALUES (58,'SD-KIT-EXT','','',0,0,1449.0000,1449.0000,1,25,'instock',0,0.00,0,'taxable','');
INSERT INTO `wp_wc_product_meta_lookup` VALUES (59,'SD-KIT-INT','','',0,0,1199.0000,1199.0000,1,25,'instock',0,0.00,0,'taxable','');
INSERT INTO `wp_wc_product_meta_lookup` VALUES (60,'SD-KIT-ALL','','',0,0,4299.0000,4299.0000,1,14,'instock',0,0.00,0,'taxable','');
/*!40000 ALTER TABLE `wp_wc_product_meta_lookup` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `wp_wc_rate_limits`
--

LOCK TABLES `wp_wc_rate_limits` WRITE;
/*!40000 ALTER TABLE `wp_wc_rate_limits` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_wc_rate_limits` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `wp_wc_reserved_stock`
--

LOCK TABLES `wp_wc_reserved_stock` WRITE;
/*!40000 ALTER TABLE `wp_wc_reserved_stock` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_wc_reserved_stock` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `wp_wc_stock_notificationmeta`
--

LOCK TABLES `wp_wc_stock_notificationmeta` WRITE;
/*!40000 ALTER TABLE `wp_wc_stock_notificationmeta` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_wc_stock_notificationmeta` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `wp_wc_stock_notifications`
--

LOCK TABLES `wp_wc_stock_notifications` WRITE;
/*!40000 ALTER TABLE `wp_wc_stock_notifications` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_wc_stock_notifications` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `wp_wc_tax_rate_classes`
--

LOCK TABLES `wp_wc_tax_rate_classes` WRITE;
/*!40000 ALTER TABLE `wp_wc_tax_rate_classes` DISABLE KEYS */;
INSERT INTO `wp_wc_tax_rate_classes` VALUES (1,'Reduced rate','reduced-rate');
INSERT INTO `wp_wc_tax_rate_classes` VALUES (2,'Zero rate','zero-rate');
/*!40000 ALTER TABLE `wp_wc_tax_rate_classes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `wp_wc_ucp_idempotency_keys`
--

LOCK TABLES `wp_wc_ucp_idempotency_keys` WRITE;
/*!40000 ALTER TABLE `wp_wc_ucp_idempotency_keys` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_wc_ucp_idempotency_keys` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `wp_wc_webhooks`
--

LOCK TABLES `wp_wc_webhooks` WRITE;
/*!40000 ALTER TABLE `wp_wc_webhooks` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_wc_webhooks` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `wp_wfauditevents`
--

LOCK TABLES `wp_wfauditevents` WRITE;
/*!40000 ALTER TABLE `wp_wfauditevents` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_wfauditevents` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `wp_wfblocks7`
--

LOCK TABLES `wp_wfblocks7` WRITE;
/*!40000 ALTER TABLE `wp_wfblocks7` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_wfblocks7` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `wp_wfconfig`
--

LOCK TABLES `wp_wfconfig` WRITE;
/*!40000 ALTER TABLE `wp_wfconfig` DISABLE KEYS */;
INSERT INTO `wp_wfconfig` VALUES ('activatingIP','127.0.0.1','yes');
INSERT INTO `wp_wfconfig` VALUES ('actUpdateInterval','2','yes');
INSERT INTO `wp_wfconfig` VALUES ('addCacheComment','0','yes');
INSERT INTO `wp_wfconfig` VALUES ('advancedCommentScanning','1','yes');
INSERT INTO `wp_wfconfig` VALUES ('ajaxWatcherDisabled_admin','0','yes');
INSERT INTO `wp_wfconfig` VALUES ('ajaxWatcherDisabled_front','0','yes');
INSERT INTO `wp_wfconfig` VALUES ('alertEmails','','yes');
INSERT INTO `wp_wfconfig` VALUES ('alertOn_adminLogin','1','yes');
INSERT INTO `wp_wfconfig` VALUES ('alertOn_block','1','yes');
INSERT INTO `wp_wfconfig` VALUES ('alertOn_breachLogin','1','yes');
INSERT INTO `wp_wfconfig` VALUES ('alertOn_firstAdminLoginOnly','0','yes');
INSERT INTO `wp_wfconfig` VALUES ('alertOn_firstNonAdminLoginOnly','0','yes');
INSERT INTO `wp_wfconfig` VALUES ('alertOn_loginLockout','1','yes');
INSERT INTO `wp_wfconfig` VALUES ('alertOn_lostPasswdForm','1','yes');
INSERT INTO `wp_wfconfig` VALUES ('alertOn_nonAdminLogin','0','yes');
INSERT INTO `wp_wfconfig` VALUES ('alertOn_scanIssues','1','yes');
INSERT INTO `wp_wfconfig` VALUES ('alertOn_severityLevel','25','yes');
INSERT INTO `wp_wfconfig` VALUES ('alertOn_throttle','0','yes');
INSERT INTO `wp_wfconfig` VALUES ('alertOn_update','0','yes');
INSERT INTO `wp_wfconfig` VALUES ('alertOn_wafDeactivated','1','yes');
INSERT INTO `wp_wfconfig` VALUES ('alertOn_wordfenceDeactivated','1','yes');
INSERT INTO `wp_wfconfig` VALUES ('alert_maxHourly','5','yes');
INSERT INTO `wp_wfconfig` VALUES ('allowed404s','/favicon.ico\n/apple-touch-icon*.png\n/*@2x.png\n/browserconfig.xml','yes');
INSERT INTO `wp_wfconfig` VALUES ('allowed404s6116Migration','1','yes');
INSERT INTO `wp_wfconfig` VALUES ('allowHTTPSCaching','0','yes');
INSERT INTO `wp_wfconfig` VALUES ('allowLegacy2FA','0','yes');
INSERT INTO `wp_wfconfig` VALUES ('allowMySQLi','1','yes');
INSERT INTO `wp_wfconfig` VALUES ('allScansScheduled','a:0:{}','yes');
INSERT INTO `wp_wfconfig` VALUES ('apiKey','','yes');
INSERT INTO `wp_wfconfig` VALUES ('auditLogMode','default','yes');
INSERT INTO `wp_wfconfig` VALUES ('autoBlockScanners','1','yes');
INSERT INTO `wp_wfconfig` VALUES ('autoUpdate','0','yes');
INSERT INTO `wp_wfconfig` VALUES ('autoUpdateAttempts','0','yes');
INSERT INTO `wp_wfconfig` VALUES ('bannedURLs','','yes');
INSERT INTO `wp_wfconfig` VALUES ('blockCustomText','','yes');
INSERT INTO `wp_wfconfig` VALUES ('blockedTime','300','yes');
INSERT INTO `wp_wfconfig` VALUES ('blocks702Migration','1','yes');
INSERT INTO `wp_wfconfig` VALUES ('cacheType','disabled','yes');
INSERT INTO `wp_wfconfig` VALUES ('cbl_action','block','yes');
INSERT INTO `wp_wfconfig` VALUES ('cbl_bypassRedirDest','','yes');
INSERT INTO `wp_wfconfig` VALUES ('cbl_bypassRedirURL','','yes');
INSERT INTO `wp_wfconfig` VALUES ('cbl_bypassViewURL','','yes');
INSERT INTO `wp_wfconfig` VALUES ('cbl_cookieVal','6b2ebe5842dbd','yes');
INSERT INTO `wp_wfconfig` VALUES ('cbl_loggedInBlocked','','yes');
INSERT INTO `wp_wfconfig` VALUES ('cbl_redirURL','','yes');
INSERT INTO `wp_wfconfig` VALUES ('cbl_restOfSiteBlocked','1','yes');
INSERT INTO `wp_wfconfig` VALUES ('checkSpamIP','1','yes');
INSERT INTO `wp_wfconfig` VALUES ('config701Migration','1','yes');
INSERT INTO `wp_wfconfig` VALUES ('config720Migration','1','yes');
INSERT INTO `wp_wfconfig` VALUES ('dbTest','a:1:{s:5:\"nonce\";s:64:\"380b78f0862b64e20b7eb04ec57bb2aee6994cf7b6bf43db81149a04d731987f\";}','no');
INSERT INTO `wp_wfconfig` VALUES ('dbVersion','10.4.32-MariaDB','yes');
INSERT INTO `wp_wfconfig` VALUES ('debugOn','0','yes');
INSERT INTO `wp_wfconfig` VALUES ('deleteTablesOnDeact','0','yes');
INSERT INTO `wp_wfconfig` VALUES ('detectProxyNextCheck','1798830292','no');
INSERT INTO `wp_wfconfig` VALUES ('detectProxyNonce','deb77a2423865f2d54979fe382f126a518e2848a5777a278fa097db364423af4','no');
INSERT INTO `wp_wfconfig` VALUES ('detectProxyRecommendation','','no');
INSERT INTO `wp_wfconfig` VALUES ('diagnosticsWflogsRemovalHistory','[]','no');
INSERT INTO `wp_wfconfig` VALUES ('disableCodeExecutionUploads','0','yes');
INSERT INTO `wp_wfconfig` VALUES ('disableConfigCaching','0','yes');
INSERT INTO `wp_wfconfig` VALUES ('disableWAFIPBlocking','0','yes');
INSERT INTO `wp_wfconfig` VALUES ('dismissAutoPrependNotice','0','yes');
INSERT INTO `wp_wfconfig` VALUES ('displayAutomaticBlocks','1','yes');
INSERT INTO `wp_wfconfig` VALUES ('displayTopLevelAuditLog','1','yes');
INSERT INTO `wp_wfconfig` VALUES ('displayTopLevelBlocking','0','yes');
INSERT INTO `wp_wfconfig` VALUES ('displayTopLevelLiveTraffic','0','yes');
INSERT INTO `wp_wfconfig` VALUES ('displayTopLevelOptions','1','yes');
INSERT INTO `wp_wfconfig` VALUES ('email_summary_dashboard_widget_enabled','1','yes');
INSERT INTO `wp_wfconfig` VALUES ('email_summary_enabled','1','yes');
INSERT INTO `wp_wfconfig` VALUES ('email_summary_excluded_directories','wp-content/cache,wp-content/wflogs','yes');
INSERT INTO `wp_wfconfig` VALUES ('email_summary_interval','weekly','yes');
INSERT INTO `wp_wfconfig` VALUES ('enableRemoteIpLookup','1','yes');
INSERT INTO `wp_wfconfig` VALUES ('encKey','489d6281f55e9035','yes');
INSERT INTO `wp_wfconfig` VALUES ('fileContentsGSB6315Migration','1','yes');
INSERT INTO `wp_wfconfig` VALUES ('firewallEnabled','1','yes');
INSERT INTO `wp_wfconfig` VALUES ('hasKeyConflict','0','yes');
INSERT INTO `wp_wfconfig` VALUES ('howGetIPs','HTTP_CF_CONNECTING_IP','yes');
INSERT INTO `wp_wfconfig` VALUES ('howGetIPs_trusted_proxies','','yes');
INSERT INTO `wp_wfconfig` VALUES ('howGetIPs_trusted_proxy_preset','','yes');
INSERT INTO `wp_wfconfig` VALUES ('isPaid','','yes');
INSERT INTO `wp_wfconfig` VALUES ('keyType','free','yes');
INSERT INTO `wp_wfconfig` VALUES ('lastAdminLogin','a:6:{s:6:\"userID\";i:1;s:8:\"username\";s:5:\"admin\";s:9:\"firstName\";s:0:\"\";s:8:\"lastName\";s:0:\"\";s:4:\"time\";s:30:\"Sat 26th December @ 01:02:41AM\";s:2:\"IP\";s:39:\"2401:ba80:a369:22db:3d0e:4828:9ace:4fcd\";}','yes');
INSERT INTO `wp_wfconfig` VALUES ('lastAuditEvents','a:4:{i:0;a:2:{i:0;a:2:{i:0;s:19:\"user.auth.logged-in\";i:1;i:1798228961;}i:1;a:2:{i:0;s:20:\"user.auth.cookie-set\";i:1;i:1798228961;}}i:1;a:2:{i:0;a:2:{i:0;s:19:\"user.auth.logged-in\";i:1;i:1798227613;}i:1;a:2:{i:0;s:20:\"user.auth.cookie-set\";i:1;i:1798227613;}}i:2;a:2:{i:0;a:2:{i:0;s:21:\"site.plugin.activated\";i:1;i:1798225524;}i:1;a:2:{i:0;s:21:\"site.plugin.installed\";i:1;i:1798225521;}}i:3;a:1:{i:0;a:2:{i:0;s:21:\"site.plugin.activated\";i:1;i:1798225493;}}}','yes');
INSERT INTO `wp_wfconfig` VALUES ('lastBlockAggregation','1798225490','yes');
INSERT INTO `wp_wfconfig` VALUES ('lastDailyCron','1798225512','yes');
INSERT INTO `wp_wfconfig` VALUES ('lastPermissionsTemplateCheck','1798225531','yes');
INSERT INTO `wp_wfconfig` VALUES ('licenseType','free','yes');
INSERT INTO `wp_wfconfig` VALUES ('liveActivityPauseEnabled','1','yes');
INSERT INTO `wp_wfconfig` VALUES ('liveTrafficEnabled','0','yes');
INSERT INTO `wp_wfconfig` VALUES ('liveTraf_displayExpandedRecords','0','no');
INSERT INTO `wp_wfconfig` VALUES ('liveTraf_ignoreIPs','','yes');
INSERT INTO `wp_wfconfig` VALUES ('liveTraf_ignorePublishers','1','yes');
INSERT INTO `wp_wfconfig` VALUES ('liveTraf_ignoreUA','','yes');
INSERT INTO `wp_wfconfig` VALUES ('liveTraf_ignoreUsers','','yes');
INSERT INTO `wp_wfconfig` VALUES ('liveTraf_maxAge','30','yes');
INSERT INTO `wp_wfconfig` VALUES ('liveTraf_maxRows','2000','yes');
INSERT INTO `wp_wfconfig` VALUES ('loginSecurityEnabled','1','yes');
INSERT INTO `wp_wfconfig` VALUES ('loginSec_blockAdminReg','1','yes');
INSERT INTO `wp_wfconfig` VALUES ('loginSec_breachPasswds','admins','yes');
INSERT INTO `wp_wfconfig` VALUES ('loginSec_breachPasswds_enabled','1','yes');
INSERT INTO `wp_wfconfig` VALUES ('loginSec_countFailMins','240','yes');
INSERT INTO `wp_wfconfig` VALUES ('loginSec_disableApplicationPasswords','1','yes');
INSERT INTO `wp_wfconfig` VALUES ('loginSec_disableAuthorScan','1','yes');
INSERT INTO `wp_wfconfig` VALUES ('loginSec_disableOEmbedAuthor','0','yes');
INSERT INTO `wp_wfconfig` VALUES ('loginSec_enableSeparateTwoFactor','','yes');
INSERT INTO `wp_wfconfig` VALUES ('loginSec_lockInvalidUsers','0','yes');
INSERT INTO `wp_wfconfig` VALUES ('loginSec_lockoutMins','30','yes');
INSERT INTO `wp_wfconfig` VALUES ('loginSec_maskLoginErrors','1','yes');
INSERT INTO `wp_wfconfig` VALUES ('loginSec_maxFailures','5','yes');
INSERT INTO `wp_wfconfig` VALUES ('loginSec_maxForgotPasswd','20','yes');
INSERT INTO `wp_wfconfig` VALUES ('loginSec_requireAdminTwoFactor','0','yes');
INSERT INTO `wp_wfconfig` VALUES ('loginSec_strongPasswds','pubs','yes');
INSERT INTO `wp_wfconfig` VALUES ('loginSec_strongPasswds_enabled','1','yes');
INSERT INTO `wp_wfconfig` VALUES ('loginSec_userBlacklist','','yes');
INSERT INTO `wp_wfconfig` VALUES ('longEncKey','f74b12411d74a402f64e821ca79a6fed8f66b02006bdf7a3ba62211ad86546cd','yes');
INSERT INTO `wp_wfconfig` VALUES ('lowResourceScansEnabled','0','yes');
INSERT INTO `wp_wfconfig` VALUES ('manualScanType','onceDaily','yes');
INSERT INTO `wp_wfconfig` VALUES ('max404Crawlers','DISABLED','yes');
INSERT INTO `wp_wfconfig` VALUES ('max404Crawlers_action','throttle','yes');
INSERT INTO `wp_wfconfig` VALUES ('max404Humans','DISABLED','yes');
INSERT INTO `wp_wfconfig` VALUES ('max404Humans_action','throttle','yes');
INSERT INTO `wp_wfconfig` VALUES ('maxExecutionTime','0','yes');
INSERT INTO `wp_wfconfig` VALUES ('maxGlobalRequests','DISABLED','yes');
INSERT INTO `wp_wfconfig` VALUES ('maxGlobalRequests_action','throttle','yes');
INSERT INTO `wp_wfconfig` VALUES ('maxMem','256','yes');
INSERT INTO `wp_wfconfig` VALUES ('maxRequestsCrawlers','DISABLED','yes');
INSERT INTO `wp_wfconfig` VALUES ('maxRequestsCrawlers_action','throttle','yes');
INSERT INTO `wp_wfconfig` VALUES ('maxRequestsHumans','DISABLED','yes');
INSERT INTO `wp_wfconfig` VALUES ('maxRequestsHumans_action','throttle','yes');
INSERT INTO `wp_wfconfig` VALUES ('migration636_email_summary_excluded_directories','1','no');
INSERT INTO `wp_wfconfig` VALUES ('needsNewTour_auditlog','1','yes');
INSERT INTO `wp_wfconfig` VALUES ('needsNewTour_blocking','1','yes');
INSERT INTO `wp_wfconfig` VALUES ('needsNewTour_dashboard','1','yes');
INSERT INTO `wp_wfconfig` VALUES ('needsNewTour_firewall','1','yes');
INSERT INTO `wp_wfconfig` VALUES ('needsNewTour_livetraffic','1','yes');
INSERT INTO `wp_wfconfig` VALUES ('needsNewTour_scan','1','yes');
INSERT INTO `wp_wfconfig` VALUES ('needsUpgradeTour_auditlog','0','yes');
INSERT INTO `wp_wfconfig` VALUES ('needsUpgradeTour_blocking','0','yes');
INSERT INTO `wp_wfconfig` VALUES ('needsUpgradeTour_dashboard','0','yes');
INSERT INTO `wp_wfconfig` VALUES ('needsUpgradeTour_firewall','0','yes');
INSERT INTO `wp_wfconfig` VALUES ('needsUpgradeTour_livetraffic','0','yes');
INSERT INTO `wp_wfconfig` VALUES ('needsUpgradeTour_scan','0','yes');
INSERT INTO `wp_wfconfig` VALUES ('neverBlockBG','neverBlockVerified','yes');
INSERT INTO `wp_wfconfig` VALUES ('notification_blogHighlights','1','yes');
INSERT INTO `wp_wfconfig` VALUES ('notification_productUpdates','1','yes');
INSERT INTO `wp_wfconfig` VALUES ('notification_promotions','1','yes');
INSERT INTO `wp_wfconfig` VALUES ('notification_scanStatus','1','yes');
INSERT INTO `wp_wfconfig` VALUES ('notification_securityAlerts','1','yes');
INSERT INTO `wp_wfconfig` VALUES ('notification_updatesNeeded','1','yes');
INSERT INTO `wp_wfconfig` VALUES ('onboardingAttempt1','license','yes');
INSERT INTO `wp_wfconfig` VALUES ('onboardingAttempt2','skipped','yes');
INSERT INTO `wp_wfconfig` VALUES ('onboardingAttempt3','skipped','yes');
INSERT INTO `wp_wfconfig` VALUES ('onboardingAttempt3Initial','0','yes');
INSERT INTO `wp_wfconfig` VALUES ('onboardingDelayedAt','0','yes');
INSERT INTO `wp_wfconfig` VALUES ('onboardingLastVersion','','no');
INSERT INTO `wp_wfconfig` VALUES ('other_blockBadPOST','0','yes');
INSERT INTO `wp_wfconfig` VALUES ('other_bypassLitespeedNoabort','0','yes');
INSERT INTO `wp_wfconfig` VALUES ('other_hideWPVersion','0','yes');
INSERT INTO `wp_wfconfig` VALUES ('other_pwStrengthOnUpdate','1','yes');
INSERT INTO `wp_wfconfig` VALUES ('other_scanComments','1','yes');
INSERT INTO `wp_wfconfig` VALUES ('other_scanOutside','0','yes');
INSERT INTO `wp_wfconfig` VALUES ('other_WFNet','1','yes');
INSERT INTO `wp_wfconfig` VALUES ('previousWflogsFileList','[\".htaccess\",\"attack-data.php\",\"config-livewaf.php\",\"config-synced.php\",\"config-transient.php\",\"config.php\",\"geoip.mmdb\",\"ips.php\",\"rules.php\",\"template.php\"]','no');
INSERT INTO `wp_wfconfig` VALUES ('recentServerAddr','a:2:{s:3:\"::1\";i:1798225500;s:9:\"127.0.0.1\";i:1798228925;}','yes');
INSERT INTO `wp_wfconfig` VALUES ('satisfactionPromptDismissed','0','yes');
INSERT INTO `wp_wfconfig` VALUES ('satisfactionPromptInstallDate','1798225490','yes');
INSERT INTO `wp_wfconfig` VALUES ('satisfactionPromptOverride','1','yes');
INSERT INTO `wp_wfconfig` VALUES ('scansEnabled_checkGSB','1','yes');
INSERT INTO `wp_wfconfig` VALUES ('scansEnabled_checkHowGetIPs','1','yes');
INSERT INTO `wp_wfconfig` VALUES ('scansEnabled_checkReadableConfig','1','yes');
INSERT INTO `wp_wfconfig` VALUES ('scansEnabled_comments','1','yes');
INSERT INTO `wp_wfconfig` VALUES ('scansEnabled_core','1','yes');
INSERT INTO `wp_wfconfig` VALUES ('scansEnabled_coreUnknown','1','yes');
INSERT INTO `wp_wfconfig` VALUES ('scansEnabled_diskSpace','1','yes');
INSERT INTO `wp_wfconfig` VALUES ('scansEnabled_fileContents','1','yes');
INSERT INTO `wp_wfconfig` VALUES ('scansEnabled_fileContentsGSB','1','yes');
INSERT INTO `wp_wfconfig` VALUES ('scansEnabled_geoipSupport','1','yes');
INSERT INTO `wp_wfconfig` VALUES ('scansEnabled_highSense','0','yes');
INSERT INTO `wp_wfconfig` VALUES ('scansEnabled_malware','1','yes');
INSERT INTO `wp_wfconfig` VALUES ('scansEnabled_oldVersions','1','yes');
INSERT INTO `wp_wfconfig` VALUES ('scansEnabled_options','1','yes');
INSERT INTO `wp_wfconfig` VALUES ('scansEnabled_passwds','1','yes');
INSERT INTO `wp_wfconfig` VALUES ('scansEnabled_plugins','0','yes');
INSERT INTO `wp_wfconfig` VALUES ('scansEnabled_posts','1','yes');
INSERT INTO `wp_wfconfig` VALUES ('scansEnabled_scanImages','0','yes');
INSERT INTO `wp_wfconfig` VALUES ('scansEnabled_suspectedFiles','1','yes');
INSERT INTO `wp_wfconfig` VALUES ('scansEnabled_suspiciousAdminUsers','1','yes');
INSERT INTO `wp_wfconfig` VALUES ('scansEnabled_suspiciousOptions','1','yes');
INSERT INTO `wp_wfconfig` VALUES ('scansEnabled_themes','0','yes');
INSERT INTO `wp_wfconfig` VALUES ('scansEnabled_wafStatus','1','yes');
INSERT INTO `wp_wfconfig` VALUES ('scansEnabled_wpscan_directoryListingEnabled','1','yes');
INSERT INTO `wp_wfconfig` VALUES ('scansEnabled_wpscan_fullPathDisclosure','1','yes');
INSERT INTO `wp_wfconfig` VALUES ('scanType','standard','yes');
INSERT INTO `wp_wfconfig` VALUES ('scan_exclude','','yes');
INSERT INTO `wp_wfconfig` VALUES ('scan_force_ipv4_start','0','yes');
INSERT INTO `wp_wfconfig` VALUES ('scan_include_extra','','yes');
INSERT INTO `wp_wfconfig` VALUES ('scan_maxDuration','','yes');
INSERT INTO `wp_wfconfig` VALUES ('scan_maxIssues','1000','yes');
INSERT INTO `wp_wfconfig` VALUES ('scan_max_resume_attempts','2','yes');
INSERT INTO `wp_wfconfig` VALUES ('schedMode','auto','yes');
INSERT INTO `wp_wfconfig` VALUES ('schedStartHour','6','yes');
INSERT INTO `wp_wfconfig` VALUES ('scheduledScansEnabled','1','yes');
INSERT INTO `wp_wfconfig` VALUES ('security_news_wf_enabled','1','yes');
INSERT INTO `wp_wfconfig` VALUES ('security_news_wf_layout','rich','yes');
INSERT INTO `wp_wfconfig` VALUES ('security_news_wp_enabled','1','yes');
INSERT INTO `wp_wfconfig` VALUES ('security_news_wp_layout','rich','yes');
INSERT INTO `wp_wfconfig` VALUES ('serverDNS','1798228925;296;104.16.230.132','yes');
INSERT INTO `wp_wfconfig` VALUES ('showAdminBarMenu','1','yes');
INSERT INTO `wp_wfconfig` VALUES ('spamvertizeCheck','1','yes');
INSERT INTO `wp_wfconfig` VALUES ('ssl_verify','1','yes');
INSERT INTO `wp_wfconfig` VALUES ('startScansRemotely','0','yes');
INSERT INTO `wp_wfconfig` VALUES ('supportContent','{}','no');
INSERT INTO `wp_wfconfig` VALUES ('supportHash','','no');
INSERT INTO `wp_wfconfig` VALUES ('timeoffset_wf','-1','yes');
INSERT INTO `wp_wfconfig` VALUES ('timeoffset_wf_updated','1798225514','yes');
INSERT INTO `wp_wfconfig` VALUES ('totalAlertsSent','2','yes');
INSERT INTO `wp_wfconfig` VALUES ('totalLoginHits','6','yes');
INSERT INTO `wp_wfconfig` VALUES ('totalLogins','2','yes');
INSERT INTO `wp_wfconfig` VALUES ('touppBypassNextCheck','0','yes');
INSERT INTO `wp_wfconfig` VALUES ('touppPromptNeeded','1','yes');
INSERT INTO `wp_wfconfig` VALUES ('vulnerabilities_plugin','a:7:{i:0;a:3:{s:4:\"slug\";s:26:\"click-to-chat-for-whatsapp\";s:11:\"fromVersion\";s:4:\"4.49\";s:10:\"vulnerable\";b:0;}i:1;a:3:{s:4:\"slug\";s:14:\"kadence-blocks\";s:11:\"fromVersion\";s:5:\"3.9.5\";s:10:\"vulnerable\";b:0;}i:2;a:3:{s:4:\"slug\";s:16:\"seo-by-rank-math\";s:11:\"fromVersion\";s:7:\"1.0.285\";s:10:\"vulnerable\";b:0;}i:3;a:3:{s:4:\"slug\";s:22:\"variation-swatches-woo\";s:11:\"fromVersion\";s:6:\"1.0.15\";s:10:\"vulnerable\";b:0;}i:4;a:3:{s:4:\"slug\";s:11:\"woocommerce\";s:11:\"fromVersion\";s:6:\"11.4.1\";s:10:\"vulnerable\";b:0;}i:5;a:3:{s:4:\"slug\";s:9:\"wordfence\";s:11:\"fromVersion\";s:5:\"9.2.1\";s:10:\"vulnerable\";b:0;}i:6;a:3:{s:4:\"slug\";s:15:\"wp-mail-logging\";s:11:\"fromVersion\";s:6:\"1.17.1\";s:10:\"vulnerable\";b:0;}}','no');
INSERT INTO `wp_wfconfig` VALUES ('wafAlertInterval','600','yes');
INSERT INTO `wp_wfconfig` VALUES ('wafAlertOnAttacks','1','yes');
INSERT INTO `wp_wfconfig` VALUES ('wafAlertThreshold','100','yes');
INSERT INTO `wp_wfconfig` VALUES ('wafAlertWhitelist','','yes');
INSERT INTO `wp_wfconfig` VALUES ('waf_status','learning-mode','yes');
INSERT INTO `wp_wfconfig` VALUES ('whitelisted','','yes');
INSERT INTO `wp_wfconfig` VALUES ('whitelistedServices','{}','yes');
INSERT INTO `wp_wfconfig` VALUES ('whitelistHash','','no');
INSERT INTO `wp_wfconfig` VALUES ('whitelistPresets','{}','no');
INSERT INTO `wp_wfconfig` VALUES ('wordfenceI18n','1','yes');
INSERT INTO `wp_wfconfig` VALUES ('wordpressPluginVersions','a:8:{s:26:\"click-to-chat-for-whatsapp\";s:4:\"4.49\";s:14:\"contact-form-7\";s:5:\"6.2.6\";s:14:\"kadence-blocks\";s:5:\"3.9.5\";s:16:\"seo-by-rank-math\";s:7:\"1.0.285\";s:22:\"variation-swatches-woo\";s:6:\"1.0.15\";s:11:\"woocommerce\";s:6:\"11.4.1\";s:9:\"wordfence\";s:5:\"9.2.1\";s:15:\"wp-mail-logging\";s:6:\"1.17.1\";}','yes');
INSERT INTO `wp_wfconfig` VALUES ('wordpressThemeVersions','a:5:{s:5:\"ipsum\";s:3:\"1.0\";s:7:\"kadence\";s:7:\"1.6.0.2\";s:16:\"twentytwentyfive\";s:3:\"1.6\";s:16:\"twentytwentyfour\";s:3:\"1.7\";s:17:\"twentytwentythree\";s:3:\"1.8\";}','yes');
INSERT INTO `wp_wfconfig` VALUES ('wordpressVersion','7.2','yes');
INSERT INTO `wp_wfconfig` VALUES ('wp_home_url','https://visited-someone-independent-pest.trycloudflare.com/shinedrive','yes');
INSERT INTO `wp_wfconfig` VALUES ('wp_site_url','https://visited-someone-independent-pest.trycloudflare.com/shinedrive','yes');
/*!40000 ALTER TABLE `wp_wfconfig` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `wp_wfhoover`
--

LOCK TABLES `wp_wfhoover` WRITE;
/*!40000 ALTER TABLE `wp_wfhoover` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_wfhoover` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `wp_wflocs`
--

LOCK TABLES `wp_wflocs` WRITE;
/*!40000 ALTER TABLE `wp_wflocs` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_wflocs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `wp_wfls_2fa_secrets`
--

LOCK TABLES `wp_wfls_2fa_secrets` WRITE;
/*!40000 ALTER TABLE `wp_wfls_2fa_secrets` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_wfls_2fa_secrets` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `wp_wfls_passkeys`
--

LOCK TABLES `wp_wfls_passkeys` WRITE;
/*!40000 ALTER TABLE `wp_wfls_passkeys` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_wfls_passkeys` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `wp_wfls_role_counts`
--

LOCK TABLES `wp_wfls_role_counts` WRITE;
/*!40000 ALTER TABLE `wp_wfls_role_counts` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_wfls_role_counts` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `wp_wfls_settings`
--

LOCK TABLES `wp_wfls_settings` WRITE;
/*!40000 ALTER TABLE `wp_wfls_settings` DISABLE KEYS */;
INSERT INTO `wp_wfls_settings` VALUES ('2fa-user-grace-period','10','yes');
INSERT INTO `wp_wfls_settings` VALUES ('allow-disabling-ntp','1','yes');
INSERT INTO `wp_wfls_settings` VALUES ('allow-xml-rpc','1','yes');
INSERT INTO `wp_wfls_settings` VALUES ('always-show-login-security-menu','1','yes');
INSERT INTO `wp_wfls_settings` VALUES ('captcha-stats','{\"counts\": [0,0,0,0,0,0,0,0,0,0,0], \"avg\": 0}','yes');
INSERT INTO `wp_wfls_settings` VALUES ('delete-deactivation','','yes');
INSERT INTO `wp_wfls_settings` VALUES ('disable-temporary-tables','','yes');
INSERT INTO `wp_wfls_settings` VALUES ('dismissed-fresh-install-modal','','yes');
INSERT INTO `wp_wfls_settings` VALUES ('enable-2fa','','yes');
INSERT INTO `wp_wfls_settings` VALUES ('enable-auth-captcha','','yes');
INSERT INTO `wp_wfls_settings` VALUES ('enable-login-history-columns','1','yes');
INSERT INTO `wp_wfls_settings` VALUES ('enable-passkeys','','yes');
INSERT INTO `wp_wfls_settings` VALUES ('enable-shortcode','','yes');
INSERT INTO `wp_wfls_settings` VALUES ('enable-woocommerce-account-integration','','yes');
INSERT INTO `wp_wfls_settings` VALUES ('enable-woocommerce-integration','','yes');
INSERT INTO `wp_wfls_settings` VALUES ('global-notices','[]','yes');
INSERT INTO `wp_wfls_settings` VALUES ('ip-source','','yes');
INSERT INTO `wp_wfls_settings` VALUES ('ip-trusted-proxies','','yes');
INSERT INTO `wp_wfls_settings` VALUES ('last-secret-refresh','1798225489','yes');
INSERT INTO `wp_wfls_settings` VALUES ('ntp-failure-count','0','yes');
INSERT INTO `wp_wfls_settings` VALUES ('ntp-offset','-0.77923393249512','yes');
INSERT INTO `wp_wfls_settings` VALUES ('passkey-hostname-warning-version','0','yes');
INSERT INTO `wp_wfls_settings` VALUES ('passkey-relying-party-override','','yes');
INSERT INTO `wp_wfls_settings` VALUES ('passkey-sign-count-mode','reject-lower','yes');
INSERT INTO `wp_wfls_settings` VALUES ('public-suffix-list','[\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.001\\\\.test\\\\.code\\\\-builder\\\\-stg\\\\.platform\\\\.salesforce\\\\.com\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.airflow\\\\.cn\\\\-north\\\\-1\\\\.on\\\\.amazonwebservices\\\\.com\\\\.cn\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.airflow\\\\.cn\\\\-northwest\\\\-1\\\\.on\\\\.amazonwebservices\\\\.com\\\\.cn\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.ap\\\\-north\\\\-1\\\\.r\\\\.cloud\\\\.int\\\\.apple\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.ap\\\\-south\\\\-1\\\\.r\\\\.cloud\\\\.int\\\\.apple\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.ap\\\\-south\\\\-2\\\\.r\\\\.cloud\\\\.int\\\\.apple\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.cn\\\\-north\\\\-1\\\\.airflow\\\\.amazonaws\\\\.com\\\\.cn\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.cn\\\\-northwest\\\\-1\\\\.airflow\\\\.amazonaws\\\\.com\\\\.cn\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.eu\\\\-central\\\\-1\\\\.r\\\\.cloud\\\\.int\\\\.apple\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.eu\\\\-north\\\\-1\\\\.r\\\\.cloud\\\\.int\\\\.apple\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.rds\\\\.cn\\\\-north\\\\-1\\\\.amazonaws\\\\.com\\\\.cn\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.rds\\\\.cn\\\\-northwest\\\\-1\\\\.amazonaws\\\\.com\\\\.cn\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.us\\\\-central\\\\-1\\\\.r\\\\.cloud\\\\.int\\\\.apple\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.us\\\\-central\\\\-2\\\\.r\\\\.cloud\\\\.int\\\\.apple\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.us\\\\-east\\\\-1\\\\.r\\\\.cloud\\\\.int\\\\.apple\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.us\\\\-east\\\\-2\\\\.r\\\\.cloud\\\\.int\\\\.apple\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.us\\\\-west\\\\-1\\\\.r\\\\.cloud\\\\.int\\\\.apple\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.us\\\\-west\\\\-2\\\\.r\\\\.cloud\\\\.int\\\\.apple\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.us\\\\-west\\\\-3\\\\.r\\\\.cloud\\\\.int\\\\.apple\",\"auth\\\\.cognito\\\\-idp\\\\.eusc\\\\-de\\\\-east\\\\-1\\\\.on\\\\.amazonwebservices\\\\.eu\",\"jp\\\\.jp4\\\\.object\\\\.private\\\\.ncpstorage\\\\.com\",\"jp\\\\.jp5\\\\.object\\\\.private\\\\.ncpstorage\\\\.com\",\"s3\\\\-accesspoint\\\\.dualstack\\\\.cn\\\\-north\\\\-1\\\\.amazonaws\\\\.com\\\\.cn\",\"s3\\\\-accesspoint\\\\.dualstack\\\\.cn\\\\-northwest\\\\-1\\\\.amazonaws\\\\.com\\\\.cn\",\"s3\\\\-website\\\\.dualstack\\\\.cn\\\\-north\\\\-1\\\\.amazonaws\\\\.com\\\\.cn\",\"s3\\\\.dualstack\\\\.cn\\\\-north\\\\-1\\\\.amazonaws\\\\.com\\\\.cn\",\"s3\\\\.dualstack\\\\.cn\\\\-northwest\\\\-1\\\\.amazonaws\\\\.com\\\\.cn\",\"transfer\\\\-webapp\\\\.cn\\\\-north\\\\-1\\\\.on\\\\.amazonwebservices\\\\.com\\\\.cn\",\"transfer\\\\-webapp\\\\.cn\\\\-northwest\\\\-1\\\\.on\\\\.amazonwebservices\\\\.com\\\\.cn\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.af\\\\-south\\\\-1\\\\.airflow\\\\.amazonaws\\\\.com\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.af\\\\-south\\\\-1\\\\.rds\\\\.amazonaws\\\\.com\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.airflow\\\\.af\\\\-south\\\\-1\\\\.on\\\\.aws\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.airflow\\\\.ap\\\\-east\\\\-1\\\\.on\\\\.aws\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.airflow\\\\.ap\\\\-northeast\\\\-1\\\\.on\\\\.aws\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.airflow\\\\.ap\\\\-northeast\\\\-2\\\\.on\\\\.aws\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.airflow\\\\.ap\\\\-northeast\\\\-3\\\\.on\\\\.aws\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.airflow\\\\.ap\\\\-south\\\\-1\\\\.on\\\\.aws\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.airflow\\\\.ap\\\\-south\\\\-2\\\\.on\\\\.aws\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.airflow\\\\.ap\\\\-southeast\\\\-1\\\\.on\\\\.aws\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.airflow\\\\.ap\\\\-southeast\\\\-2\\\\.on\\\\.aws\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.airflow\\\\.ap\\\\-southeast\\\\-3\\\\.on\\\\.aws\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.airflow\\\\.ap\\\\-southeast\\\\-4\\\\.on\\\\.aws\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.airflow\\\\.ap\\\\-southeast\\\\-5\\\\.on\\\\.aws\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.airflow\\\\.ap\\\\-southeast\\\\-7\\\\.on\\\\.aws\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.airflow\\\\.ca\\\\-central\\\\-1\\\\.on\\\\.aws\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.airflow\\\\.ca\\\\-west\\\\-1\\\\.on\\\\.aws\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.airflow\\\\.eu\\\\-central\\\\-1\\\\.on\\\\.aws\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.airflow\\\\.eu\\\\-central\\\\-2\\\\.on\\\\.aws\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.airflow\\\\.eu\\\\-north\\\\-1\\\\.on\\\\.aws\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.airflow\\\\.eu\\\\-south\\\\-1\\\\.on\\\\.aws\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.airflow\\\\.eu\\\\-south\\\\-2\\\\.on\\\\.aws\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.airflow\\\\.eu\\\\-west\\\\-1\\\\.on\\\\.aws\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.airflow\\\\.eu\\\\-west\\\\-2\\\\.on\\\\.aws\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.airflow\\\\.eu\\\\-west\\\\-3\\\\.on\\\\.aws\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.airflow\\\\.il\\\\-central\\\\-1\\\\.on\\\\.aws\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.airflow\\\\.me\\\\-central\\\\-1\\\\.on\\\\.aws\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.airflow\\\\.me\\\\-south\\\\-1\\\\.on\\\\.aws\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.airflow\\\\.sa\\\\-east\\\\-1\\\\.on\\\\.aws\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.airflow\\\\.us\\\\-east\\\\-1\\\\.on\\\\.aws\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.airflow\\\\.us\\\\-east\\\\-2\\\\.on\\\\.aws\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.airflow\\\\.us\\\\-west\\\\-1\\\\.on\\\\.aws\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.airflow\\\\.us\\\\-west\\\\-2\\\\.on\\\\.aws\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.ap\\\\-east\\\\-1\\\\.airflow\\\\.amazonaws\\\\.com\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.ap\\\\-east\\\\-1\\\\.cs\\\\.amazonlightsail\\\\.com\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.ap\\\\-east\\\\-1\\\\.rds\\\\.amazonaws\\\\.com\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.ap\\\\-east\\\\-2\\\\.rds\\\\.amazonaws\\\\.com\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.ap\\\\-northeast\\\\-1\\\\.airflow\\\\.amazonaws\\\\.com\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.ap\\\\-northeast\\\\-1\\\\.cs\\\\.amazonlightsail\\\\.com\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.ap\\\\-northeast\\\\-1\\\\.rds\\\\.amazonaws\\\\.com\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.ap\\\\-northeast\\\\-2\\\\.airflow\\\\.amazonaws\\\\.com\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.ap\\\\-northeast\\\\-2\\\\.cs\\\\.amazonlightsail\\\\.com\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.ap\\\\-northeast\\\\-2\\\\.rds\\\\.amazonaws\\\\.com\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.ap\\\\-northeast\\\\-3\\\\.airflow\\\\.amazonaws\\\\.com\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.ap\\\\-northeast\\\\-3\\\\.rds\\\\.amazonaws\\\\.com\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.ap\\\\-south\\\\-1\\\\.airflow\\\\.amazonaws\\\\.com\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.ap\\\\-south\\\\-1\\\\.cs\\\\.amazonlightsail\\\\.com\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.ap\\\\-south\\\\-1\\\\.rds\\\\.amazonaws\\\\.com\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.ap\\\\-south\\\\-2\\\\.airflow\\\\.amazonaws\\\\.com\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.ap\\\\-south\\\\-2\\\\.rds\\\\.amazonaws\\\\.com\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.ap\\\\-southeast\\\\-1\\\\.airflow\\\\.amazonaws\\\\.com\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.ap\\\\-southeast\\\\-1\\\\.cs\\\\.amazonlightsail\\\\.com\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.ap\\\\-southeast\\\\-1\\\\.rds\\\\.amazonaws\\\\.com\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.ap\\\\-southeast\\\\-2\\\\.airflow\\\\.amazonaws\\\\.com\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.ap\\\\-southeast\\\\-2\\\\.cs\\\\.amazonlightsail\\\\.com\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.ap\\\\-southeast\\\\-2\\\\.rds\\\\.amazonaws\\\\.com\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.ap\\\\-southeast\\\\-3\\\\.airflow\\\\.amazonaws\\\\.com\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.ap\\\\-southeast\\\\-3\\\\.cs\\\\.amazonlightsail\\\\.com\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.ap\\\\-southeast\\\\-3\\\\.rds\\\\.amazonaws\\\\.com\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.ap\\\\-southeast\\\\-4\\\\.airflow\\\\.amazonaws\\\\.com\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.ap\\\\-southeast\\\\-4\\\\.rds\\\\.amazonaws\\\\.com\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.ap\\\\-southeast\\\\-5\\\\.airflow\\\\.amazonaws\\\\.com\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.ap\\\\-southeast\\\\-5\\\\.cs\\\\.amazonlightsail\\\\.com\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.ap\\\\-southeast\\\\-5\\\\.rds\\\\.amazonaws\\\\.com\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.ap\\\\-southeast\\\\-6\\\\.rds\\\\.amazonaws\\\\.com\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.ap\\\\-southeast\\\\-7\\\\.airflow\\\\.amazonaws\\\\.com\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.ap\\\\-southeast\\\\-7\\\\.rds\\\\.amazonaws\\\\.com\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.ca\\\\-central\\\\-1\\\\.airflow\\\\.amazonaws\\\\.com\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.ca\\\\-central\\\\-1\\\\.cs\\\\.amazonlightsail\\\\.com\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.ca\\\\-central\\\\-1\\\\.rds\\\\.amazonaws\\\\.com\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.ca\\\\-west\\\\-1\\\\.airflow\\\\.amazonaws\\\\.com\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.ca\\\\-west\\\\-1\\\\.rds\\\\.amazonaws\\\\.com\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.compute\\\\.amazonaws\\\\.com\\\\.cn\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.elb\\\\.amazonaws\\\\.com\\\\.cn\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.eu\\\\-central\\\\-1\\\\.airflow\\\\.amazonaws\\\\.com\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.eu\\\\-central\\\\-1\\\\.cs\\\\.amazonlightsail\\\\.com\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.eu\\\\-central\\\\-1\\\\.rds\\\\.amazonaws\\\\.com\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.eu\\\\-central\\\\-2\\\\.airflow\\\\.amazonaws\\\\.com\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.eu\\\\-central\\\\-2\\\\.rds\\\\.amazonaws\\\\.com\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.eu\\\\-north\\\\-1\\\\.airflow\\\\.amazonaws\\\\.com\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.eu\\\\-north\\\\-1\\\\.cs\\\\.amazonlightsail\\\\.com\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.eu\\\\-south\\\\-1\\\\.airflow\\\\.amazonaws\\\\.com\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.eu\\\\-south\\\\-2\\\\.airflow\\\\.amazonaws\\\\.com\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.eu\\\\-south\\\\-2\\\\.cs\\\\.amazonlightsail\\\\.com\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.eu\\\\-west\\\\-1\\\\.airflow\\\\.amazonaws\\\\.com\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.eu\\\\-west\\\\-1\\\\.cs\\\\.amazonlightsail\\\\.com\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.eu\\\\-west\\\\-1\\\\.rds\\\\.amazonaws\\\\.com\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.eu\\\\-west\\\\-2\\\\.airflow\\\\.amazonaws\\\\.com\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.eu\\\\-west\\\\-2\\\\.cs\\\\.amazonlightsail\\\\.com\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.eu\\\\-west\\\\-2\\\\.rds\\\\.amazonaws\\\\.com\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.eu\\\\-west\\\\-3\\\\.airflow\\\\.amazonaws\\\\.com\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.eu\\\\-west\\\\-3\\\\.cs\\\\.amazonlightsail\\\\.com\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.eu\\\\-west\\\\-3\\\\.rds\\\\.amazonaws\\\\.com\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.il\\\\-central\\\\-1\\\\.airflow\\\\.amazonaws\\\\.com\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.il\\\\-central\\\\-1\\\\.rds\\\\.amazonaws\\\\.com\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.me\\\\-central\\\\-1\\\\.airflow\\\\.amazonaws\\\\.com\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.me\\\\-central\\\\-1\\\\.rds\\\\.amazonaws\\\\.com\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.me\\\\-south\\\\-1\\\\.airflow\\\\.amazonaws\\\\.com\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.me\\\\-south\\\\-1\\\\.rds\\\\.amazonaws\\\\.com\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.mx\\\\-central\\\\-1\\\\.rds\\\\.amazonaws\\\\.com\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.r\\\\.cloud\\\\.int\\\\.apple\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.sa\\\\-east\\\\-1\\\\.airflow\\\\.amazonaws\\\\.com\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.sa\\\\-east\\\\-1\\\\.cs\\\\.amazonlightsail\\\\.com\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.sa\\\\-east\\\\-1\\\\.rds\\\\.amazonaws\\\\.com\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.us\\\\-east\\\\-1\\\\.airflow\\\\.amazonaws\\\\.com\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.us\\\\-east\\\\-1\\\\.cs\\\\.amazonlightsail\\\\.com\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.us\\\\-east\\\\-1\\\\.rds\\\\.amazonaws\\\\.com\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.us\\\\-east\\\\-2\\\\.airflow\\\\.amazonaws\\\\.com\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.us\\\\-east\\\\-2\\\\.cs\\\\.amazonlightsail\\\\.com\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.us\\\\-east\\\\-2\\\\.rds\\\\.amazonaws\\\\.com\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.us\\\\-gov\\\\-east\\\\-1\\\\.rds\\\\.amazonaws\\\\.com\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.us\\\\-gov\\\\-west\\\\-1\\\\.rds\\\\.amazonaws\\\\.com\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.us\\\\-northeast\\\\-1\\\\.rds\\\\.amazonaws\\\\.com\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.us\\\\-west\\\\-1\\\\.airflow\\\\.amazonaws\\\\.com\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.us\\\\-west\\\\-1\\\\.rds\\\\.amazonaws\\\\.com\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.us\\\\-west\\\\-2\\\\.airflow\\\\.amazonaws\\\\.com\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.us\\\\-west\\\\-2\\\\.cs\\\\.amazonlightsail\\\\.com\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.us\\\\-west\\\\-2\\\\.rds\\\\.amazonaws\\\\.com\",\"app\\\\.os\\\\.stg\\\\.fedoraproject\\\\.org\",\"apps\\\\.aos\\\\.qa\\\\.quanticxusercontent\\\\.com\",\"cn\\\\-north\\\\-1\\\\.eb\\\\.amazonaws\\\\.com\\\\.cn\",\"cn\\\\-northwest\\\\-1\\\\.eb\\\\.amazonaws\\\\.com\\\\.cn\",\"consent\\\\-portal\\\\.bedrock\\\\-agentcore\\\\.ap\\\\-northeast\\\\-1\\\\.amazonaws\\\\.com\",\"consent\\\\-portal\\\\.bedrock\\\\-agentcore\\\\.ap\\\\-northeast\\\\-2\\\\.amazonaws\\\\.com\",\"consent\\\\-portal\\\\.bedrock\\\\-agentcore\\\\.ap\\\\-south\\\\-1\\\\.amazonaws\\\\.com\",\"consent\\\\-portal\\\\.bedrock\\\\-agentcore\\\\.ap\\\\-south\\\\-2\\\\.amazonaws\\\\.com\",\"consent\\\\-portal\\\\.bedrock\\\\-agentcore\\\\.ap\\\\-southeast\\\\-1\\\\.amazonaws\\\\.com\",\"consent\\\\-portal\\\\.bedrock\\\\-agentcore\\\\.ap\\\\-southeast\\\\-2\\\\.amazonaws\\\\.com\",\"consent\\\\-portal\\\\.bedrock\\\\-agentcore\\\\.ap\\\\-southeast\\\\-5\\\\.amazonaws\\\\.com\",\"consent\\\\-portal\\\\.bedrock\\\\-agentcore\\\\.ap\\\\-southeast\\\\-7\\\\.amazonaws\\\\.com\",\"consent\\\\-portal\\\\.bedrock\\\\-agentcore\\\\.ca\\\\-central\\\\-1\\\\.amazonaws\\\\.com\",\"consent\\\\-portal\\\\.bedrock\\\\-agentcore\\\\.eu\\\\-central\\\\-1\\\\.amazonaws\\\\.com\",\"consent\\\\-portal\\\\.bedrock\\\\-agentcore\\\\.eu\\\\-north\\\\-1\\\\.amazonaws\\\\.com\",\"consent\\\\-portal\\\\.bedrock\\\\-agentcore\\\\.eu\\\\-south\\\\-1\\\\.amazonaws\\\\.com\",\"consent\\\\-portal\\\\.bedrock\\\\-agentcore\\\\.eu\\\\-south\\\\-2\\\\.amazonaws\\\\.com\",\"consent\\\\-portal\\\\.bedrock\\\\-agentcore\\\\.eu\\\\-west\\\\-1\\\\.amazonaws\\\\.com\",\"consent\\\\-portal\\\\.bedrock\\\\-agentcore\\\\.eu\\\\-west\\\\-2\\\\.amazonaws\\\\.com\",\"consent\\\\-portal\\\\.bedrock\\\\-agentcore\\\\.eu\\\\-west\\\\-3\\\\.amazonaws\\\\.com\",\"consent\\\\-portal\\\\.bedrock\\\\-agentcore\\\\.sa\\\\-east\\\\-1\\\\.amazonaws\\\\.com\",\"consent\\\\-portal\\\\.bedrock\\\\-agentcore\\\\.us\\\\-east\\\\-1\\\\.amazonaws\\\\.com\",\"consent\\\\-portal\\\\.bedrock\\\\-agentcore\\\\.us\\\\-east\\\\-2\\\\.amazonaws\\\\.com\",\"consent\\\\-portal\\\\.bedrock\\\\-agentcore\\\\.us\\\\-gov\\\\-west\\\\-1\\\\.amazonaws\\\\.com\",\"consent\\\\-portal\\\\.bedrock\\\\-agentcore\\\\.us\\\\-west\\\\-1\\\\.amazonaws\\\\.com\",\"consent\\\\-portal\\\\.bedrock\\\\-agentcore\\\\.us\\\\-west\\\\-2\\\\.amazonaws\\\\.com\",\"emrappui\\\\-prod\\\\.cn\\\\-north\\\\-1\\\\.amazonaws\\\\.com\\\\.cn\",\"emrappui\\\\-prod\\\\.cn\\\\-northwest\\\\-1\\\\.amazonaws\\\\.com\\\\.cn\",\"emrnotebooks\\\\-prod\\\\.cn\\\\-north\\\\-1\\\\.amazonaws\\\\.com\\\\.cn\",\"emrnotebooks\\\\-prod\\\\.cn\\\\-northwest\\\\-1\\\\.amazonaws\\\\.com\\\\.cn\",\"emrstudio\\\\-prod\\\\.cn\\\\-north\\\\-1\\\\.amazonaws\\\\.com\\\\.cn\",\"emrstudio\\\\-prod\\\\.cn\\\\-northwest\\\\-1\\\\.amazonaws\\\\.com\\\\.cn\",\"execute\\\\-api\\\\.cn\\\\-north\\\\-1\\\\.amazonaws\\\\.com\\\\.cn\",\"execute\\\\-api\\\\.cn\\\\-northwest\\\\-1\\\\.amazonaws\\\\.com\\\\.cn\",\"functions\\\\.fnc\\\\.fr\\\\-par\\\\.scw\\\\.cloud\",\"it1\\\\.eur\\\\.aruba\\\\.jenv\\\\-aruba\\\\.cloud\",\"jp\\\\.jp4\\\\.object\\\\.ncpstorage\\\\.com\",\"jp\\\\.jp5\\\\.object\\\\.ncpstorage\\\\.com\",\"jp\\\\.object\\\\.private\\\\.ncpstorage\\\\.com\",\"kr\\\\.object\\\\.private\\\\.fin\\\\-ncloudstorage\\\\.com\",\"kr\\\\.object\\\\.private\\\\.gov\\\\-ncloudstorage\\\\.com\",\"kr\\\\.object\\\\.private\\\\.ncloudstorage\\\\.com\",\"kr\\\\.object\\\\.private\\\\.ncpstorage\\\\.com\",\"krs\\\\.object\\\\.private\\\\.gov\\\\-ncloudstorage\\\\.com\",\"mrap\\\\.accesspoint\\\\.s3\\\\-global\\\\.amazonaws\\\\.com\",\"nodes\\\\.k8s\\\\.fr\\\\-par\\\\.scw\\\\.cloud\",\"nodes\\\\.k8s\\\\.nl\\\\-ams\\\\.scw\\\\.cloud\",\"nodes\\\\.k8s\\\\.pl\\\\-waw\\\\.scw\\\\.cloud\",\"notebook\\\\.cn\\\\-north\\\\-1\\\\.sagemaker\\\\.com\\\\.cn\",\"notebook\\\\.cn\\\\-northwest\\\\-1\\\\.sagemaker\\\\.com\\\\.cn\",\"s3\\\\-accesspoint\\\\-fips\\\\.dualstack\\\\.ca\\\\-central\\\\-1\\\\.amazonaws\\\\.com\",\"s3\\\\-accesspoint\\\\-fips\\\\.dualstack\\\\.ca\\\\-west\\\\-1\\\\.amazonaws\\\\.com\",\"s3\\\\-accesspoint\\\\-fips\\\\.dualstack\\\\.us\\\\-east\\\\-1\\\\.amazonaws\\\\.com\",\"s3\\\\-accesspoint\\\\-fips\\\\.dualstack\\\\.us\\\\-east\\\\-2\\\\.amazonaws\\\\.com\",\"s3\\\\-accesspoint\\\\-fips\\\\.dualstack\\\\.us\\\\-gov\\\\-east\\\\-1\\\\.amazonaws\\\\.com\",\"s3\\\\-accesspoint\\\\-fips\\\\.dualstack\\\\.us\\\\-gov\\\\-west\\\\-1\\\\.amazonaws\\\\.com\",\"s3\\\\-accesspoint\\\\-fips\\\\.dualstack\\\\.us\\\\-west\\\\-1\\\\.amazonaws\\\\.com\",\"s3\\\\-accesspoint\\\\-fips\\\\.dualstack\\\\.us\\\\-west\\\\-2\\\\.amazonaws\\\\.com\",\"s3\\\\-accesspoint\\\\.cn\\\\-north\\\\-1\\\\.amazonaws\\\\.com\\\\.cn\",\"s3\\\\-accesspoint\\\\.cn\\\\-northwest\\\\-1\\\\.amazonaws\\\\.com\\\\.cn\",\"s3\\\\-accesspoint\\\\.dualstack\\\\.af\\\\-south\\\\-1\\\\.amazonaws\\\\.com\",\"s3\\\\-accesspoint\\\\.dualstack\\\\.ap\\\\-east\\\\-1\\\\.amazonaws\\\\.com\",\"s3\\\\-accesspoint\\\\.dualstack\\\\.ap\\\\-northeast\\\\-1\\\\.amazonaws\\\\.com\",\"s3\\\\-accesspoint\\\\.dualstack\\\\.ap\\\\-northeast\\\\-2\\\\.amazonaws\\\\.com\",\"s3\\\\-accesspoint\\\\.dualstack\\\\.ap\\\\-northeast\\\\-3\\\\.amazonaws\\\\.com\",\"s3\\\\-accesspoint\\\\.dualstack\\\\.ap\\\\-south\\\\-1\\\\.amazonaws\\\\.com\",\"s3\\\\-accesspoint\\\\.dualstack\\\\.ap\\\\-south\\\\-2\\\\.amazonaws\\\\.com\",\"s3\\\\-accesspoint\\\\.dualstack\\\\.ap\\\\-southeast\\\\-1\\\\.amazonaws\\\\.com\",\"s3\\\\-accesspoint\\\\.dualstack\\\\.ap\\\\-southeast\\\\-2\\\\.amazonaws\\\\.com\",\"s3\\\\-accesspoint\\\\.dualstack\\\\.ap\\\\-southeast\\\\-3\\\\.amazonaws\\\\.com\",\"s3\\\\-accesspoint\\\\.dualstack\\\\.ap\\\\-southeast\\\\-4\\\\.amazonaws\\\\.com\",\"s3\\\\-accesspoint\\\\.dualstack\\\\.ap\\\\-southeast\\\\-5\\\\.amazonaws\\\\.com\",\"s3\\\\-accesspoint\\\\.dualstack\\\\.ca\\\\-central\\\\-1\\\\.amazonaws\\\\.com\",\"s3\\\\-accesspoint\\\\.dualstack\\\\.ca\\\\-west\\\\-1\\\\.amazonaws\\\\.com\",\"s3\\\\-accesspoint\\\\.dualstack\\\\.eu\\\\-central\\\\-1\\\\.amazonaws\\\\.com\",\"s3\\\\-accesspoint\\\\.dualstack\\\\.eu\\\\-central\\\\-2\\\\.amazonaws\\\\.com\",\"s3\\\\-accesspoint\\\\.dualstack\\\\.eu\\\\-north\\\\-1\\\\.amazonaws\\\\.com\",\"s3\\\\-accesspoint\\\\.dualstack\\\\.eu\\\\-south\\\\-1\\\\.amazonaws\\\\.com\",\"s3\\\\-accesspoint\\\\.dualstack\\\\.eu\\\\-south\\\\-2\\\\.amazonaws\\\\.com\",\"s3\\\\-accesspoint\\\\.dualstack\\\\.eu\\\\-west\\\\-1\\\\.amazonaws\\\\.com\",\"s3\\\\-accesspoint\\\\.dualstack\\\\.eu\\\\-west\\\\-2\\\\.amazonaws\\\\.com\",\"s3\\\\-accesspoint\\\\.dualstack\\\\.eu\\\\-west\\\\-3\\\\.amazonaws\\\\.com\",\"s3\\\\-accesspoint\\\\.dualstack\\\\.il\\\\-central\\\\-1\\\\.amazonaws\\\\.com\",\"s3\\\\-accesspoint\\\\.dualstack\\\\.me\\\\-central\\\\-1\\\\.amazonaws\\\\.com\",\"s3\\\\-accesspoint\\\\.dualstack\\\\.me\\\\-south\\\\-1\\\\.amazonaws\\\\.com\",\"s3\\\\-accesspoint\\\\.dualstack\\\\.sa\\\\-east\\\\-1\\\\.amazonaws\\\\.com\",\"s3\\\\-accesspoint\\\\.dualstack\\\\.us\\\\-east\\\\-1\\\\.amazonaws\\\\.com\",\"s3\\\\-accesspoint\\\\.dualstack\\\\.us\\\\-east\\\\-2\\\\.amazonaws\\\\.com\",\"s3\\\\-accesspoint\\\\.dualstack\\\\.us\\\\-gov\\\\-east\\\\-1\\\\.amazonaws\\\\.com\",\"s3\\\\-accesspoint\\\\.dualstack\\\\.us\\\\-gov\\\\-west\\\\-1\\\\.amazonaws\\\\.com\",\"s3\\\\-accesspoint\\\\.dualstack\\\\.us\\\\-west\\\\-1\\\\.amazonaws\\\\.com\",\"s3\\\\-accesspoint\\\\.dualstack\\\\.us\\\\-west\\\\-2\\\\.amazonaws\\\\.com\",\"s3\\\\-deprecated\\\\.cn\\\\-north\\\\-1\\\\.amazonaws\\\\.com\\\\.cn\",\"s3\\\\-fips\\\\.dualstack\\\\.ca\\\\-central\\\\-1\\\\.amazonaws\\\\.com\",\"s3\\\\-fips\\\\.dualstack\\\\.ca\\\\-west\\\\-1\\\\.amazonaws\\\\.com\",\"s3\\\\-fips\\\\.dualstack\\\\.us\\\\-east\\\\-1\\\\.amazonaws\\\\.com\",\"s3\\\\-fips\\\\.dualstack\\\\.us\\\\-east\\\\-2\\\\.amazonaws\\\\.com\",\"s3\\\\-fips\\\\.dualstack\\\\.us\\\\-gov\\\\-east\\\\-1\\\\.amazonaws\\\\.com\",\"s3\\\\-fips\\\\.dualstack\\\\.us\\\\-gov\\\\-west\\\\-1\\\\.amazonaws\\\\.com\",\"s3\\\\-fips\\\\.dualstack\\\\.us\\\\-west\\\\-1\\\\.amazonaws\\\\.com\",\"s3\\\\-fips\\\\.dualstack\\\\.us\\\\-west\\\\-2\\\\.amazonaws\\\\.com\",\"s3\\\\-object\\\\-lambda\\\\.cn\\\\-north\\\\-1\\\\.amazonaws\\\\.com\\\\.cn\",\"s3\\\\-object\\\\-lambda\\\\.cn\\\\-northwest\\\\-1\\\\.amazonaws\\\\.com\\\\.cn\",\"s3\\\\-website\\\\.cn\\\\-north\\\\-1\\\\.amazonaws\\\\.com\\\\.cn\",\"s3\\\\-website\\\\.cn\\\\-northwest\\\\-1\\\\.amazonaws\\\\.com\\\\.cn\",\"s3\\\\-website\\\\.de\\\\.object\\\\.ncloudstorage\\\\.com\",\"s3\\\\-website\\\\.dualstack\\\\.af\\\\-south\\\\-1\\\\.amazonaws\\\\.com\",\"s3\\\\-website\\\\.dualstack\\\\.ap\\\\-northeast\\\\-1\\\\.amazonaws\\\\.com\",\"s3\\\\-website\\\\.dualstack\\\\.ap\\\\-northeast\\\\-2\\\\.amazonaws\\\\.com\",\"s3\\\\-website\\\\.dualstack\\\\.ap\\\\-northeast\\\\-3\\\\.amazonaws\\\\.com\",\"s3\\\\-website\\\\.dualstack\\\\.ap\\\\-south\\\\-1\\\\.amazonaws\\\\.com\",\"s3\\\\-website\\\\.dualstack\\\\.ap\\\\-south\\\\-2\\\\.amazonaws\\\\.com\",\"s3\\\\-website\\\\.dualstack\\\\.ap\\\\-southeast\\\\-1\\\\.amazonaws\\\\.com\",\"s3\\\\-website\\\\.dualstack\\\\.ap\\\\-southeast\\\\-2\\\\.amazonaws\\\\.com\",\"s3\\\\-website\\\\.dualstack\\\\.ap\\\\-southeast\\\\-3\\\\.amazonaws\\\\.com\",\"s3\\\\-website\\\\.dualstack\\\\.ap\\\\-southeast\\\\-4\\\\.amazonaws\\\\.com\",\"s3\\\\-website\\\\.dualstack\\\\.ap\\\\-southeast\\\\-5\\\\.amazonaws\\\\.com\",\"s3\\\\-website\\\\.dualstack\\\\.ca\\\\-central\\\\-1\\\\.amazonaws\\\\.com\",\"s3\\\\-website\\\\.dualstack\\\\.ca\\\\-west\\\\-1\\\\.amazonaws\\\\.com\",\"s3\\\\-website\\\\.dualstack\\\\.eu\\\\-central\\\\-1\\\\.amazonaws\\\\.com\",\"s3\\\\-website\\\\.dualstack\\\\.eu\\\\-central\\\\-2\\\\.amazonaws\\\\.com\",\"s3\\\\-website\\\\.dualstack\\\\.eu\\\\-south\\\\-1\\\\.amazonaws\\\\.com\",\"s3\\\\-website\\\\.dualstack\\\\.eu\\\\-south\\\\-2\\\\.amazonaws\\\\.com\",\"s3\\\\-website\\\\.dualstack\\\\.eu\\\\-west\\\\-1\\\\.amazonaws\\\\.com\",\"s3\\\\-website\\\\.dualstack\\\\.eu\\\\-west\\\\-3\\\\.amazonaws\\\\.com\",\"s3\\\\-website\\\\.dualstack\\\\.il\\\\-central\\\\-1\\\\.amazonaws\\\\.com\",\"s3\\\\-website\\\\.dualstack\\\\.me\\\\-central\\\\-1\\\\.amazonaws\\\\.com\",\"s3\\\\-website\\\\.dualstack\\\\.sa\\\\-east\\\\-1\\\\.amazonaws\\\\.com\",\"s3\\\\-website\\\\.dualstack\\\\.us\\\\-east\\\\-1\\\\.amazonaws\\\\.com\",\"s3\\\\-website\\\\.dualstack\\\\.us\\\\-east\\\\-2\\\\.amazonaws\\\\.com\",\"s3\\\\-website\\\\.dualstack\\\\.us\\\\-gov\\\\-east\\\\-1\\\\.amazonaws\\\\.com\",\"s3\\\\-website\\\\.dualstack\\\\.us\\\\-gov\\\\-west\\\\-1\\\\.amazonaws\\\\.com\",\"s3\\\\-website\\\\.dualstack\\\\.us\\\\-west\\\\-1\\\\.amazonaws\\\\.com\",\"s3\\\\-website\\\\.dualstack\\\\.us\\\\-west\\\\-2\\\\.amazonaws\\\\.com\",\"s3\\\\-website\\\\.kr\\\\.object\\\\.fin\\\\-ncloudstorage\\\\.com\",\"s3\\\\-website\\\\.kr\\\\.object\\\\.gov\\\\-ncloudstorage\\\\.com\",\"s3\\\\-website\\\\.kr\\\\.object\\\\.ncloudstorage\\\\.com\",\"s3\\\\-website\\\\.krs\\\\.object\\\\.gov\\\\-ncloudstorage\\\\.com\",\"s3\\\\-website\\\\.sg\\\\.object\\\\.ncloudstorage\\\\.com\",\"s3\\\\-website\\\\.us\\\\.object\\\\.ncloudstorage\\\\.com\",\"s3\\\\.cn\\\\-north\\\\-1\\\\.amazonaws\\\\.com\\\\.cn\",\"s3\\\\.cn\\\\-northwest\\\\-1\\\\.amazonaws\\\\.com\\\\.cn\",\"s3\\\\.dualstack\\\\.af\\\\-south\\\\-1\\\\.amazonaws\\\\.com\",\"s3\\\\.dualstack\\\\.ap\\\\-east\\\\-1\\\\.amazonaws\\\\.com\",\"s3\\\\.dualstack\\\\.ap\\\\-northeast\\\\-1\\\\.amazonaws\\\\.com\",\"s3\\\\.dualstack\\\\.ap\\\\-northeast\\\\-2\\\\.amazonaws\\\\.com\",\"s3\\\\.dualstack\\\\.ap\\\\-northeast\\\\-3\\\\.amazonaws\\\\.com\",\"s3\\\\.dualstack\\\\.ap\\\\-south\\\\-1\\\\.amazonaws\\\\.com\",\"s3\\\\.dualstack\\\\.ap\\\\-south\\\\-2\\\\.amazonaws\\\\.com\",\"s3\\\\.dualstack\\\\.ap\\\\-southeast\\\\-1\\\\.amazonaws\\\\.com\",\"s3\\\\.dualstack\\\\.ap\\\\-southeast\\\\-2\\\\.amazonaws\\\\.com\",\"s3\\\\.dualstack\\\\.ap\\\\-southeast\\\\-3\\\\.amazonaws\\\\.com\",\"s3\\\\.dualstack\\\\.ap\\\\-southeast\\\\-4\\\\.amazonaws\\\\.com\",\"s3\\\\.dualstack\\\\.ap\\\\-southeast\\\\-5\\\\.amazonaws\\\\.com\",\"s3\\\\.dualstack\\\\.ca\\\\-central\\\\-1\\\\.amazonaws\\\\.com\",\"s3\\\\.dualstack\\\\.ca\\\\-west\\\\-1\\\\.amazonaws\\\\.com\",\"s3\\\\.dualstack\\\\.eu\\\\-central\\\\-1\\\\.amazonaws\\\\.com\",\"s3\\\\.dualstack\\\\.eu\\\\-central\\\\-2\\\\.amazonaws\\\\.com\",\"s3\\\\.dualstack\\\\.eu\\\\-north\\\\-1\\\\.amazonaws\\\\.com\",\"s3\\\\.dualstack\\\\.eu\\\\-south\\\\-1\\\\.amazonaws\\\\.com\",\"s3\\\\.dualstack\\\\.eu\\\\-south\\\\-2\\\\.amazonaws\\\\.com\",\"s3\\\\.dualstack\\\\.eu\\\\-west\\\\-1\\\\.amazonaws\\\\.com\",\"s3\\\\.dualstack\\\\.eu\\\\-west\\\\-2\\\\.amazonaws\\\\.com\",\"s3\\\\.dualstack\\\\.eu\\\\-west\\\\-3\\\\.amazonaws\\\\.com\",\"s3\\\\.dualstack\\\\.il\\\\-central\\\\-1\\\\.amazonaws\\\\.com\",\"s3\\\\.dualstack\\\\.me\\\\-central\\\\-1\\\\.amazonaws\\\\.com\",\"s3\\\\.dualstack\\\\.me\\\\-south\\\\-1\\\\.amazonaws\\\\.com\",\"s3\\\\.dualstack\\\\.sa\\\\-east\\\\-1\\\\.amazonaws\\\\.com\",\"s3\\\\.dualstack\\\\.us\\\\-east\\\\-1\\\\.amazonaws\\\\.com\",\"s3\\\\.dualstack\\\\.us\\\\-east\\\\-2\\\\.amazonaws\\\\.com\",\"s3\\\\.dualstack\\\\.us\\\\-gov\\\\-east\\\\-1\\\\.amazonaws\\\\.com\",\"s3\\\\.dualstack\\\\.us\\\\-gov\\\\-west\\\\-1\\\\.amazonaws\\\\.com\",\"s3\\\\.dualstack\\\\.us\\\\-west\\\\-1\\\\.amazonaws\\\\.com\",\"s3\\\\.dualstack\\\\.us\\\\-west\\\\-2\\\\.amazonaws\\\\.com\",\"sg\\\\.object\\\\.private\\\\.ncloudstorage\\\\.com\",\"studio\\\\.cn\\\\-north\\\\-1\\\\.sagemaker\\\\.com\\\\.cn\",\"studio\\\\.cn\\\\-northwest\\\\-1\\\\.sagemaker\\\\.com\\\\.cn\",\"transfer\\\\-webapp\\\\.eusc\\\\-de\\\\-east\\\\-1\\\\.on\\\\.amazonwebservices\\\\.eu\",\"vfs\\\\.cloud9\\\\.af\\\\-south\\\\-1\\\\.amazonaws\\\\.com\",\"vfs\\\\.cloud9\\\\.ap\\\\-east\\\\-1\\\\.amazonaws\\\\.com\",\"vfs\\\\.cloud9\\\\.ap\\\\-northeast\\\\-1\\\\.amazonaws\\\\.com\",\"vfs\\\\.cloud9\\\\.ap\\\\-northeast\\\\-2\\\\.amazonaws\\\\.com\",\"vfs\\\\.cloud9\\\\.ap\\\\-northeast\\\\-3\\\\.amazonaws\\\\.com\",\"vfs\\\\.cloud9\\\\.ap\\\\-south\\\\-1\\\\.amazonaws\\\\.com\",\"vfs\\\\.cloud9\\\\.ap\\\\-southeast\\\\-1\\\\.amazonaws\\\\.com\",\"vfs\\\\.cloud9\\\\.ap\\\\-southeast\\\\-2\\\\.amazonaws\\\\.com\",\"vfs\\\\.cloud9\\\\.ca\\\\-central\\\\-1\\\\.amazonaws\\\\.com\",\"vfs\\\\.cloud9\\\\.eu\\\\-central\\\\-1\\\\.amazonaws\\\\.com\",\"vfs\\\\.cloud9\\\\.eu\\\\-north\\\\-1\\\\.amazonaws\\\\.com\",\"vfs\\\\.cloud9\\\\.eu\\\\-south\\\\-1\\\\.amazonaws\\\\.com\",\"vfs\\\\.cloud9\\\\.eu\\\\-west\\\\-1\\\\.amazonaws\\\\.com\",\"vfs\\\\.cloud9\\\\.eu\\\\-west\\\\-2\\\\.amazonaws\\\\.com\",\"vfs\\\\.cloud9\\\\.eu\\\\-west\\\\-3\\\\.amazonaws\\\\.com\",\"vfs\\\\.cloud9\\\\.il\\\\-central\\\\-1\\\\.amazonaws\\\\.com\",\"vfs\\\\.cloud9\\\\.me\\\\-south\\\\-1\\\\.amazonaws\\\\.com\",\"vfs\\\\.cloud9\\\\.sa\\\\-east\\\\-1\\\\.amazonaws\\\\.com\",\"vfs\\\\.cloud9\\\\.us\\\\-east\\\\-1\\\\.amazonaws\\\\.com\",\"vfs\\\\.cloud9\\\\.us\\\\-east\\\\-2\\\\.amazonaws\\\\.com\",\"vfs\\\\.cloud9\\\\.us\\\\-west\\\\-1\\\\.amazonaws\\\\.com\",\"vfs\\\\.cloud9\\\\.us\\\\-west\\\\-2\\\\.amazonaws\\\\.com\",\"webview\\\\-assets\\\\.aws\\\\-cloud9\\\\.af\\\\-south\\\\-1\\\\.amazonaws\\\\.com\",\"webview\\\\-assets\\\\.aws\\\\-cloud9\\\\.ap\\\\-east\\\\-1\\\\.amazonaws\\\\.com\",\"webview\\\\-assets\\\\.aws\\\\-cloud9\\\\.ap\\\\-northeast\\\\-1\\\\.amazonaws\\\\.com\",\"webview\\\\-assets\\\\.aws\\\\-cloud9\\\\.ap\\\\-northeast\\\\-2\\\\.amazonaws\\\\.com\",\"webview\\\\-assets\\\\.aws\\\\-cloud9\\\\.ap\\\\-northeast\\\\-3\\\\.amazonaws\\\\.com\",\"webview\\\\-assets\\\\.aws\\\\-cloud9\\\\.ap\\\\-south\\\\-1\\\\.amazonaws\\\\.com\",\"webview\\\\-assets\\\\.aws\\\\-cloud9\\\\.ap\\\\-southeast\\\\-1\\\\.amazonaws\\\\.com\",\"webview\\\\-assets\\\\.aws\\\\-cloud9\\\\.ap\\\\-southeast\\\\-2\\\\.amazonaws\\\\.com\",\"webview\\\\-assets\\\\.aws\\\\-cloud9\\\\.ca\\\\-central\\\\-1\\\\.amazonaws\\\\.com\",\"webview\\\\-assets\\\\.aws\\\\-cloud9\\\\.eu\\\\-central\\\\-1\\\\.amazonaws\\\\.com\",\"webview\\\\-assets\\\\.aws\\\\-cloud9\\\\.eu\\\\-north\\\\-1\\\\.amazonaws\\\\.com\",\"webview\\\\-assets\\\\.aws\\\\-cloud9\\\\.eu\\\\-south\\\\-1\\\\.amazonaws\\\\.com\",\"webview\\\\-assets\\\\.aws\\\\-cloud9\\\\.eu\\\\-west\\\\-1\\\\.amazonaws\\\\.com\",\"webview\\\\-assets\\\\.aws\\\\-cloud9\\\\.eu\\\\-west\\\\-2\\\\.amazonaws\\\\.com\",\"webview\\\\-assets\\\\.aws\\\\-cloud9\\\\.eu\\\\-west\\\\-3\\\\.amazonaws\\\\.com\",\"webview\\\\-assets\\\\.aws\\\\-cloud9\\\\.il\\\\-central\\\\-1\\\\.amazonaws\\\\.com\",\"webview\\\\-assets\\\\.aws\\\\-cloud9\\\\.me\\\\-south\\\\-1\\\\.amazonaws\\\\.com\",\"webview\\\\-assets\\\\.aws\\\\-cloud9\\\\.sa\\\\-east\\\\-1\\\\.amazonaws\\\\.com\",\"webview\\\\-assets\\\\.aws\\\\-cloud9\\\\.us\\\\-east\\\\-1\\\\.amazonaws\\\\.com\",\"webview\\\\-assets\\\\.aws\\\\-cloud9\\\\.us\\\\-east\\\\-2\\\\.amazonaws\\\\.com\",\"webview\\\\-assets\\\\.aws\\\\-cloud9\\\\.us\\\\-west\\\\-1\\\\.amazonaws\\\\.com\",\"webview\\\\-assets\\\\.aws\\\\-cloud9\\\\.us\\\\-west\\\\-2\\\\.amazonaws\\\\.com\",\"webview\\\\-assets\\\\.cloud9\\\\.af\\\\-south\\\\-1\\\\.amazonaws\\\\.com\",\"webview\\\\-assets\\\\.cloud9\\\\.ap\\\\-east\\\\-1\\\\.amazonaws\\\\.com\",\"webview\\\\-assets\\\\.cloud9\\\\.ap\\\\-northeast\\\\-1\\\\.amazonaws\\\\.com\",\"webview\\\\-assets\\\\.cloud9\\\\.ap\\\\-northeast\\\\-2\\\\.amazonaws\\\\.com\",\"webview\\\\-assets\\\\.cloud9\\\\.ap\\\\-northeast\\\\-3\\\\.amazonaws\\\\.com\",\"webview\\\\-assets\\\\.cloud9\\\\.ap\\\\-south\\\\-1\\\\.amazonaws\\\\.com\",\"webview\\\\-assets\\\\.cloud9\\\\.ap\\\\-southeast\\\\-1\\\\.amazonaws\\\\.com\",\"webview\\\\-assets\\\\.cloud9\\\\.ap\\\\-southeast\\\\-2\\\\.amazonaws\\\\.com\",\"webview\\\\-assets\\\\.cloud9\\\\.ca\\\\-central\\\\-1\\\\.amazonaws\\\\.com\",\"webview\\\\-assets\\\\.cloud9\\\\.eu\\\\-central\\\\-1\\\\.amazonaws\\\\.com\",\"webview\\\\-assets\\\\.cloud9\\\\.eu\\\\-north\\\\-1\\\\.amazonaws\\\\.com\",\"webview\\\\-assets\\\\.cloud9\\\\.eu\\\\-south\\\\-1\\\\.amazonaws\\\\.com\",\"webview\\\\-assets\\\\.cloud9\\\\.eu\\\\-west\\\\-1\\\\.amazonaws\\\\.com\",\"webview\\\\-assets\\\\.cloud9\\\\.eu\\\\-west\\\\-2\\\\.amazonaws\\\\.com\",\"webview\\\\-assets\\\\.cloud9\\\\.eu\\\\-west\\\\-3\\\\.amazonaws\\\\.com\",\"webview\\\\-assets\\\\.cloud9\\\\.me\\\\-south\\\\-1\\\\.amazonaws\\\\.com\",\"webview\\\\-assets\\\\.cloud9\\\\.sa\\\\-east\\\\-1\\\\.amazonaws\\\\.com\",\"webview\\\\-assets\\\\.cloud9\\\\.us\\\\-east\\\\-1\\\\.amazonaws\\\\.com\",\"webview\\\\-assets\\\\.cloud9\\\\.us\\\\-east\\\\-2\\\\.amazonaws\\\\.com\",\"webview\\\\-assets\\\\.cloud9\\\\.us\\\\-west\\\\-1\\\\.amazonaws\\\\.com\",\"webview\\\\-assets\\\\.cloud9\\\\.us\\\\-west\\\\-2\\\\.amazonaws\\\\.com\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.aa\\\\.crm\\\\.dev\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.ab\\\\.crm\\\\.dev\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.ac\\\\.crm\\\\.dev\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.ad\\\\.crm\\\\.dev\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.ae\\\\.crm\\\\.dev\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.af\\\\.crm\\\\.dev\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.apps\\\\.grok\\\\.bot\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.at\\\\.playit\\\\.plus\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.at\\\\.ply\\\\.gg\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.azure\\\\.databricksapps\\\\.com\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.builder\\\\.code\\\\.com\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.c\\\\.ts\\\\.net\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.ci\\\\.crm\\\\.dev\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.cloud\\\\.int\\\\.apple\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.cloud\\\\.metacentrum\\\\.cz\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.clusters\\\\.rdpa\\\\.co\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.compute\\\\-1\\\\.amazonaws\\\\.com\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.compute\\\\.amazonaws\\\\.com\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.compute\\\\.herokuapp\\\\.com\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.d\\\\.crm\\\\.dev\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.dev\\\\-builder\\\\.code\\\\.com\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.dev\\\\.adobeaemcloud\\\\.com\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.elb\\\\.amazonaws\\\\.com\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.ex\\\\.futurecms\\\\.at\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.ex\\\\.ortsinfo\\\\.at\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.experiments\\\\.sagemaker\\\\.aws\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.hosting\\\\.myjino\\\\.ru\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.hosting\\\\.ovh\\\\.net\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.in\\\\.futurecms\\\\.at\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.kunden\\\\.ortsinfo\\\\.at\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.landing\\\\.myjino\\\\.ru\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.mtls\\\\.run\\\\.app\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.nodebalancer\\\\.linode\\\\.com\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.oci\\\\.customer\\\\-oci\\\\.com\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.ocp\\\\.customer\\\\-oci\\\\.com\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.ocs\\\\.customer\\\\-oci\\\\.com\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.p\\\\.azurewebsites\\\\.net\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.pa\\\\.crm\\\\.dev\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.pages\\\\.grok\\\\.bot\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.pb\\\\.crm\\\\.dev\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.pc\\\\.crm\\\\.dev\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.pd\\\\.crm\\\\.dev\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.pe\\\\.crm\\\\.dev\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.pf\\\\.crm\\\\.dev\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.private\\\\.repost\\\\.aws\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.privatelink\\\\.snowflake\\\\.app\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.r\\\\.appspot\\\\.com\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.raw\\\\.icp0\\\\.io\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.raw\\\\.icp1\\\\.io\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.s\\\\.brave\\\\.app\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.s\\\\.brave\\\\.dev\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.s\\\\.brave\\\\.io\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.services\\\\.clever\\\\-cloud\\\\.com\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.shared\\\\.atlassian\\\\-3p\\\\-us\\\\-gov\\\\-mod\\\\.com\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.shared\\\\.atlassian\\\\-3p\\\\.com\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.shared\\\\.atlassian\\\\-isolated\\\\-3p\\\\.com\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.spectrum\\\\.myjino\\\\.ru\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.srvrless\\\\.rdpa\\\\.co\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.stg\\\\-builder\\\\.code\\\\.com\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.svc\\\\.firenet\\\\.ch\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.sys\\\\.qcx\\\\.io\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.teams\\\\.replit\\\\.dev\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.user\\\\.localcert\\\\.dev\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.vps\\\\.myjino\\\\.ru\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.w\\\\.crm\\\\.dev\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.wa\\\\.crm\\\\.dev\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.wb\\\\.crm\\\\.dev\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.wc\\\\.crm\\\\.dev\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.wd\\\\.crm\\\\.dev\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.we\\\\.crm\\\\.dev\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.webpaas\\\\.ovh\\\\.net\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.wf\\\\.crm\\\\.dev\",\"a\\\\.prod\\\\.fastly\\\\.net\",\"a\\\\.ssl\\\\.fastly\\\\.net\",\"alp1\\\\.ae\\\\.flow\\\\.ch\",\"analytics\\\\-gateway\\\\.ap\\\\-northeast\\\\-1\\\\.amazonaws\\\\.com\",\"analytics\\\\-gateway\\\\.ap\\\\-northeast\\\\-2\\\\.amazonaws\\\\.com\",\"analytics\\\\-gateway\\\\.ap\\\\-south\\\\-1\\\\.amazonaws\\\\.com\",\"analytics\\\\-gateway\\\\.ap\\\\-southeast\\\\-1\\\\.amazonaws\\\\.com\",\"analytics\\\\-gateway\\\\.ap\\\\-southeast\\\\-2\\\\.amazonaws\\\\.com\",\"analytics\\\\-gateway\\\\.eu\\\\-central\\\\-1\\\\.amazonaws\\\\.com\",\"analytics\\\\-gateway\\\\.eu\\\\-west\\\\-1\\\\.amazonaws\\\\.com\",\"analytics\\\\-gateway\\\\.us\\\\-east\\\\-1\\\\.amazonaws\\\\.com\",\"analytics\\\\-gateway\\\\.us\\\\-east\\\\-2\\\\.amazonaws\\\\.com\",\"analytics\\\\-gateway\\\\.us\\\\-west\\\\-2\\\\.amazonaws\\\\.com\",\"app\\\\.os\\\\.fedoraproject\\\\.org\",\"apps\\\\.aos\\\\.quanticxusercontent\\\\.com\",\"atl\\\\.jelastic\\\\.vps\\\\-host\\\\.net\",\"auth\\\\-fips\\\\.us\\\\-east\\\\-1\\\\.amazoncognito\\\\.com\",\"auth\\\\-fips\\\\.us\\\\-east\\\\-2\\\\.amazoncognito\\\\.com\",\"auth\\\\-fips\\\\.us\\\\-gov\\\\-east\\\\-1\\\\.amazoncognito\\\\.com\",\"auth\\\\-fips\\\\.us\\\\-gov\\\\-west\\\\-1\\\\.amazoncognito\\\\.com\",\"auth\\\\-fips\\\\.us\\\\-west\\\\-1\\\\.amazoncognito\\\\.com\",\"auth\\\\-fips\\\\.us\\\\-west\\\\-2\\\\.amazoncognito\\\\.com\",\"auth\\\\.af\\\\-south\\\\-1\\\\.amazoncognito\\\\.com\",\"auth\\\\.ap\\\\-east\\\\-1\\\\.amazoncognito\\\\.com\",\"auth\\\\.ap\\\\-east\\\\-2\\\\.amazoncognito\\\\.com\",\"auth\\\\.ap\\\\-northeast\\\\-1\\\\.amazoncognito\\\\.com\",\"auth\\\\.ap\\\\-northeast\\\\-2\\\\.amazoncognito\\\\.com\",\"auth\\\\.ap\\\\-northeast\\\\-3\\\\.amazoncognito\\\\.com\",\"auth\\\\.ap\\\\-south\\\\-1\\\\.amazoncognito\\\\.com\",\"auth\\\\.ap\\\\-south\\\\-2\\\\.amazoncognito\\\\.com\",\"auth\\\\.ap\\\\-southeast\\\\-1\\\\.amazoncognito\\\\.com\",\"auth\\\\.ap\\\\-southeast\\\\-2\\\\.amazoncognito\\\\.com\",\"auth\\\\.ap\\\\-southeast\\\\-3\\\\.amazoncognito\\\\.com\",\"auth\\\\.ap\\\\-southeast\\\\-4\\\\.amazoncognito\\\\.com\",\"auth\\\\.ap\\\\-southeast\\\\-5\\\\.amazoncognito\\\\.com\",\"auth\\\\.ap\\\\-southeast\\\\-6\\\\.amazoncognito\\\\.com\",\"auth\\\\.ap\\\\-southeast\\\\-7\\\\.amazoncognito\\\\.com\",\"auth\\\\.ca\\\\-central\\\\-1\\\\.amazoncognito\\\\.com\",\"auth\\\\.ca\\\\-west\\\\-1\\\\.amazoncognito\\\\.com\",\"auth\\\\.eu\\\\-central\\\\-1\\\\.amazoncognito\\\\.com\",\"auth\\\\.eu\\\\-central\\\\-2\\\\.amazoncognito\\\\.com\",\"auth\\\\.eu\\\\-north\\\\-1\\\\.amazoncognito\\\\.com\",\"auth\\\\.eu\\\\-south\\\\-1\\\\.amazoncognito\\\\.com\",\"auth\\\\.eu\\\\-south\\\\-2\\\\.amazoncognito\\\\.com\",\"auth\\\\.eu\\\\-west\\\\-1\\\\.amazoncognito\\\\.com\",\"auth\\\\.eu\\\\-west\\\\-2\\\\.amazoncognito\\\\.com\",\"auth\\\\.eu\\\\-west\\\\-3\\\\.amazoncognito\\\\.com\",\"auth\\\\.il\\\\-central\\\\-1\\\\.amazoncognito\\\\.com\",\"auth\\\\.me\\\\-central\\\\-1\\\\.amazoncognito\\\\.com\",\"auth\\\\.me\\\\-south\\\\-1\\\\.amazoncognito\\\\.com\",\"auth\\\\.mx\\\\-central\\\\-1\\\\.amazoncognito\\\\.com\",\"auth\\\\.sa\\\\-east\\\\-1\\\\.amazoncognito\\\\.com\",\"auth\\\\.us\\\\-east\\\\-1\\\\.amazoncognito\\\\.com\",\"auth\\\\.us\\\\-east\\\\-2\\\\.amazoncognito\\\\.com\",\"auth\\\\.us\\\\-west\\\\-1\\\\.amazoncognito\\\\.com\",\"auth\\\\.us\\\\-west\\\\-2\\\\.amazoncognito\\\\.com\",\"b\\\\.ssl\\\\.fastly\\\\.net\",\"blob\\\\.core\\\\.usgovcloudapi\\\\.net\",\"blob\\\\.core\\\\.windows\\\\.net\",\"cdn\\\\.prod\\\\.atlassian\\\\-dev\\\\.net\",\"chtr\\\\.k12\\\\.ma\\\\.us\",\"cockpit\\\\.fr\\\\-par\\\\.scw\\\\.cloud\",\"cockpit\\\\.nl\\\\-ams\\\\.scw\\\\.cloud\",\"cockpit\\\\.pl\\\\-waw\\\\.scw\\\\.cloud\",\"cust\\\\.dev\\\\.thingdust\\\\.io\",\"cust\\\\.disrec\\\\.thingdust\\\\.io\",\"cust\\\\.prod\\\\.thingdust\\\\.io\",\"cust\\\\.retrosnub\\\\.co\\\\.uk\",\"cust\\\\.testing\\\\.thingdust\\\\.io\",\"ddl\\\\.fr\\\\-par\\\\.scw\\\\.cloud\",\"ddl\\\\.nl\\\\-ams\\\\.scw\\\\.cloud\",\"ddl\\\\.pl\\\\-waw\\\\.scw\\\\.cloud\",\"de\\\\.object\\\\.ncloudstorage\\\\.com\",\"dtwh\\\\.fr\\\\-par\\\\.scw\\\\.cloud\",\"dtwh\\\\.nl\\\\-ams\\\\.scw\\\\.cloud\",\"dtwh\\\\.pl\\\\-waw\\\\.scw\\\\.cloud\",\"emrappui\\\\-prod\\\\.af\\\\-south\\\\-1\\\\.amazonaws\\\\.com\",\"emrappui\\\\-prod\\\\.ap\\\\-east\\\\-1\\\\.amazonaws\\\\.com\",\"emrappui\\\\-prod\\\\.ap\\\\-northeast\\\\-1\\\\.amazonaws\\\\.com\",\"emrappui\\\\-prod\\\\.ap\\\\-northeast\\\\-2\\\\.amazonaws\\\\.com\",\"emrappui\\\\-prod\\\\.ap\\\\-northeast\\\\-3\\\\.amazonaws\\\\.com\",\"emrappui\\\\-prod\\\\.ap\\\\-south\\\\-1\\\\.amazonaws\\\\.com\",\"emrappui\\\\-prod\\\\.ap\\\\-south\\\\-2\\\\.amazonaws\\\\.com\",\"emrappui\\\\-prod\\\\.ap\\\\-southeast\\\\-1\\\\.amazonaws\\\\.com\",\"emrappui\\\\-prod\\\\.ap\\\\-southeast\\\\-2\\\\.amazonaws\\\\.com\",\"emrappui\\\\-prod\\\\.ap\\\\-southeast\\\\-3\\\\.amazonaws\\\\.com\",\"emrappui\\\\-prod\\\\.ap\\\\-southeast\\\\-4\\\\.amazonaws\\\\.com\",\"emrappui\\\\-prod\\\\.ca\\\\-central\\\\-1\\\\.amazonaws\\\\.com\",\"emrappui\\\\-prod\\\\.ca\\\\-west\\\\-1\\\\.amazonaws\\\\.com\",\"emrappui\\\\-prod\\\\.eu\\\\-central\\\\-1\\\\.amazonaws\\\\.com\",\"emrappui\\\\-prod\\\\.eu\\\\-central\\\\-2\\\\.amazonaws\\\\.com\",\"emrappui\\\\-prod\\\\.eu\\\\-north\\\\-1\\\\.amazonaws\\\\.com\",\"emrappui\\\\-prod\\\\.eu\\\\-south\\\\-1\\\\.amazonaws\\\\.com\",\"emrappui\\\\-prod\\\\.eu\\\\-south\\\\-2\\\\.amazonaws\\\\.com\",\"emrappui\\\\-prod\\\\.eu\\\\-west\\\\-1\\\\.amazonaws\\\\.com\",\"emrappui\\\\-prod\\\\.eu\\\\-west\\\\-2\\\\.amazonaws\\\\.com\",\"emrappui\\\\-prod\\\\.eu\\\\-west\\\\-3\\\\.amazonaws\\\\.com\",\"emrappui\\\\-prod\\\\.il\\\\-central\\\\-1\\\\.amazonaws\\\\.com\",\"emrappui\\\\-prod\\\\.me\\\\-central\\\\-1\\\\.amazonaws\\\\.com\",\"emrappui\\\\-prod\\\\.me\\\\-south\\\\-1\\\\.amazonaws\\\\.com\",\"emrappui\\\\-prod\\\\.sa\\\\-east\\\\-1\\\\.amazonaws\\\\.com\",\"emrappui\\\\-prod\\\\.us\\\\-east\\\\-1\\\\.amazonaws\\\\.com\",\"emrappui\\\\-prod\\\\.us\\\\-east\\\\-2\\\\.amazonaws\\\\.com\",\"emrappui\\\\-prod\\\\.us\\\\-gov\\\\-east\\\\-1\\\\.amazonaws\\\\.com\",\"emrappui\\\\-prod\\\\.us\\\\-gov\\\\-west\\\\-1\\\\.amazonaws\\\\.com\",\"emrappui\\\\-prod\\\\.us\\\\-west\\\\-1\\\\.amazonaws\\\\.com\",\"emrappui\\\\-prod\\\\.us\\\\-west\\\\-2\\\\.amazonaws\\\\.com\",\"emrnotebooks\\\\-prod\\\\.af\\\\-south\\\\-1\\\\.amazonaws\\\\.com\",\"emrnotebooks\\\\-prod\\\\.ap\\\\-east\\\\-1\\\\.amazonaws\\\\.com\",\"emrnotebooks\\\\-prod\\\\.ap\\\\-northeast\\\\-1\\\\.amazonaws\\\\.com\",\"emrnotebooks\\\\-prod\\\\.ap\\\\-northeast\\\\-2\\\\.amazonaws\\\\.com\",\"emrnotebooks\\\\-prod\\\\.ap\\\\-northeast\\\\-3\\\\.amazonaws\\\\.com\",\"emrnotebooks\\\\-prod\\\\.ap\\\\-south\\\\-1\\\\.amazonaws\\\\.com\",\"emrnotebooks\\\\-prod\\\\.ap\\\\-south\\\\-2\\\\.amazonaws\\\\.com\",\"emrnotebooks\\\\-prod\\\\.ap\\\\-southeast\\\\-1\\\\.amazonaws\\\\.com\",\"emrnotebooks\\\\-prod\\\\.ap\\\\-southeast\\\\-2\\\\.amazonaws\\\\.com\",\"emrnotebooks\\\\-prod\\\\.ap\\\\-southeast\\\\-3\\\\.amazonaws\\\\.com\",\"emrnotebooks\\\\-prod\\\\.ap\\\\-southeast\\\\-4\\\\.amazonaws\\\\.com\",\"emrnotebooks\\\\-prod\\\\.ca\\\\-central\\\\-1\\\\.amazonaws\\\\.com\",\"emrnotebooks\\\\-prod\\\\.ca\\\\-west\\\\-1\\\\.amazonaws\\\\.com\",\"emrnotebooks\\\\-prod\\\\.eu\\\\-central\\\\-1\\\\.amazonaws\\\\.com\",\"emrnotebooks\\\\-prod\\\\.eu\\\\-central\\\\-2\\\\.amazonaws\\\\.com\",\"emrnotebooks\\\\-prod\\\\.eu\\\\-north\\\\-1\\\\.amazonaws\\\\.com\",\"emrnotebooks\\\\-prod\\\\.eu\\\\-south\\\\-1\\\\.amazonaws\\\\.com\",\"emrnotebooks\\\\-prod\\\\.eu\\\\-south\\\\-2\\\\.amazonaws\\\\.com\",\"emrnotebooks\\\\-prod\\\\.eu\\\\-west\\\\-1\\\\.amazonaws\\\\.com\",\"emrnotebooks\\\\-prod\\\\.eu\\\\-west\\\\-2\\\\.amazonaws\\\\.com\",\"emrnotebooks\\\\-prod\\\\.eu\\\\-west\\\\-3\\\\.amazonaws\\\\.com\",\"emrnotebooks\\\\-prod\\\\.il\\\\-central\\\\-1\\\\.amazonaws\\\\.com\",\"emrnotebooks\\\\-prod\\\\.me\\\\-central\\\\-1\\\\.amazonaws\\\\.com\",\"emrnotebooks\\\\-prod\\\\.me\\\\-south\\\\-1\\\\.amazonaws\\\\.com\",\"emrnotebooks\\\\-prod\\\\.sa\\\\-east\\\\-1\\\\.amazonaws\\\\.com\",\"emrnotebooks\\\\-prod\\\\.us\\\\-east\\\\-1\\\\.amazonaws\\\\.com\",\"emrnotebooks\\\\-prod\\\\.us\\\\-east\\\\-2\\\\.amazonaws\\\\.com\",\"emrnotebooks\\\\-prod\\\\.us\\\\-gov\\\\-east\\\\-1\\\\.amazonaws\\\\.com\",\"emrnotebooks\\\\-prod\\\\.us\\\\-gov\\\\-west\\\\-1\\\\.amazonaws\\\\.com\",\"emrnotebooks\\\\-prod\\\\.us\\\\-west\\\\-1\\\\.amazonaws\\\\.com\",\"emrnotebooks\\\\-prod\\\\.us\\\\-west\\\\-2\\\\.amazonaws\\\\.com\",\"emrstudio\\\\-prod\\\\.af\\\\-south\\\\-1\\\\.amazonaws\\\\.com\",\"emrstudio\\\\-prod\\\\.ap\\\\-east\\\\-1\\\\.amazonaws\\\\.com\",\"emrstudio\\\\-prod\\\\.ap\\\\-northeast\\\\-1\\\\.amazonaws\\\\.com\",\"emrstudio\\\\-prod\\\\.ap\\\\-northeast\\\\-2\\\\.amazonaws\\\\.com\",\"emrstudio\\\\-prod\\\\.ap\\\\-northeast\\\\-3\\\\.amazonaws\\\\.com\",\"emrstudio\\\\-prod\\\\.ap\\\\-south\\\\-1\\\\.amazonaws\\\\.com\",\"emrstudio\\\\-prod\\\\.ap\\\\-south\\\\-2\\\\.amazonaws\\\\.com\",\"emrstudio\\\\-prod\\\\.ap\\\\-southeast\\\\-1\\\\.amazonaws\\\\.com\",\"emrstudio\\\\-prod\\\\.ap\\\\-southeast\\\\-2\\\\.amazonaws\\\\.com\",\"emrstudio\\\\-prod\\\\.ap\\\\-southeast\\\\-3\\\\.amazonaws\\\\.com\",\"emrstudio\\\\-prod\\\\.ap\\\\-southeast\\\\-4\\\\.amazonaws\\\\.com\",\"emrstudio\\\\-prod\\\\.ca\\\\-central\\\\-1\\\\.amazonaws\\\\.com\",\"emrstudio\\\\-prod\\\\.ca\\\\-west\\\\-1\\\\.amazonaws\\\\.com\",\"emrstudio\\\\-prod\\\\.eu\\\\-central\\\\-1\\\\.amazonaws\\\\.com\",\"emrstudio\\\\-prod\\\\.eu\\\\-central\\\\-2\\\\.amazonaws\\\\.com\",\"emrstudio\\\\-prod\\\\.eu\\\\-north\\\\-1\\\\.amazonaws\\\\.com\",\"emrstudio\\\\-prod\\\\.eu\\\\-south\\\\-1\\\\.amazonaws\\\\.com\",\"emrstudio\\\\-prod\\\\.eu\\\\-south\\\\-2\\\\.amazonaws\\\\.com\",\"emrstudio\\\\-prod\\\\.eu\\\\-west\\\\-1\\\\.amazonaws\\\\.com\",\"emrstudio\\\\-prod\\\\.eu\\\\-west\\\\-2\\\\.amazonaws\\\\.com\",\"emrstudio\\\\-prod\\\\.eu\\\\-west\\\\-3\\\\.amazonaws\\\\.com\",\"emrstudio\\\\-prod\\\\.il\\\\-central\\\\-1\\\\.amazonaws\\\\.com\",\"emrstudio\\\\-prod\\\\.me\\\\-central\\\\-1\\\\.amazonaws\\\\.com\",\"emrstudio\\\\-prod\\\\.me\\\\-south\\\\-1\\\\.amazonaws\\\\.com\",\"emrstudio\\\\-prod\\\\.sa\\\\-east\\\\-1\\\\.amazonaws\\\\.com\",\"emrstudio\\\\-prod\\\\.us\\\\-east\\\\-1\\\\.amazonaws\\\\.com\",\"emrstudio\\\\-prod\\\\.us\\\\-east\\\\-2\\\\.amazonaws\\\\.com\",\"emrstudio\\\\-prod\\\\.us\\\\-gov\\\\-east\\\\-1\\\\.amazonaws\\\\.com\",\"emrstudio\\\\-prod\\\\.us\\\\-gov\\\\-west\\\\-1\\\\.amazonaws\\\\.com\",\"emrstudio\\\\-prod\\\\.us\\\\-west\\\\-1\\\\.amazonaws\\\\.com\",\"emrstudio\\\\-prod\\\\.us\\\\-west\\\\-2\\\\.amazonaws\\\\.com\",\"execute\\\\-api\\\\.af\\\\-south\\\\-1\\\\.amazonaws\\\\.com\",\"execute\\\\-api\\\\.ap\\\\-east\\\\-1\\\\.amazonaws\\\\.com\",\"execute\\\\-api\\\\.ap\\\\-northeast\\\\-1\\\\.amazonaws\\\\.com\",\"execute\\\\-api\\\\.ap\\\\-northeast\\\\-2\\\\.amazonaws\\\\.com\",\"execute\\\\-api\\\\.ap\\\\-northeast\\\\-3\\\\.amazonaws\\\\.com\",\"execute\\\\-api\\\\.ap\\\\-south\\\\-1\\\\.amazonaws\\\\.com\",\"execute\\\\-api\\\\.ap\\\\-south\\\\-2\\\\.amazonaws\\\\.com\",\"execute\\\\-api\\\\.ap\\\\-southeast\\\\-1\\\\.amazonaws\\\\.com\",\"execute\\\\-api\\\\.ap\\\\-southeast\\\\-2\\\\.amazonaws\\\\.com\",\"execute\\\\-api\\\\.ap\\\\-southeast\\\\-3\\\\.amazonaws\\\\.com\",\"execute\\\\-api\\\\.ap\\\\-southeast\\\\-4\\\\.amazonaws\\\\.com\",\"execute\\\\-api\\\\.ap\\\\-southeast\\\\-5\\\\.amazonaws\\\\.com\",\"execute\\\\-api\\\\.ca\\\\-central\\\\-1\\\\.amazonaws\\\\.com\",\"execute\\\\-api\\\\.ca\\\\-west\\\\-1\\\\.amazonaws\\\\.com\",\"execute\\\\-api\\\\.eu\\\\-central\\\\-1\\\\.amazonaws\\\\.com\",\"execute\\\\-api\\\\.eu\\\\-central\\\\-2\\\\.amazonaws\\\\.com\",\"execute\\\\-api\\\\.eu\\\\-north\\\\-1\\\\.amazonaws\\\\.com\",\"execute\\\\-api\\\\.eu\\\\-south\\\\-1\\\\.amazonaws\\\\.com\",\"execute\\\\-api\\\\.eu\\\\-south\\\\-2\\\\.amazonaws\\\\.com\",\"execute\\\\-api\\\\.eu\\\\-west\\\\-1\\\\.amazonaws\\\\.com\",\"execute\\\\-api\\\\.eu\\\\-west\\\\-2\\\\.amazonaws\\\\.com\",\"execute\\\\-api\\\\.eu\\\\-west\\\\-3\\\\.amazonaws\\\\.com\",\"execute\\\\-api\\\\.il\\\\-central\\\\-1\\\\.amazonaws\\\\.com\",\"execute\\\\-api\\\\.me\\\\-central\\\\-1\\\\.amazonaws\\\\.com\",\"execute\\\\-api\\\\.me\\\\-south\\\\-1\\\\.amazonaws\\\\.com\",\"execute\\\\-api\\\\.sa\\\\-east\\\\-1\\\\.amazonaws\\\\.com\",\"execute\\\\-api\\\\.us\\\\-east\\\\-1\\\\.amazonaws\\\\.com\",\"execute\\\\-api\\\\.us\\\\-east\\\\-2\\\\.amazonaws\\\\.com\",\"execute\\\\-api\\\\.us\\\\-gov\\\\-east\\\\-1\\\\.amazonaws\\\\.com\",\"execute\\\\-api\\\\.us\\\\-gov\\\\-west\\\\-1\\\\.amazonaws\\\\.com\",\"execute\\\\-api\\\\.us\\\\-west\\\\-1\\\\.amazonaws\\\\.com\",\"execute\\\\-api\\\\.us\\\\-west\\\\-2\\\\.amazonaws\\\\.com\",\"file\\\\.core\\\\.usgovcloudapi\\\\.net\",\"file\\\\.core\\\\.windows\\\\.net\",\"flt\\\\.cloud\\\\.muni\\\\.cz\",\"fnc\\\\.fr\\\\-par\\\\.scw\\\\.cloud\",\"fr\\\\-1\\\\.paas\\\\.massivegrid\\\\.net\",\"fr\\\\-par\\\\-1\\\\.baremetal\\\\.scw\\\\.cloud\",\"fr\\\\-par\\\\-2\\\\.baremetal\\\\.scw\\\\.cloud\",\"global\\\\.prod\\\\.fastly\\\\.net\",\"global\\\\.ssl\\\\.fastly\\\\.net\",\"ifr\\\\.fr\\\\-par\\\\.scw\\\\.cloud\",\"ifr\\\\.nl\\\\-ams\\\\.scw\\\\.cloud\",\"ifr\\\\.pl\\\\-waw\\\\.scw\\\\.cloud\",\"io\\\\.noc\\\\.ruhr\\\\-uni\\\\-bochum\\\\.de\",\"j\\\\.layershift\\\\.co\\\\.uk\",\"j\\\\.scaleforce\\\\.com\\\\.cy\",\"jp\\\\.object\\\\.ncpstorage\\\\.com\",\"k8s\\\\.fr\\\\-par\\\\.scw\\\\.cloud\",\"k8s\\\\.nl\\\\-ams\\\\.scw\\\\.cloud\",\"k8s\\\\.pl\\\\-waw\\\\.scw\\\\.cloud\",\"kafk\\\\.fr\\\\-par\\\\.scw\\\\.cloud\",\"kafk\\\\.nl\\\\-ams\\\\.scw\\\\.cloud\",\"kafk\\\\.pl\\\\-waw\\\\.scw\\\\.cloud\",\"kr\\\\-naver\\\\-dev\\\\.website\\\\.ncloudstorage\\\\.com\",\"kr\\\\-naver\\\\.website\\\\.ncloudstorage\\\\.com\",\"kr\\\\.object\\\\.fin\\\\-ncloudstorage\\\\.com\",\"kr\\\\.object\\\\.gov\\\\-ncloudstorage\\\\.com\",\"kr\\\\.object\\\\.ncloudstorage\\\\.com\",\"kr\\\\.object\\\\.ncpstorage\\\\.com\",\"kr\\\\.objectstorage\\\\.ncloud\\\\.com\",\"kr\\\\.website\\\\.ncloudstorage\\\\.com\",\"krs\\\\.object\\\\.gov\\\\-ncloudstorage\\\\.com\",\"labeling\\\\.ap\\\\-northeast\\\\-1\\\\.sagemaker\\\\.aws\",\"labeling\\\\.ap\\\\-northeast\\\\-2\\\\.sagemaker\\\\.aws\",\"labeling\\\\.ap\\\\-south\\\\-1\\\\.sagemaker\\\\.aws\",\"labeling\\\\.ap\\\\-southeast\\\\-1\\\\.sagemaker\\\\.aws\",\"labeling\\\\.ap\\\\-southeast\\\\-2\\\\.sagemaker\\\\.aws\",\"labeling\\\\.ca\\\\-central\\\\-1\\\\.sagemaker\\\\.aws\",\"labeling\\\\.eu\\\\-central\\\\-1\\\\.sagemaker\\\\.aws\",\"labeling\\\\.eu\\\\-west\\\\-1\\\\.sagemaker\\\\.aws\",\"labeling\\\\.eu\\\\-west\\\\-2\\\\.sagemaker\\\\.aws\",\"labeling\\\\.us\\\\-east\\\\-1\\\\.sagemaker\\\\.aws\",\"labeling\\\\.us\\\\-east\\\\-2\\\\.sagemaker\\\\.aws\",\"labeling\\\\.us\\\\-west\\\\-2\\\\.sagemaker\\\\.aws\",\"lambda\\\\-url\\\\.af\\\\-south\\\\-1\\\\.on\\\\.aws\",\"lambda\\\\-url\\\\.ap\\\\-east\\\\-1\\\\.on\\\\.aws\",\"lambda\\\\-url\\\\.ap\\\\-northeast\\\\-1\\\\.on\\\\.aws\",\"lambda\\\\-url\\\\.ap\\\\-northeast\\\\-2\\\\.on\\\\.aws\",\"lambda\\\\-url\\\\.ap\\\\-northeast\\\\-3\\\\.on\\\\.aws\",\"lambda\\\\-url\\\\.ap\\\\-south\\\\-1\\\\.on\\\\.aws\",\"lambda\\\\-url\\\\.ap\\\\-southeast\\\\-1\\\\.on\\\\.aws\",\"lambda\\\\-url\\\\.ap\\\\-southeast\\\\-2\\\\.on\\\\.aws\",\"lambda\\\\-url\\\\.ap\\\\-southeast\\\\-3\\\\.on\\\\.aws\",\"lambda\\\\-url\\\\.ca\\\\-central\\\\-1\\\\.on\\\\.aws\",\"lambda\\\\-url\\\\.eu\\\\-central\\\\-1\\\\.on\\\\.aws\",\"lambda\\\\-url\\\\.eu\\\\-north\\\\-1\\\\.on\\\\.aws\",\"lambda\\\\-url\\\\.eu\\\\-south\\\\-1\\\\.on\\\\.aws\",\"lambda\\\\-url\\\\.eu\\\\-west\\\\-1\\\\.on\\\\.aws\",\"lambda\\\\-url\\\\.eu\\\\-west\\\\-2\\\\.on\\\\.aws\",\"lambda\\\\-url\\\\.eu\\\\-west\\\\-3\\\\.on\\\\.aws\",\"lambda\\\\-url\\\\.me\\\\-south\\\\-1\\\\.on\\\\.aws\",\"lambda\\\\-url\\\\.sa\\\\-east\\\\-1\\\\.on\\\\.aws\",\"lambda\\\\-url\\\\.us\\\\-east\\\\-1\\\\.on\\\\.aws\",\"lambda\\\\-url\\\\.us\\\\-east\\\\-2\\\\.on\\\\.aws\",\"lambda\\\\-url\\\\.us\\\\-west\\\\-1\\\\.on\\\\.aws\",\"lambda\\\\-url\\\\.us\\\\-west\\\\-2\\\\.on\\\\.aws\",\"lb\\\\.ru\\\\-msk\\\\.k2\\\\.cloud\",\"lb\\\\.ru\\\\-spb\\\\.k2\\\\.cloud\",\"lon\\\\-1\\\\.paas\\\\.massivegrid\\\\.net\",\"lon\\\\-2\\\\.paas\\\\.massivegrid\\\\.net\",\"mel\\\\.cloudlets\\\\.com\\\\.au\",\"mgdb\\\\.fr\\\\-par\\\\.scw\\\\.cloud\",\"mgdb\\\\.nl\\\\-ams\\\\.scw\\\\.cloud\",\"mgdb\\\\.pl\\\\-waw\\\\.scw\\\\.cloud\",\"njs\\\\.jelastic\\\\.vps\\\\-host\\\\.net\",\"nl\\\\-ams\\\\-1\\\\.baremetal\\\\.scw\\\\.cloud\",\"notebook\\\\-fips\\\\.ca\\\\-central\\\\-1\\\\.sagemaker\\\\.aws\",\"notebook\\\\-fips\\\\.ca\\\\-west\\\\-1\\\\.sagemaker\\\\.aws\",\"notebook\\\\-fips\\\\.us\\\\-east\\\\-1\\\\.sagemaker\\\\.aws\",\"notebook\\\\-fips\\\\.us\\\\-east\\\\-2\\\\.sagemaker\\\\.aws\",\"notebook\\\\-fips\\\\.us\\\\-gov\\\\-east\\\\-1\\\\.sagemaker\\\\.aws\",\"notebook\\\\-fips\\\\.us\\\\-gov\\\\-west\\\\-1\\\\.sagemaker\\\\.aws\",\"notebook\\\\-fips\\\\.us\\\\-west\\\\-1\\\\.sagemaker\\\\.aws\",\"notebook\\\\-fips\\\\.us\\\\-west\\\\-2\\\\.sagemaker\\\\.aws\",\"notebook\\\\.af\\\\-south\\\\-1\\\\.sagemaker\\\\.aws\",\"notebook\\\\.ap\\\\-east\\\\-1\\\\.sagemaker\\\\.aws\",\"notebook\\\\.ap\\\\-northeast\\\\-1\\\\.sagemaker\\\\.aws\",\"notebook\\\\.ap\\\\-northeast\\\\-2\\\\.sagemaker\\\\.aws\",\"notebook\\\\.ap\\\\-northeast\\\\-3\\\\.sagemaker\\\\.aws\",\"notebook\\\\.ap\\\\-south\\\\-1\\\\.sagemaker\\\\.aws\",\"notebook\\\\.ap\\\\-south\\\\-2\\\\.sagemaker\\\\.aws\",\"notebook\\\\.ap\\\\-southeast\\\\-1\\\\.sagemaker\\\\.aws\",\"notebook\\\\.ap\\\\-southeast\\\\-2\\\\.sagemaker\\\\.aws\",\"notebook\\\\.ap\\\\-southeast\\\\-3\\\\.sagemaker\\\\.aws\",\"notebook\\\\.ap\\\\-southeast\\\\-4\\\\.sagemaker\\\\.aws\",\"notebook\\\\.ca\\\\-central\\\\-1\\\\.sagemaker\\\\.aws\",\"notebook\\\\.ca\\\\-west\\\\-1\\\\.sagemaker\\\\.aws\",\"notebook\\\\.eu\\\\-central\\\\-1\\\\.sagemaker\\\\.aws\",\"notebook\\\\.eu\\\\-central\\\\-2\\\\.sagemaker\\\\.aws\",\"notebook\\\\.eu\\\\-north\\\\-1\\\\.sagemaker\\\\.aws\",\"notebook\\\\.eu\\\\-south\\\\-1\\\\.sagemaker\\\\.aws\",\"notebook\\\\.eu\\\\-south\\\\-2\\\\.sagemaker\\\\.aws\",\"notebook\\\\.eu\\\\-west\\\\-1\\\\.sagemaker\\\\.aws\",\"notebook\\\\.eu\\\\-west\\\\-2\\\\.sagemaker\\\\.aws\",\"notebook\\\\.eu\\\\-west\\\\-3\\\\.sagemaker\\\\.aws\",\"notebook\\\\.il\\\\-central\\\\-1\\\\.sagemaker\\\\.aws\",\"notebook\\\\.me\\\\-central\\\\-1\\\\.sagemaker\\\\.aws\",\"notebook\\\\.me\\\\-south\\\\-1\\\\.sagemaker\\\\.aws\",\"notebook\\\\.sa\\\\-east\\\\-1\\\\.sagemaker\\\\.aws\",\"notebook\\\\.us\\\\-east\\\\-1\\\\.sagemaker\\\\.aws\",\"notebook\\\\.us\\\\-east\\\\-2\\\\.sagemaker\\\\.aws\",\"notebook\\\\.us\\\\-gov\\\\-east\\\\-1\\\\.sagemaker\\\\.aws\",\"notebook\\\\.us\\\\-gov\\\\-west\\\\-1\\\\.sagemaker\\\\.aws\",\"notebook\\\\.us\\\\-west\\\\-1\\\\.sagemaker\\\\.aws\",\"notebook\\\\.us\\\\-west\\\\-2\\\\.sagemaker\\\\.aws\",\"ny\\\\-1\\\\.paas\\\\.massivegrid\\\\.net\",\"ny\\\\-2\\\\.paas\\\\.massivegrid\\\\.net\",\"o365\\\\.cloud\\\\.nospamproxy\\\\.com\",\"objects\\\\.lpg\\\\.cloudscale\\\\.ch\",\"objects\\\\.rma\\\\.cloudscale\\\\.ch\",\"on\\\\.staging\\\\.expo\\\\.app\",\"pages\\\\-research\\\\.it\\\\.hs\\\\-heilbronn\\\\.de\",\"pages\\\\.it\\\\.hs\\\\-heilbronn\\\\.de\",\"paroch\\\\.k12\\\\.ma\\\\.us\",\"priv\\\\.instances\\\\.scw\\\\.cloud\",\"pub\\\\.instances\\\\.scw\\\\.cloud\",\"pvt\\\\.k12\\\\.ma\\\\.us\",\"rdb\\\\.fr\\\\-par\\\\.scw\\\\.cloud\",\"rdb\\\\.nl\\\\-ams\\\\.scw\\\\.cloud\",\"rdb\\\\.pl\\\\-waw\\\\.scw\\\\.cloud\",\"reservd\\\\.dev\\\\.thingdust\\\\.io\",\"reservd\\\\.disrec\\\\.thingdust\\\\.io\",\"reservd\\\\.testing\\\\.thingdust\\\\.io\",\"ric\\\\.jelastic\\\\.vps\\\\-host\\\\.net\",\"s3\\\\-accesspoint\\\\-fips\\\\.ca\\\\-central\\\\-1\\\\.amazonaws\\\\.com\",\"s3\\\\-accesspoint\\\\-fips\\\\.ca\\\\-west\\\\-1\\\\.amazonaws\\\\.com\",\"s3\\\\-accesspoint\\\\-fips\\\\.us\\\\-east\\\\-1\\\\.amazonaws\\\\.com\",\"s3\\\\-accesspoint\\\\-fips\\\\.us\\\\-east\\\\-2\\\\.amazonaws\\\\.com\",\"s3\\\\-accesspoint\\\\-fips\\\\.us\\\\-gov\\\\-east\\\\-1\\\\.amazonaws\\\\.com\",\"s3\\\\-accesspoint\\\\-fips\\\\.us\\\\-gov\\\\-west\\\\-1\\\\.amazonaws\\\\.com\",\"s3\\\\-accesspoint\\\\-fips\\\\.us\\\\-west\\\\-1\\\\.amazonaws\\\\.com\",\"s3\\\\-accesspoint\\\\-fips\\\\.us\\\\-west\\\\-2\\\\.amazonaws\\\\.com\",\"s3\\\\-accesspoint\\\\.af\\\\-south\\\\-1\\\\.amazonaws\\\\.com\",\"s3\\\\-accesspoint\\\\.ap\\\\-east\\\\-1\\\\.amazonaws\\\\.com\",\"s3\\\\-accesspoint\\\\.ap\\\\-northeast\\\\-1\\\\.amazonaws\\\\.com\",\"s3\\\\-accesspoint\\\\.ap\\\\-northeast\\\\-2\\\\.amazonaws\\\\.com\",\"s3\\\\-accesspoint\\\\.ap\\\\-northeast\\\\-3\\\\.amazonaws\\\\.com\",\"s3\\\\-accesspoint\\\\.ap\\\\-south\\\\-1\\\\.amazonaws\\\\.com\",\"s3\\\\-accesspoint\\\\.ap\\\\-south\\\\-2\\\\.amazonaws\\\\.com\",\"s3\\\\-accesspoint\\\\.ap\\\\-southeast\\\\-1\\\\.amazonaws\\\\.com\",\"s3\\\\-accesspoint\\\\.ap\\\\-southeast\\\\-2\\\\.amazonaws\\\\.com\",\"s3\\\\-accesspoint\\\\.ap\\\\-southeast\\\\-3\\\\.amazonaws\\\\.com\",\"s3\\\\-accesspoint\\\\.ap\\\\-southeast\\\\-4\\\\.amazonaws\\\\.com\",\"s3\\\\-accesspoint\\\\.ap\\\\-southeast\\\\-5\\\\.amazonaws\\\\.com\",\"s3\\\\-accesspoint\\\\.ca\\\\-central\\\\-1\\\\.amazonaws\\\\.com\",\"s3\\\\-accesspoint\\\\.ca\\\\-west\\\\-1\\\\.amazonaws\\\\.com\",\"s3\\\\-accesspoint\\\\.eu\\\\-central\\\\-1\\\\.amazonaws\\\\.com\",\"s3\\\\-accesspoint\\\\.eu\\\\-central\\\\-2\\\\.amazonaws\\\\.com\",\"s3\\\\-accesspoint\\\\.eu\\\\-north\\\\-1\\\\.amazonaws\\\\.com\",\"s3\\\\-accesspoint\\\\.eu\\\\-south\\\\-1\\\\.amazonaws\\\\.com\",\"s3\\\\-accesspoint\\\\.eu\\\\-south\\\\-2\\\\.amazonaws\\\\.com\",\"s3\\\\-accesspoint\\\\.eu\\\\-west\\\\-1\\\\.amazonaws\\\\.com\",\"s3\\\\-accesspoint\\\\.eu\\\\-west\\\\-2\\\\.amazonaws\\\\.com\",\"s3\\\\-accesspoint\\\\.eu\\\\-west\\\\-3\\\\.amazonaws\\\\.com\",\"s3\\\\-accesspoint\\\\.il\\\\-central\\\\-1\\\\.amazonaws\\\\.com\",\"s3\\\\-accesspoint\\\\.me\\\\-central\\\\-1\\\\.amazonaws\\\\.com\",\"s3\\\\-accesspoint\\\\.me\\\\-south\\\\-1\\\\.amazonaws\\\\.com\",\"s3\\\\-accesspoint\\\\.sa\\\\-east\\\\-1\\\\.amazonaws\\\\.com\",\"s3\\\\-accesspoint\\\\.us\\\\-east\\\\-1\\\\.amazonaws\\\\.com\",\"s3\\\\-accesspoint\\\\.us\\\\-east\\\\-2\\\\.amazonaws\\\\.com\",\"s3\\\\-accesspoint\\\\.us\\\\-gov\\\\-east\\\\-1\\\\.amazonaws\\\\.com\",\"s3\\\\-accesspoint\\\\.us\\\\-gov\\\\-west\\\\-1\\\\.amazonaws\\\\.com\",\"s3\\\\-accesspoint\\\\.us\\\\-west\\\\-1\\\\.amazonaws\\\\.com\",\"s3\\\\-accesspoint\\\\.us\\\\-west\\\\-2\\\\.amazonaws\\\\.com\",\"s3\\\\-deprecated\\\\.ap\\\\-southeast\\\\-5\\\\.amazonaws\\\\.com\",\"s3\\\\-deprecated\\\\.eu\\\\-west\\\\-1\\\\.amazonaws\\\\.com\",\"s3\\\\-deprecated\\\\.us\\\\-east\\\\-1\\\\.amazonaws\\\\.com\",\"s3\\\\-deprecated\\\\.us\\\\-east\\\\-2\\\\.amazonaws\\\\.com\",\"s3\\\\-deprecated\\\\.us\\\\-west\\\\-2\\\\.amazonaws\\\\.com\",\"s3\\\\-fips\\\\.ca\\\\-central\\\\-1\\\\.amazonaws\\\\.com\",\"s3\\\\-fips\\\\.ca\\\\-west\\\\-1\\\\.amazonaws\\\\.com\",\"s3\\\\-fips\\\\.us\\\\-east\\\\-1\\\\.amazonaws\\\\.com\",\"s3\\\\-fips\\\\.us\\\\-east\\\\-2\\\\.amazonaws\\\\.com\",\"s3\\\\-fips\\\\.us\\\\-gov\\\\-east\\\\-1\\\\.amazonaws\\\\.com\",\"s3\\\\-fips\\\\.us\\\\-gov\\\\-west\\\\-1\\\\.amazonaws\\\\.com\",\"s3\\\\-fips\\\\.us\\\\-west\\\\-1\\\\.amazonaws\\\\.com\",\"s3\\\\-fips\\\\.us\\\\-west\\\\-2\\\\.amazonaws\\\\.com\",\"s3\\\\-object\\\\-lambda\\\\.af\\\\-south\\\\-1\\\\.amazonaws\\\\.com\",\"s3\\\\-object\\\\-lambda\\\\.ap\\\\-east\\\\-1\\\\.amazonaws\\\\.com\",\"s3\\\\-object\\\\-lambda\\\\.ap\\\\-northeast\\\\-1\\\\.amazonaws\\\\.com\",\"s3\\\\-object\\\\-lambda\\\\.ap\\\\-northeast\\\\-2\\\\.amazonaws\\\\.com\",\"s3\\\\-object\\\\-lambda\\\\.ap\\\\-northeast\\\\-3\\\\.amazonaws\\\\.com\",\"s3\\\\-object\\\\-lambda\\\\.ap\\\\-south\\\\-1\\\\.amazonaws\\\\.com\",\"s3\\\\-object\\\\-lambda\\\\.ap\\\\-south\\\\-2\\\\.amazonaws\\\\.com\",\"s3\\\\-object\\\\-lambda\\\\.ap\\\\-southeast\\\\-1\\\\.amazonaws\\\\.com\",\"s3\\\\-object\\\\-lambda\\\\.ap\\\\-southeast\\\\-2\\\\.amazonaws\\\\.com\",\"s3\\\\-object\\\\-lambda\\\\.ap\\\\-southeast\\\\-3\\\\.amazonaws\\\\.com\",\"s3\\\\-object\\\\-lambda\\\\.ap\\\\-southeast\\\\-4\\\\.amazonaws\\\\.com\",\"s3\\\\-object\\\\-lambda\\\\.ap\\\\-southeast\\\\-5\\\\.amazonaws\\\\.com\",\"s3\\\\-object\\\\-lambda\\\\.ca\\\\-central\\\\-1\\\\.amazonaws\\\\.com\",\"s3\\\\-object\\\\-lambda\\\\.ca\\\\-west\\\\-1\\\\.amazonaws\\\\.com\",\"s3\\\\-object\\\\-lambda\\\\.eu\\\\-central\\\\-1\\\\.amazonaws\\\\.com\",\"s3\\\\-object\\\\-lambda\\\\.eu\\\\-central\\\\-2\\\\.amazonaws\\\\.com\",\"s3\\\\-object\\\\-lambda\\\\.eu\\\\-north\\\\-1\\\\.amazonaws\\\\.com\",\"s3\\\\-object\\\\-lambda\\\\.eu\\\\-south\\\\-1\\\\.amazonaws\\\\.com\",\"s3\\\\-object\\\\-lambda\\\\.eu\\\\-south\\\\-2\\\\.amazonaws\\\\.com\",\"s3\\\\-object\\\\-lambda\\\\.eu\\\\-west\\\\-1\\\\.amazonaws\\\\.com\",\"s3\\\\-object\\\\-lambda\\\\.eu\\\\-west\\\\-2\\\\.amazonaws\\\\.com\",\"s3\\\\-object\\\\-lambda\\\\.eu\\\\-west\\\\-3\\\\.amazonaws\\\\.com\",\"s3\\\\-object\\\\-lambda\\\\.il\\\\-central\\\\-1\\\\.amazonaws\\\\.com\",\"s3\\\\-object\\\\-lambda\\\\.me\\\\-central\\\\-1\\\\.amazonaws\\\\.com\",\"s3\\\\-object\\\\-lambda\\\\.me\\\\-south\\\\-1\\\\.amazonaws\\\\.com\",\"s3\\\\-object\\\\-lambda\\\\.sa\\\\-east\\\\-1\\\\.amazonaws\\\\.com\",\"s3\\\\-object\\\\-lambda\\\\.us\\\\-east\\\\-1\\\\.amazonaws\\\\.com\",\"s3\\\\-object\\\\-lambda\\\\.us\\\\-east\\\\-2\\\\.amazonaws\\\\.com\",\"s3\\\\-object\\\\-lambda\\\\.us\\\\-gov\\\\-east\\\\-1\\\\.amazonaws\\\\.com\",\"s3\\\\-object\\\\-lambda\\\\.us\\\\-gov\\\\-west\\\\-1\\\\.amazonaws\\\\.com\",\"s3\\\\-object\\\\-lambda\\\\.us\\\\-west\\\\-1\\\\.amazonaws\\\\.com\",\"s3\\\\-object\\\\-lambda\\\\.us\\\\-west\\\\-2\\\\.amazonaws\\\\.com\",\"s3\\\\-website\\\\-jp\\\\.object\\\\.ncpstorage\\\\.com\",\"s3\\\\-website\\\\.af\\\\-south\\\\-1\\\\.amazonaws\\\\.com\",\"s3\\\\-website\\\\.ap\\\\-east\\\\-1\\\\.amazonaws\\\\.com\",\"s3\\\\-website\\\\.ap\\\\-northeast\\\\-1\\\\.amazonaws\\\\.com\",\"s3\\\\-website\\\\.ap\\\\-northeast\\\\-2\\\\.amazonaws\\\\.com\",\"s3\\\\-website\\\\.ap\\\\-northeast\\\\-3\\\\.amazonaws\\\\.com\",\"s3\\\\-website\\\\.ap\\\\-south\\\\-1\\\\.amazonaws\\\\.com\",\"s3\\\\-website\\\\.ap\\\\-south\\\\-2\\\\.amazonaws\\\\.com\",\"s3\\\\-website\\\\.ap\\\\-southeast\\\\-1\\\\.amazonaws\\\\.com\",\"s3\\\\-website\\\\.ap\\\\-southeast\\\\-2\\\\.amazonaws\\\\.com\",\"s3\\\\-website\\\\.ap\\\\-southeast\\\\-3\\\\.amazonaws\\\\.com\",\"s3\\\\-website\\\\.ap\\\\-southeast\\\\-4\\\\.amazonaws\\\\.com\",\"s3\\\\-website\\\\.ap\\\\-southeast\\\\-5\\\\.amazonaws\\\\.com\",\"s3\\\\-website\\\\.ca\\\\-central\\\\-1\\\\.amazonaws\\\\.com\",\"s3\\\\-website\\\\.ca\\\\-west\\\\-1\\\\.amazonaws\\\\.com\",\"s3\\\\-website\\\\.eu\\\\-central\\\\-1\\\\.amazonaws\\\\.com\",\"s3\\\\-website\\\\.eu\\\\-central\\\\-2\\\\.amazonaws\\\\.com\",\"s3\\\\-website\\\\.eu\\\\-north\\\\-1\\\\.amazonaws\\\\.com\",\"s3\\\\-website\\\\.eu\\\\-south\\\\-1\\\\.amazonaws\\\\.com\",\"s3\\\\-website\\\\.eu\\\\-south\\\\-2\\\\.amazonaws\\\\.com\",\"s3\\\\-website\\\\.eu\\\\-west\\\\-1\\\\.amazonaws\\\\.com\",\"s3\\\\-website\\\\.eu\\\\-west\\\\-2\\\\.amazonaws\\\\.com\",\"s3\\\\-website\\\\.eu\\\\-west\\\\-3\\\\.amazonaws\\\\.com\",\"s3\\\\-website\\\\.fr\\\\-par\\\\.scw\\\\.cloud\",\"s3\\\\-website\\\\.il\\\\-central\\\\-1\\\\.amazonaws\\\\.com\",\"s3\\\\-website\\\\.me\\\\-central\\\\-1\\\\.amazonaws\\\\.com\",\"s3\\\\-website\\\\.me\\\\-south\\\\-1\\\\.amazonaws\\\\.com\",\"s3\\\\-website\\\\.nl\\\\-ams\\\\.scw\\\\.cloud\",\"s3\\\\-website\\\\.pl\\\\-waw\\\\.scw\\\\.cloud\",\"s3\\\\-website\\\\.sa\\\\-east\\\\-1\\\\.amazonaws\\\\.com\",\"s3\\\\-website\\\\.us\\\\-east\\\\-1\\\\.amazonaws\\\\.com\",\"s3\\\\-website\\\\.us\\\\-east\\\\-2\\\\.amazonaws\\\\.com\",\"s3\\\\-website\\\\.us\\\\-gov\\\\-east\\\\-1\\\\.amazonaws\\\\.com\",\"s3\\\\-website\\\\.us\\\\-gov\\\\-west\\\\-1\\\\.amazonaws\\\\.com\",\"s3\\\\-website\\\\.us\\\\-west\\\\-1\\\\.amazonaws\\\\.com\",\"s3\\\\-website\\\\.us\\\\-west\\\\-2\\\\.amazonaws\\\\.com\",\"s3\\\\.af\\\\-south\\\\-1\\\\.amazonaws\\\\.com\",\"s3\\\\.ap\\\\-east\\\\-1\\\\.amazonaws\\\\.com\",\"s3\\\\.ap\\\\-northeast\\\\-1\\\\.amazonaws\\\\.com\",\"s3\\\\.ap\\\\-northeast\\\\-2\\\\.amazonaws\\\\.com\",\"s3\\\\.ap\\\\-northeast\\\\-3\\\\.amazonaws\\\\.com\",\"s3\\\\.ap\\\\-south\\\\-1\\\\.amazonaws\\\\.com\",\"s3\\\\.ap\\\\-south\\\\-2\\\\.amazonaws\\\\.com\",\"s3\\\\.ap\\\\-southeast\\\\-1\\\\.amazonaws\\\\.com\",\"s3\\\\.ap\\\\-southeast\\\\-2\\\\.amazonaws\\\\.com\",\"s3\\\\.ap\\\\-southeast\\\\-3\\\\.amazonaws\\\\.com\",\"s3\\\\.ap\\\\-southeast\\\\-4\\\\.amazonaws\\\\.com\",\"s3\\\\.ap\\\\-southeast\\\\-5\\\\.amazonaws\\\\.com\",\"s3\\\\.ca\\\\-central\\\\-1\\\\.amazonaws\\\\.com\",\"s3\\\\.ca\\\\-west\\\\-1\\\\.amazonaws\\\\.com\",\"s3\\\\.eu\\\\-central\\\\-1\\\\.amazonaws\\\\.com\",\"s3\\\\.eu\\\\-central\\\\-2\\\\.amazonaws\\\\.com\",\"s3\\\\.eu\\\\-north\\\\-1\\\\.amazonaws\\\\.com\",\"s3\\\\.eu\\\\-south\\\\-1\\\\.amazonaws\\\\.com\",\"s3\\\\.eu\\\\-south\\\\-2\\\\.amazonaws\\\\.com\",\"s3\\\\.eu\\\\-west\\\\-1\\\\.amazonaws\\\\.com\",\"s3\\\\.eu\\\\-west\\\\-2\\\\.amazonaws\\\\.com\",\"s3\\\\.eu\\\\-west\\\\-3\\\\.amazonaws\\\\.com\",\"s3\\\\.fr\\\\-par\\\\.scw\\\\.cloud\",\"s3\\\\.il\\\\-central\\\\-1\\\\.amazonaws\\\\.com\",\"s3\\\\.isk01\\\\.sakurastorage\\\\.jp\",\"s3\\\\.isk02\\\\.sakurastorage\\\\.jp\",\"s3\\\\.me\\\\-central\\\\-1\\\\.amazonaws\\\\.com\",\"s3\\\\.me\\\\-south\\\\-1\\\\.amazonaws\\\\.com\",\"s3\\\\.nl\\\\-ams\\\\.scw\\\\.cloud\",\"s3\\\\.pl\\\\-waw\\\\.scw\\\\.cloud\",\"s3\\\\.ru\\\\-msk\\\\.k2\\\\.cloud\",\"s3\\\\.ru\\\\-spb\\\\.k2\\\\.cloud\",\"s3\\\\.sa\\\\-east\\\\-1\\\\.amazonaws\\\\.com\",\"s3\\\\.us\\\\-east\\\\-1\\\\.amazonaws\\\\.com\",\"s3\\\\.us\\\\-east\\\\-2\\\\.amazonaws\\\\.com\",\"s3\\\\.us\\\\-gov\\\\-east\\\\-1\\\\.amazonaws\\\\.com\",\"s3\\\\.us\\\\-gov\\\\-west\\\\-1\\\\.amazonaws\\\\.com\",\"s3\\\\.us\\\\-west\\\\-1\\\\.amazonaws\\\\.com\",\"s3\\\\.us\\\\-west\\\\-2\\\\.amazonaws\\\\.com\",\"scbl\\\\.fr\\\\-par\\\\.scw\\\\.cloud\",\"scbl\\\\.nl\\\\-ams\\\\.scw\\\\.cloud\",\"scbl\\\\.pl\\\\-waw\\\\.scw\\\\.cloud\",\"sg\\\\-1\\\\.paas\\\\.massivegrid\\\\.net\",\"sg\\\\.object\\\\.ncloudstorage\\\\.com\",\"sg\\\\.objectstorage\\\\.ncloud\\\\.com\",\"ssl\\\\.origin\\\\.cdn77\\\\-secure\\\\.org\",\"studio\\\\-fips\\\\.us\\\\-gov\\\\-east\\\\-1\\\\.sagemaker\\\\.aws\",\"studio\\\\-fips\\\\.us\\\\-gov\\\\-west\\\\-1\\\\.sagemaker\\\\.aws\",\"studio\\\\.af\\\\-south\\\\-1\\\\.sagemaker\\\\.aws\",\"studio\\\\.ap\\\\-east\\\\-1\\\\.sagemaker\\\\.aws\",\"studio\\\\.ap\\\\-northeast\\\\-1\\\\.sagemaker\\\\.aws\",\"studio\\\\.ap\\\\-northeast\\\\-2\\\\.sagemaker\\\\.aws\",\"studio\\\\.ap\\\\-northeast\\\\-3\\\\.sagemaker\\\\.aws\",\"studio\\\\.ap\\\\-south\\\\-1\\\\.sagemaker\\\\.aws\",\"studio\\\\.ap\\\\-southeast\\\\-1\\\\.sagemaker\\\\.aws\",\"studio\\\\.ap\\\\-southeast\\\\-2\\\\.sagemaker\\\\.aws\",\"studio\\\\.ap\\\\-southeast\\\\-3\\\\.sagemaker\\\\.aws\",\"studio\\\\.ca\\\\-central\\\\-1\\\\.sagemaker\\\\.aws\",\"studio\\\\.eu\\\\-central\\\\-1\\\\.sagemaker\\\\.aws\",\"studio\\\\.eu\\\\-central\\\\-2\\\\.sagemaker\\\\.aws\",\"studio\\\\.eu\\\\-north\\\\-1\\\\.sagemaker\\\\.aws\",\"studio\\\\.eu\\\\-south\\\\-1\\\\.sagemaker\\\\.aws\",\"studio\\\\.eu\\\\-south\\\\-2\\\\.sagemaker\\\\.aws\",\"studio\\\\.eu\\\\-west\\\\-1\\\\.sagemaker\\\\.aws\",\"studio\\\\.eu\\\\-west\\\\-2\\\\.sagemaker\\\\.aws\",\"studio\\\\.eu\\\\-west\\\\-3\\\\.sagemaker\\\\.aws\",\"studio\\\\.il\\\\-central\\\\-1\\\\.sagemaker\\\\.aws\",\"studio\\\\.me\\\\-central\\\\-1\\\\.sagemaker\\\\.aws\",\"studio\\\\.me\\\\-south\\\\-1\\\\.sagemaker\\\\.aws\",\"studio\\\\.sa\\\\-east\\\\-1\\\\.sagemaker\\\\.aws\",\"studio\\\\.us\\\\-east\\\\-1\\\\.sagemaker\\\\.aws\",\"studio\\\\.us\\\\-east\\\\-2\\\\.sagemaker\\\\.aws\",\"studio\\\\.us\\\\-gov\\\\-east\\\\-1\\\\.sagemaker\\\\.aws\",\"studio\\\\.us\\\\-gov\\\\-west\\\\-1\\\\.sagemaker\\\\.aws\",\"studio\\\\.us\\\\-west\\\\-1\\\\.sagemaker\\\\.aws\",\"studio\\\\.us\\\\-west\\\\-2\\\\.sagemaker\\\\.aws\",\"transfer\\\\-webapp\\\\-fips\\\\.us\\\\-gov\\\\-east\\\\-1\\\\.on\\\\.aws\",\"transfer\\\\-webapp\\\\-fips\\\\.us\\\\-gov\\\\-west\\\\-1\\\\.on\\\\.aws\",\"transfer\\\\-webapp\\\\.af\\\\-south\\\\-1\\\\.on\\\\.aws\",\"transfer\\\\-webapp\\\\.ap\\\\-east\\\\-1\\\\.on\\\\.aws\",\"transfer\\\\-webapp\\\\.ap\\\\-east\\\\-2\\\\.on\\\\.aws\",\"transfer\\\\-webapp\\\\.ap\\\\-northeast\\\\-1\\\\.on\\\\.aws\",\"transfer\\\\-webapp\\\\.ap\\\\-northeast\\\\-2\\\\.on\\\\.aws\",\"transfer\\\\-webapp\\\\.ap\\\\-northeast\\\\-3\\\\.on\\\\.aws\",\"transfer\\\\-webapp\\\\.ap\\\\-south\\\\-1\\\\.on\\\\.aws\",\"transfer\\\\-webapp\\\\.ap\\\\-south\\\\-2\\\\.on\\\\.aws\",\"transfer\\\\-webapp\\\\.ap\\\\-southeast\\\\-1\\\\.on\\\\.aws\",\"transfer\\\\-webapp\\\\.ap\\\\-southeast\\\\-2\\\\.on\\\\.aws\",\"transfer\\\\-webapp\\\\.ap\\\\-southeast\\\\-3\\\\.on\\\\.aws\",\"transfer\\\\-webapp\\\\.ap\\\\-southeast\\\\-4\\\\.on\\\\.aws\",\"transfer\\\\-webapp\\\\.ap\\\\-southeast\\\\-5\\\\.on\\\\.aws\",\"transfer\\\\-webapp\\\\.ap\\\\-southeast\\\\-6\\\\.on\\\\.aws\",\"transfer\\\\-webapp\\\\.ap\\\\-southeast\\\\-7\\\\.on\\\\.aws\",\"transfer\\\\-webapp\\\\.ca\\\\-central\\\\-1\\\\.on\\\\.aws\",\"transfer\\\\-webapp\\\\.ca\\\\-west\\\\-1\\\\.on\\\\.aws\",\"transfer\\\\-webapp\\\\.eu\\\\-central\\\\-1\\\\.on\\\\.aws\",\"transfer\\\\-webapp\\\\.eu\\\\-central\\\\-2\\\\.on\\\\.aws\",\"transfer\\\\-webapp\\\\.eu\\\\-north\\\\-1\\\\.on\\\\.aws\",\"transfer\\\\-webapp\\\\.eu\\\\-south\\\\-1\\\\.on\\\\.aws\",\"transfer\\\\-webapp\\\\.eu\\\\-south\\\\-2\\\\.on\\\\.aws\",\"transfer\\\\-webapp\\\\.eu\\\\-west\\\\-1\\\\.on\\\\.aws\",\"transfer\\\\-webapp\\\\.eu\\\\-west\\\\-2\\\\.on\\\\.aws\",\"transfer\\\\-webapp\\\\.eu\\\\-west\\\\-3\\\\.on\\\\.aws\",\"transfer\\\\-webapp\\\\.il\\\\-central\\\\-1\\\\.on\\\\.aws\",\"transfer\\\\-webapp\\\\.me\\\\-central\\\\-1\\\\.on\\\\.aws\",\"transfer\\\\-webapp\\\\.me\\\\-south\\\\-1\\\\.on\\\\.aws\",\"transfer\\\\-webapp\\\\.mx\\\\-central\\\\-1\\\\.on\\\\.aws\",\"transfer\\\\-webapp\\\\.sa\\\\-east\\\\-1\\\\.on\\\\.aws\",\"transfer\\\\-webapp\\\\.us\\\\-east\\\\-1\\\\.on\\\\.aws\",\"transfer\\\\-webapp\\\\.us\\\\-east\\\\-2\\\\.on\\\\.aws\",\"transfer\\\\-webapp\\\\.us\\\\-gov\\\\-east\\\\-1\\\\.on\\\\.aws\",\"transfer\\\\-webapp\\\\.us\\\\-gov\\\\-west\\\\-1\\\\.on\\\\.aws\",\"transfer\\\\-webapp\\\\.us\\\\-west\\\\-1\\\\.on\\\\.aws\",\"transfer\\\\-webapp\\\\.us\\\\-west\\\\-2\\\\.on\\\\.aws\",\"us\\\\.object\\\\.ncloudstorage\\\\.com\",\"user\\\\.aseinet\\\\.ne\\\\.jp\",\"usr\\\\.cloud\\\\.muni\\\\.cz\",\"web\\\\.core\\\\.usgovcloudapi\\\\.net\",\"web\\\\.core\\\\.windows\\\\.net\",\"website\\\\.ru\\\\-msk\\\\.k2\\\\.cloud\",\"website\\\\.ru\\\\-spb\\\\.k2\\\\.cloud\",\"whm\\\\.fr\\\\-par\\\\.scw\\\\.cloud\",\"whm\\\\.nl\\\\-ams\\\\.scw\\\\.cloud\",\"1\\\\.azurestaticapps\\\\.net\",\"2\\\\.azurestaticapps\\\\.net\",\"3\\\\.azurestaticapps\\\\.net\",\"4\\\\.azurestaticapps\\\\.net\",\"5\\\\.azurestaticapps\\\\.net\",\"6\\\\.azurestaticapps\\\\.net\",\"7\\\\.azurestaticapps\\\\.net\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.0e\\\\.vc\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.0emm\\\\.com\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.2na\\\\.am\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.advisor\\\\.ws\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.airoapp\\\\.ai\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.aivencloud\\\\.com\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.alces\\\\.network\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.appwrite\\\\.run\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.atlassian\\\\-3p\\\\-us\\\\-gov\\\\-mod\\\\.com\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.atlassian\\\\-3p\\\\.com\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.atlassian\\\\-isolated\\\\-3p\\\\.com\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.auiusercontent\\\\.com\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.awdev\\\\.ca\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.awsapprunner\\\\.com\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.azurecontainer\\\\.io\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.beget\\\\.app\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.begetcdn\\\\.cloud\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.build\\\\.run\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.builtwithrocket\\\\.new\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.bwcloud\\\\-os\\\\-instance\\\\.de\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.cloudera\\\\.site\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.cn\\\\.st\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.code\\\\.run\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.compute\\\\.estate\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.cursorusercontent\\\\.com\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.customer\\\\-oci\\\\.com\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.database\\\\.run\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.developer\\\\.app\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.devinapps\\\\.com\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.digitaloceanspaces\\\\.com\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.dweb\\\\.link\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.eth\\\\.limo\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.eth\\\\.link\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.ewp\\\\.live\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.firenet\\\\.ch\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.frusky\\\\.de\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.futurecms\\\\.at\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.gateway\\\\.dev\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.hercules\\\\.cloud\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.host\\\\.cloud\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.hosted\\\\.app\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.icp\\\\.net\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.id\\\\.pub\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.inbrowser\\\\.dev\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.inbrowser\\\\.link\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.kawasaki\\\\.jp\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.kin\\\\.one\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.kin\\\\.pub\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.kitakyushu\\\\.jp\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.kobe\\\\.jp\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.lcl\\\\.dev\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.lclstage\\\\.dev\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.linodeobjects\\\\.com\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.litng\\\\.ai\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.localto\\\\.net\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.loop32\\\\.app\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.lutrausercontent\\\\.com\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.magentosite\\\\.cloud\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.metaaiusercontent\\\\.com\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.migration\\\\.run\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.moonscale\\\\.io\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.nagoya\\\\.jp\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.nom\\\\.br\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.northflank\\\\.app\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.nxa\\\\.eu\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.oaiusercontent\\\\.com\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.on\\\\-k3s\\\\.io\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.on\\\\-rancher\\\\.cloud\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.on\\\\-rio\\\\.io\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.oraclecloudapps\\\\.com\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.oraclegovcloudapps\\\\.com\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.oraclegovcloudapps\\\\.uk\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.otap\\\\.co\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.owo\\\\.codes\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.paywhirl\\\\.com\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.platformsh\\\\.site\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.prairielearn\\\\-user\\\\-content\\\\.com\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.qualyhqpartner\\\\.com\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.qualyhqportal\\\\.com\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.quipelements\\\\.com\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.replit\\\\.dev\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.run\\\\.app\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.sapporo\\\\.jp\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.sbox\\\\.sh\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.sch\\\\.uk\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.sendai\\\\.jp\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.snowflake\\\\.app\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.statics\\\\.cloud\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.stg\\\\.dev\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.stgstage\\\\.dev\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.stolos\\\\.io\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.strw\\\\.app\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.telebit\\\\.xyz\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.transurl\\\\.be\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.transurl\\\\.eu\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.transurl\\\\.nl\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.triton\\\\.zone\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.tst\\\\.site\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.upsun\\\\.app\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.user\\\\.fm\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.usercontent\\\\.goog\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.vultrobjects\\\\.com\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.wadl\\\\.top\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.webhare\\\\.dev\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.xenonconnect\\\\.de\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.xver\\\\.run\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.yokohama\\\\.jp\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.zerops\\\\.app\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.zerops\\\\.zone\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.ztna\\\\-dingtalk\\\\.com\",\"\\\\!city\\\\.kawasaki\\\\.jp\",\"\\\\!city\\\\.kitakyushu\\\\.jp\",\"\\\\!city\\\\.kobe\\\\.jp\",\"\\\\!city\\\\.nagoya\\\\.jp\",\"\\\\!city\\\\.sapporo\\\\.jp\",\"\\\\!city\\\\.sendai\\\\.jp\",\"\\\\!city\\\\.yokohama\\\\.jp\",\"abashiri\\\\.hokkaido\\\\.jp\",\"abeno\\\\.osaka\\\\.jp\",\"aberdeen\\\\.wa\\\\.us\",\"abiko\\\\.chiba\\\\.jp\",\"abira\\\\.hokkaido\\\\.jp\",\"abu\\\\.yamaguchi\\\\.jp\",\"ac\\\\.gov\\\\.br\",\"ac\\\\.leg\\\\.br\",\"achi\\\\.nagano\\\\.jp\",\"act\\\\.edu\\\\.au\",\"adachi\\\\.tokyo\\\\.jp\",\"af\\\\-south\\\\-1\\\\.elasticbeanstalk\\\\.com\",\"affinitylottery\\\\.org\\\\.uk\",\"aga\\\\.niigata\\\\.jp\",\"agano\\\\.niigata\\\\.jp\",\"agematsu\\\\.nagano\\\\.jp\",\"aguni\\\\.okinawa\\\\.jp\",\"aibetsu\\\\.hokkaido\\\\.jp\",\"aikawa\\\\.kanagawa\\\\.jp\",\"ainan\\\\.ehime\\\\.jp\",\"aioi\\\\.hyogo\\\\.jp\",\"aisai\\\\.aichi\\\\.jp\",\"aisho\\\\.shiga\\\\.jp\",\"aizubange\\\\.fukushima\\\\.jp\",\"aizumi\\\\.tokushima\\\\.jp\",\"aizumisato\\\\.fukushima\\\\.jp\",\"aizuwakamatsu\\\\.fukushima\\\\.jp\",\"akabira\\\\.hokkaido\\\\.jp\",\"akagi\\\\.shimane\\\\.jp\",\"akaiwa\\\\.okayama\\\\.jp\",\"akashi\\\\.hyogo\\\\.jp\",\"aki\\\\.kochi\\\\.jp\",\"akiruno\\\\.tokyo\\\\.jp\",\"akishima\\\\.tokyo\\\\.jp\",\"akita\\\\.akita\\\\.jp\",\"akkeshi\\\\.hokkaido\\\\.jp\",\"ako\\\\.hyogo\\\\.jp\",\"akune\\\\.kagoshima\\\\.jp\",\"al\\\\.eu\\\\.org\",\"al\\\\.gov\\\\.br\",\"al\\\\.leg\\\\.br\",\"am\\\\.gov\\\\.br\",\"am\\\\.leg\\\\.br\",\"ama\\\\.aichi\\\\.jp\",\"ama\\\\.shimane\\\\.jp\",\"amagasaki\\\\.hyogo\\\\.jp\",\"amakusa\\\\.kumamoto\\\\.jp\",\"amami\\\\.kagoshima\\\\.jp\",\"ami\\\\.ibaraki\\\\.jp\",\"ams\\\\.scw\\\\.site\",\"anamizu\\\\.ishikawa\\\\.jp\",\"anan\\\\.nagano\\\\.jp\",\"anan\\\\.tokushima\\\\.jp\",\"ando\\\\.nara\\\\.jp\",\"anjo\\\\.aichi\\\\.jp\",\"ann\\\\-arbor\\\\.mi\\\\.us\",\"annaka\\\\.gunma\\\\.jp\",\"anpachi\\\\.gifu\\\\.jp\",\"aogaki\\\\.hyogo\\\\.jp\",\"aogashima\\\\.tokyo\\\\.jp\",\"aoki\\\\.nagano\\\\.jp\",\"aomori\\\\.aomori\\\\.jp\",\"ap\\\\-east\\\\-1\\\\.elasticbeanstalk\\\\.com\",\"ap\\\\-northeast\\\\-1\\\\.elasticbeanstalk\\\\.com\",\"ap\\\\-northeast\\\\-2\\\\.elasticbeanstalk\\\\.com\",\"ap\\\\-northeast\\\\-3\\\\.elasticbeanstalk\\\\.com\",\"ap\\\\-south\\\\-1\\\\.elasticbeanstalk\\\\.com\",\"ap\\\\-south\\\\-2\\\\.elasticbeanstalk\\\\.com\",\"ap\\\\-southeast\\\\-1\\\\.elasticbeanstalk\\\\.com\",\"ap\\\\-southeast\\\\-2\\\\.convex\\\\.cloud\",\"ap\\\\-southeast\\\\-2\\\\.convex\\\\.site\",\"ap\\\\-southeast\\\\-2\\\\.elasticbeanstalk\\\\.com\",\"ap\\\\-southeast\\\\-3\\\\.elasticbeanstalk\\\\.com\",\"ap\\\\-southeast\\\\-4\\\\.elasticbeanstalk\\\\.com\",\"ap\\\\-southeast\\\\-5\\\\.elasticbeanstalk\\\\.com\",\"ap\\\\-southeast\\\\-6\\\\.elasticbeanstalk\\\\.com\",\"ap\\\\-southeast\\\\-7\\\\.elasticbeanstalk\\\\.com\",\"ap\\\\.gov\\\\.br\",\"ap\\\\.gov\\\\.pl\",\"ap\\\\.leg\\\\.br\",\"ap\\\\.ngrok\\\\.io\",\"apac\\\\.smithbox\\\\.dev\",\"api\\\\.gov\\\\.uk\",\"api\\\\.lp\\\\.dev\",\"api\\\\.myxclade\\\\.com\",\"app\\\\.amba\\\\.host\",\"app\\\\.layerbase\\\\.tech\",\"app\\\\.render\\\\.com\",\"appengine\\\\.flow\\\\.ch\",\"apps\\\\.arraylake\\\\.app\",\"apps\\\\.devs\\\\.ai\",\"apps\\\\.fbsbx\\\\.com\",\"apps\\\\.lair\\\\.io\",\"apps\\\\.mistral\\\\.run\",\"apps\\\\.redo\\\\.cloud\",\"arai\\\\.shizuoka\\\\.jp\",\"arakawa\\\\.saitama\\\\.jp\",\"arakawa\\\\.tokyo\\\\.jp\",\"arao\\\\.kumamoto\\\\.jp\",\"ariake\\\\.saga\\\\.jp\",\"arida\\\\.wakayama\\\\.jp\",\"aridagawa\\\\.wakayama\\\\.jp\",\"arita\\\\.saga\\\\.jp\",\"as\\\\.sh\\\\.cn\",\"asago\\\\.hyogo\\\\.jp\",\"asahi\\\\.chiba\\\\.jp\",\"asahi\\\\.ibaraki\\\\.jp\",\"asahi\\\\.mie\\\\.jp\",\"asahi\\\\.nagano\\\\.jp\",\"asahi\\\\.toyama\\\\.jp\",\"asahi\\\\.yamagata\\\\.jp\",\"asahikawa\\\\.hokkaido\\\\.jp\",\"asaka\\\\.saitama\\\\.jp\",\"asakawa\\\\.fukushima\\\\.jp\",\"asakuchi\\\\.okayama\\\\.jp\",\"asaminami\\\\.hiroshima\\\\.jp\",\"ashibetsu\\\\.hokkaido\\\\.jp\",\"ashikaga\\\\.tochigi\\\\.jp\",\"ashiya\\\\.fukuoka\\\\.jp\",\"ashiya\\\\.hyogo\\\\.jp\",\"ashoro\\\\.hokkaido\\\\.jp\",\"aso\\\\.kumamoto\\\\.jp\",\"assabu\\\\.hokkaido\\\\.jp\",\"asso\\\\.eu\\\\.org\",\"asuke\\\\.aichi\\\\.jp\",\"at\\\\.emf\\\\.camp\",\"at\\\\.eu\\\\.org\",\"atami\\\\.shizuoka\\\\.jp\",\"atsugi\\\\.kanagawa\\\\.jp\",\"atsuma\\\\.hokkaido\\\\.jp\",\"au\\\\.eu\\\\.org\",\"au\\\\.ngrok\\\\.io\",\"australiacentral2\\\\-01\\\\.azurewebsites\\\\.net\",\"australiacentral\\\\-01\\\\.azurewebsites\\\\.net\",\"australiaeast\\\\-01\\\\.azurewebsites\\\\.net\",\"australiasoutheast\\\\-01\\\\.azurewebsites\\\\.net\",\"austriaeast\\\\-01\\\\.azurewebsites\\\\.net\",\"auth\\\\.lovable\\\\.app\",\"awaji\\\\.hyogo\\\\.jp\",\"aws\\\\-gov\\\\.databricksapps\\\\.us\",\"aws\\\\.databricksapps\\\\.com\",\"aws\\\\.smithbox\\\\.dev\",\"aya\\\\.miyazaki\\\\.jp\",\"ayabe\\\\.kyoto\\\\.jp\",\"ayagawa\\\\.kagawa\\\\.jp\",\"ayase\\\\.kanagawa\\\\.jp\",\"azumino\\\\.nagano\\\\.jp\",\"azure\\\\.smithbox\\\\.dev\",\"ba\\\\.gov\\\\.br\",\"ba\\\\.leg\\\\.br\",\"bainbridge\\\\-isl\\\\.wa\\\\.us\",\"bandai\\\\.fukushima\\\\.jp\",\"bando\\\\.ibaraki\\\\.jp\",\"barsy\\\\.co\\\\.uk\",\"barsyonline\\\\.co\\\\.uk\",\"bato\\\\.tochigi\\\\.jp\",\"be\\\\.eu\\\\.org\",\"belgiumcentral\\\\-01\\\\.azurewebsites\\\\.net\",\"bellevue\\\\.wa\\\\.us\",\"beppu\\\\.oita\\\\.jp\",\"beta\\\\.wmcloud\\\\.org\",\"bg\\\\.eu\\\\.org\",\"bibai\\\\.hokkaido\\\\.jp\",\"biei\\\\.hokkaido\\\\.jp\",\"bifuka\\\\.hokkaido\\\\.jp\",\"bihoro\\\\.hokkaido\\\\.jp\",\"biratori\\\\.hokkaido\\\\.jp\",\"bizen\\\\.okayama\\\\.jp\",\"bkk1\\\\.xverstorage\\\\.com\",\"bo\\\\.nordland\\\\.no\",\"bo\\\\.telemark\\\\.no\",\"brazilsouth\\\\-01\\\\.azurewebsites\\\\.net\",\"brazilsoutheast\\\\-01\\\\.azurewebsites\\\\.net\",\"bremerton\\\\.wa\\\\.us\",\"bungoono\\\\.oita\\\\.jp\",\"bungotakada\\\\.oita\\\\.jp\",\"bunkyo\\\\.tokyo\\\\.jp\",\"buzen\\\\.fukuoka\\\\.jp\",\"b\\u00f8\\\\.nordland\\\\.no\",\"b\\u00f8\\\\.telemark\\\\.no\",\"c\\\\.cdn77\\\\.org\",\"ca\\\\-central\\\\-1\\\\.convex\\\\.cloud\",\"ca\\\\-central\\\\-1\\\\.convex\\\\.site\",\"ca\\\\-central\\\\-1\\\\.elasticbeanstalk\\\\.com\",\"ca\\\\-west\\\\-1\\\\.elasticbeanstalk\\\\.com\",\"ca\\\\.eu\\\\.org\",\"ca\\\\.reclaim\\\\.cloud\",\"campaign\\\\.gov\\\\.uk\",\"canadacentral\\\\-01\\\\.azurewebsites\\\\.net\",\"canadaeast\\\\-01\\\\.azurewebsites\\\\.net\",\"caracal\\\\.mythic\\\\-beasts\\\\.com\",\"catholic\\\\.edu\\\\.au\",\"cc\\\\.ak\\\\.us\",\"cc\\\\.al\\\\.us\",\"cc\\\\.ar\\\\.us\",\"cc\\\\.as\\\\.us\",\"cc\\\\.az\\\\.us\",\"cc\\\\.ca\\\\.us\",\"cc\\\\.co\\\\.us\",\"cc\\\\.ct\\\\.us\",\"cc\\\\.dc\\\\.us\",\"cc\\\\.de\\\\.us\",\"cc\\\\.fl\\\\.us\",\"cc\\\\.ga\\\\.us\",\"cc\\\\.gu\\\\.us\",\"cc\\\\.hi\\\\.us\",\"cc\\\\.ia\\\\.us\",\"cc\\\\.id\\\\.us\",\"cc\\\\.il\\\\.us\",\"cc\\\\.in\\\\.us\",\"cc\\\\.ks\\\\.us\",\"cc\\\\.ky\\\\.us\",\"cc\\\\.la\\\\.us\",\"cc\\\\.ma\\\\.us\",\"cc\\\\.md\\\\.us\",\"cc\\\\.me\\\\.us\",\"cc\\\\.mi\\\\.us\",\"cc\\\\.mn\\\\.us\",\"cc\\\\.mo\\\\.us\",\"cc\\\\.ms\\\\.us\",\"cc\\\\.mt\\\\.us\",\"cc\\\\.nc\\\\.us\",\"cc\\\\.ne\\\\.us\",\"cc\\\\.nh\\\\.us\",\"cc\\\\.nj\\\\.us\",\"cc\\\\.nm\\\\.us\",\"cc\\\\.nv\\\\.us\",\"cc\\\\.ny\\\\.us\",\"cc\\\\.oh\\\\.us\",\"cc\\\\.ok\\\\.us\",\"cc\\\\.or\\\\.us\",\"cc\\\\.pa\\\\.us\",\"cc\\\\.pr\\\\.us\",\"cc\\\\.ri\\\\.us\",\"cc\\\\.sc\\\\.us\",\"cc\\\\.sd\\\\.us\",\"cc\\\\.tn\\\\.us\",\"cc\\\\.tx\\\\.us\",\"cc\\\\.ut\\\\.us\",\"cc\\\\.va\\\\.us\",\"cc\\\\.vi\\\\.us\",\"cc\\\\.vt\\\\.us\",\"cc\\\\.wa\\\\.us\",\"cc\\\\.wi\\\\.us\",\"cc\\\\.wv\\\\.us\",\"cc\\\\.wy\\\\.us\",\"cd\\\\.eu\\\\.org\",\"cdn\\\\.amba\\\\.host\",\"cdn\\\\.bubble\\\\.io\",\"cdn\\\\.cloudflare\\\\.net\",\"cdn\\\\.cloudflareanycast\\\\.net\",\"cdn\\\\.cloudflarecn\\\\.net\",\"cdn\\\\.cloudflareglobal\\\\.net\",\"ce\\\\.gov\\\\.br\",\"ce\\\\.leg\\\\.br\",\"centralia\\\\.wa\\\\.us\",\"centralindia\\\\-01\\\\.azurewebsites\\\\.net\",\"centralus\\\\-01\\\\.azurewebsites\\\\.net\",\"centralus\\\\.azurestaticapps\\\\.net\",\"centraluseuap\\\\-01\\\\.azurewebsites\\\\.net\",\"ch\\\\.eu\\\\.org\",\"ch\\\\.trendhosting\\\\.cloud\",\"chehalis\\\\.wa\\\\.us\",\"chichibu\\\\.saitama\\\\.jp\",\"chigasaki\\\\.kanagawa\\\\.jp\",\"chihayaakasaka\\\\.osaka\\\\.jp\",\"chijiwa\\\\.nagasaki\\\\.jp\",\"chikugo\\\\.fukuoka\\\\.jp\",\"chikuho\\\\.fukuoka\\\\.jp\",\"chikuhoku\\\\.nagano\\\\.jp\",\"chikujo\\\\.fukuoka\\\\.jp\",\"chikuma\\\\.nagano\\\\.jp\",\"chikusei\\\\.ibaraki\\\\.jp\",\"chikushino\\\\.fukuoka\\\\.jp\",\"chikuzen\\\\.fukuoka\\\\.jp\",\"chilecentral\\\\-01\\\\.azurewebsites\\\\.net\",\"chino\\\\.nagano\\\\.jp\",\"chippubetsu\\\\.hokkaido\\\\.jp\",\"chiryu\\\\.aichi\\\\.jp\",\"chita\\\\.aichi\\\\.jp\",\"chitose\\\\.hokkaido\\\\.jp\",\"chiyoda\\\\.gunma\\\\.jp\",\"chiyoda\\\\.tokyo\\\\.jp\",\"chizu\\\\.tottori\\\\.jp\",\"chofu\\\\.tokyo\\\\.jp\",\"chonan\\\\.chiba\\\\.jp\",\"chosei\\\\.chiba\\\\.jp\",\"choshi\\\\.chiba\\\\.jp\",\"choyo\\\\.kumamoto\\\\.jp\",\"chuo\\\\.chiba\\\\.jp\",\"chuo\\\\.fukuoka\\\\.jp\",\"chuo\\\\.osaka\\\\.jp\",\"chuo\\\\.tokyo\\\\.jp\",\"chuo\\\\.yamanashi\\\\.jp\",\"client\\\\.scrypted\\\\.io\",\"cloud\\\\.fedoraproject\\\\.org\",\"cloud\\\\.interhostsolutions\\\\.be\",\"cloud\\\\.mistral\\\\.run\",\"cloud\\\\.modelence\\\\.app\",\"cloud\\\\.nospamproxy\\\\.com\",\"cn\\\\.eu\\\\.org\",\"co\\\\.biz\\\\.ng\",\"cog\\\\.mi\\\\.us\",\"cs\\\\.keliweb\\\\.cloud\",\"cust\\\\.cloudscale\\\\.ch\",\"custom\\\\.metacentrum\\\\.cz\",\"customer\\\\.mythic\\\\-beasts\\\\.com\",\"customer\\\\.speedpartner\\\\.de\",\"cy\\\\.eu\\\\.org\",\"cz\\\\.eu\\\\.org\",\"d6\\\\.ply\\\\.gg\",\"d\\\\.gv\\\\.vc\",\"daemon\\\\.panel\\\\.gg\",\"daigo\\\\.ibaraki\\\\.jp\",\"daisen\\\\.akita\\\\.jp\",\"daito\\\\.osaka\\\\.jp\",\"daiwa\\\\.hiroshima\\\\.jp\",\"date\\\\.fukushima\\\\.jp\",\"date\\\\.hokkaido\\\\.jp\",\"dazaifu\\\\.fukuoka\\\\.jp\",\"de\\\\.eu\\\\.org\",\"de\\\\.trendhosting\\\\.cloud\",\"demo\\\\.datadetect\\\\.com\",\"demo\\\\.jelastic\\\\.com\",\"denmarkeast\\\\-01\\\\.azurewebsites\\\\.net\",\"dev\\\\.project\\\\-study\\\\.com\",\"devices\\\\.resinstaging\\\\.io\",\"df\\\\.gov\\\\.br\",\"df\\\\.leg\\\\.br\",\"direct\\\\.quickconnect\\\\.cn\",\"direct\\\\.quickconnect\\\\.to\",\"dk\\\\.eu\\\\.org\",\"dl\\\\.biz\\\\.ng\",\"doshi\\\\.yamanashi\\\\.jp\",\"dst\\\\.mi\\\\.us\",\"dyn\\\\.addr\\\\.tools\",\"dyn\\\\.cosidns\\\\.de\",\"dyn\\\\.ddnss\\\\.de\",\"dyn\\\\.home\\\\-webserver\\\\.de\",\"dyndns\\\\.dappnode\\\\.io\",\"dyndns\\\\.ddnss\\\\.de\",\"eastasia\\\\-01\\\\.azurewebsites\\\\.net\",\"eastasia\\\\.azurestaticapps\\\\.net\",\"eastasiastage\\\\-01\\\\.azurewebsites\\\\.net\",\"eastus2\\\\-01\\\\.azurewebsites\\\\.net\",\"eastus2\\\\.azurestaticapps\\\\.net\",\"eastus2euap\\\\-01\\\\.azurewebsites\\\\.net\",\"eastus3\\\\-01\\\\.azurewebsites\\\\.net\",\"eastus\\\\-01\\\\.azurewebsites\\\\.net\",\"eaton\\\\.mi\\\\.us\",\"ebetsu\\\\.hokkaido\\\\.jp\",\"ebina\\\\.kanagawa\\\\.jp\",\"ebino\\\\.miyazaki\\\\.jp\",\"echizen\\\\.fukui\\\\.jp\",\"editor\\\\-canvas\\\\-dev\\\\.weweb\\\\.app\",\"editor\\\\-canvas\\\\.weweb\\\\.app\",\"edogawa\\\\.tokyo\\\\.jp\",\"edu\\\\.eu\\\\.org\",\"ee\\\\.eu\\\\.org\",\"eiheiji\\\\.fukui\\\\.jp\",\"elastic\\\\.k2\\\\.cloud\",\"embetsu\\\\.hokkaido\\\\.jp\",\"ena\\\\.gifu\\\\.jp\",\"eniwa\\\\.hokkaido\\\\.jp\",\"ent\\\\.platform\\\\.sh\",\"erimo\\\\.hokkaido\\\\.jp\",\"es\\\\-1\\\\.axarnet\\\\.cloud\",\"es\\\\.eu\\\\.org\",\"es\\\\.gov\\\\.br\",\"es\\\\.leg\\\\.br\",\"esan\\\\.hokkaido\\\\.jp\",\"esashi\\\\.hokkaido\\\\.jp\",\"etajima\\\\.hiroshima\\\\.jp\",\"eu\\\\-1\\\\.evennode\\\\.com\",\"eu\\\\-2\\\\.evennode\\\\.com\",\"eu\\\\-3\\\\.evennode\\\\.com\",\"eu\\\\-4\\\\.evennode\\\\.com\",\"eu\\\\-central\\\\-1\\\\.elasticbeanstalk\\\\.com\",\"eu\\\\-central\\\\-2\\\\.elasticbeanstalk\\\\.com\",\"eu\\\\-north\\\\-1\\\\.elasticbeanstalk\\\\.com\",\"eu\\\\-south\\\\-1\\\\.elasticbeanstalk\\\\.com\",\"eu\\\\-south\\\\-2\\\\.elasticbeanstalk\\\\.com\",\"eu\\\\-west\\\\-1\\\\.convex\\\\.cloud\",\"eu\\\\-west\\\\-1\\\\.convex\\\\.site\",\"eu\\\\-west\\\\-1\\\\.elasticbeanstalk\\\\.com\",\"eu\\\\-west\\\\-2\\\\.elasticbeanstalk\\\\.com\",\"eu\\\\-west\\\\-3\\\\.elasticbeanstalk\\\\.com\",\"eu\\\\.encoway\\\\.cloud\",\"eu\\\\.meteorapp\\\\.com\",\"eu\\\\.ngrok\\\\.io\",\"eu\\\\.platform\\\\.sh\",\"eu\\\\.pythonanywhere\\\\.com\",\"eu\\\\.smithbox\\\\.dev\",\"eu\\\\.vesence\\\\.app\",\"ezproxy\\\\.kuleuven\\\\.be\",\"fentiger\\\\.mythic\\\\-beasts\\\\.com\",\"fi\\\\.cloudplatform\\\\.fi\",\"fi\\\\.eu\\\\.org\",\"fn\\\\.amba\\\\.host\",\"forgot\\\\.her\\\\.name\",\"forgot\\\\.his\\\\.name\",\"forks\\\\.wa\\\\.us\",\"fr\\\\.eu\\\\.org\",\"fra1\\\\-de\\\\.cloudjiffy\\\\.net\",\"frame\\\\.awenusercontent\\\\.com\",\"frame\\\\.claudeusercontent\\\\.com\",\"francecentral\\\\-01\\\\.azurewebsites\\\\.net\",\"francesouth\\\\-01\\\\.azurewebsites\\\\.net\",\"freetls\\\\.fastly\\\\.net\",\"frontend\\\\.encr\\\\.app\",\"fuchu\\\\.hiroshima\\\\.jp\",\"fuchu\\\\.tokyo\\\\.jp\",\"fuchu\\\\.toyama\\\\.jp\",\"fudai\\\\.iwate\\\\.jp\",\"fuefuki\\\\.yamanashi\\\\.jp\",\"fuji\\\\.shizuoka\\\\.jp\",\"fujieda\\\\.shizuoka\\\\.jp\",\"fujiidera\\\\.osaka\\\\.jp\",\"fujikawa\\\\.shizuoka\\\\.jp\",\"fujikawa\\\\.yamanashi\\\\.jp\",\"fujikawaguchiko\\\\.yamanashi\\\\.jp\",\"fujimi\\\\.nagano\\\\.jp\",\"fujimi\\\\.saitama\\\\.jp\",\"fujimino\\\\.saitama\\\\.jp\",\"fujinomiya\\\\.shizuoka\\\\.jp\",\"fujioka\\\\.gunma\\\\.jp\",\"fujisato\\\\.akita\\\\.jp\",\"fujisawa\\\\.iwate\\\\.jp\",\"fujisawa\\\\.kanagawa\\\\.jp\",\"fujishiro\\\\.ibaraki\\\\.jp\",\"fujiyoshida\\\\.yamanashi\\\\.jp\",\"fukagawa\\\\.hokkaido\\\\.jp\",\"fukaya\\\\.saitama\\\\.jp\",\"fukuchi\\\\.fukuoka\\\\.jp\",\"fukuchiyama\\\\.kyoto\\\\.jp\",\"fukudomi\\\\.saga\\\\.jp\",\"fukui\\\\.fukui\\\\.jp\",\"fukumitsu\\\\.toyama\\\\.jp\",\"fukuroi\\\\.shizuoka\\\\.jp\",\"fukusaki\\\\.hyogo\\\\.jp\",\"fukushima\\\\.fukushima\\\\.jp\",\"fukushima\\\\.hokkaido\\\\.jp\",\"fukuyama\\\\.hiroshima\\\\.jp\",\"funabashi\\\\.chiba\\\\.jp\",\"funagata\\\\.yamagata\\\\.jp\",\"funahashi\\\\.toyama\\\\.jp\",\"furano\\\\.hokkaido\\\\.jp\",\"furubira\\\\.hokkaido\\\\.jp\",\"furudono\\\\.fukushima\\\\.jp\",\"furukawa\\\\.miyagi\\\\.jp\",\"fuso\\\\.aichi\\\\.jp\",\"fussa\\\\.tokyo\\\\.jp\",\"futaba\\\\.fukushima\\\\.jp\",\"futsu\\\\.nagasaki\\\\.jp\",\"futtsu\\\\.chiba\\\\.jp\",\"gamagori\\\\.aichi\\\\.jp\",\"gamo\\\\.shiga\\\\.jp\",\"gcp\\\\.databricksapps\\\\.com\",\"gehirn\\\\.ne\\\\.jp\",\"geisei\\\\.kochi\\\\.jp\",\"gen\\\\.mi\\\\.us\",\"genkai\\\\.saga\\\\.jp\",\"germanynorth\\\\-01\\\\.azurewebsites\\\\.net\",\"germanywestcentral\\\\-01\\\\.azurewebsites\\\\.net\",\"gh\\\\.srv\\\\.us\",\"gifu\\\\.gifu\\\\.jp\",\"gig\\\\-harbor\\\\.wa\\\\.us\",\"ginan\\\\.gifu\\\\.jp\",\"ginowan\\\\.okinawa\\\\.jp\",\"ginoza\\\\.okinawa\\\\.jp\",\"git\\\\-pages\\\\.rit\\\\.edu\",\"gl\\\\.srv\\\\.us\",\"glug\\\\.org\\\\.uk\",\"go\\\\.amba\\\\.host\",\"go\\\\.biz\\\\.ng\",\"go\\\\.dyndns\\\\.org\",\"go\\\\.gov\\\\.br\",\"go\\\\.leg\\\\.br\",\"gobo\\\\.wakayama\\\\.jp\",\"godo\\\\.gifu\\\\.jp\",\"gojome\\\\.akita\\\\.jp\",\"gokase\\\\.miyazaki\\\\.jp\",\"gonohe\\\\.aomori\\\\.jp\",\"gose\\\\.nara\\\\.jp\",\"gosen\\\\.niigata\\\\.jp\",\"goshiki\\\\.hyogo\\\\.jp\",\"gotemba\\\\.shizuoka\\\\.jp\",\"goto\\\\.nagasaki\\\\.jp\",\"gotsu\\\\.shimane\\\\.jp\",\"gov\\\\.nc\\\\.tr\",\"gr\\\\.eu\\\\.org\",\"griw\\\\.gov\\\\.pl\",\"gs\\\\.aa\\\\.no\",\"gs\\\\.ah\\\\.no\",\"gs\\\\.bu\\\\.no\",\"gs\\\\.fm\\\\.no\",\"gs\\\\.hl\\\\.no\",\"gs\\\\.hm\\\\.no\",\"gs\\\\.jan\\\\-mayen\\\\.no\",\"gs\\\\.mr\\\\.no\",\"gs\\\\.nl\\\\.no\",\"gs\\\\.nt\\\\.no\",\"gs\\\\.of\\\\.no\",\"gs\\\\.ol\\\\.no\",\"gs\\\\.oslo\\\\.no\",\"gs\\\\.rl\\\\.no\",\"gs\\\\.sf\\\\.no\",\"gs\\\\.st\\\\.no\",\"gs\\\\.svalbard\\\\.no\",\"gs\\\\.tm\\\\.no\",\"gs\\\\.tr\\\\.no\",\"gs\\\\.va\\\\.no\",\"gs\\\\.vf\\\\.no\",\"gujo\\\\.gifu\\\\.jp\",\"gushikami\\\\.okinawa\\\\.jp\",\"gyokuto\\\\.kumamoto\\\\.jp\",\"habikino\\\\.osaka\\\\.jp\",\"haboro\\\\.hokkaido\\\\.jp\",\"hachijo\\\\.tokyo\\\\.jp\",\"hachinohe\\\\.aomori\\\\.jp\",\"hachioji\\\\.tokyo\\\\.jp\",\"hachirogata\\\\.akita\\\\.jp\",\"hadano\\\\.kanagawa\\\\.jp\",\"haebaru\\\\.okinawa\\\\.jp\",\"haga\\\\.tochigi\\\\.jp\",\"hagi\\\\.yamaguchi\\\\.jp\",\"haibara\\\\.shizuoka\\\\.jp\",\"hakata\\\\.fukuoka\\\\.jp\",\"hakodate\\\\.hokkaido\\\\.jp\",\"hakone\\\\.kanagawa\\\\.jp\",\"hakuba\\\\.nagano\\\\.jp\",\"hakui\\\\.ishikawa\\\\.jp\",\"hakusan\\\\.ishikawa\\\\.jp\",\"hamada\\\\.shimane\\\\.jp\",\"hamamatsu\\\\.shizuoka\\\\.jp\",\"hamatama\\\\.saga\\\\.jp\",\"hamatonbetsu\\\\.hokkaido\\\\.jp\",\"hamura\\\\.tokyo\\\\.jp\",\"hanamaki\\\\.iwate\\\\.jp\",\"hanamigawa\\\\.chiba\\\\.jp\",\"hanawa\\\\.fukushima\\\\.jp\",\"handa\\\\.aichi\\\\.jp\",\"hannan\\\\.osaka\\\\.jp\",\"hanno\\\\.saitama\\\\.jp\",\"hanyu\\\\.saitama\\\\.jp\",\"happou\\\\.akita\\\\.jp\",\"hara\\\\.nagano\\\\.jp\",\"harima\\\\.hyogo\\\\.jp\",\"hasama\\\\.oita\\\\.jp\",\"hasami\\\\.nagasaki\\\\.jp\",\"hashikami\\\\.aomori\\\\.jp\",\"hashima\\\\.gifu\\\\.jp\",\"hashimoto\\\\.wakayama\\\\.jp\",\"hasuda\\\\.saitama\\\\.jp\",\"hatogaya\\\\.saitama\\\\.jp\",\"hatoyama\\\\.saitama\\\\.jp\",\"hatsukaichi\\\\.hiroshima\\\\.jp\",\"hayakawa\\\\.yamanashi\\\\.jp\",\"hayashima\\\\.okayama\\\\.jp\",\"hazu\\\\.aichi\\\\.jp\",\"hb\\\\.cldmail\\\\.ru\",\"heguri\\\\.nara\\\\.jp\",\"hekinan\\\\.aichi\\\\.jp\",\"heroy\\\\.more\\\\-og\\\\-romsdal\\\\.no\",\"heroy\\\\.nordland\\\\.no\",\"her\\u00f8y\\\\.m\\u00f8re\\\\-og\\\\-romsdal\\\\.no\",\"her\\u00f8y\\\\.nordland\\\\.no\",\"hichiso\\\\.gifu\\\\.jp\",\"hida\\\\.gifu\\\\.jp\",\"hidaka\\\\.hokkaido\\\\.jp\",\"hidaka\\\\.kochi\\\\.jp\",\"hidaka\\\\.saitama\\\\.jp\",\"hidaka\\\\.wakayama\\\\.jp\",\"higashi\\\\.fukuoka\\\\.jp\",\"higashi\\\\.fukushima\\\\.jp\",\"higashi\\\\.okinawa\\\\.jp\",\"higashiagatsuma\\\\.gunma\\\\.jp\",\"higashichichibu\\\\.saitama\\\\.jp\",\"higashihiroshima\\\\.hiroshima\\\\.jp\",\"higashiizu\\\\.shizuoka\\\\.jp\",\"higashiizumo\\\\.shimane\\\\.jp\",\"higashikagawa\\\\.kagawa\\\\.jp\",\"higashikagura\\\\.hokkaido\\\\.jp\",\"higashikawa\\\\.hokkaido\\\\.jp\",\"higashikurume\\\\.tokyo\\\\.jp\",\"higashimatsushima\\\\.miyagi\\\\.jp\",\"higashimatsuyama\\\\.saitama\\\\.jp\",\"higashimurayama\\\\.tokyo\\\\.jp\",\"higashinaruse\\\\.akita\\\\.jp\",\"higashine\\\\.yamagata\\\\.jp\",\"higashiomi\\\\.shiga\\\\.jp\",\"higashiosaka\\\\.osaka\\\\.jp\",\"higashishirakawa\\\\.gifu\\\\.jp\",\"higashisumiyoshi\\\\.osaka\\\\.jp\",\"higashitsuno\\\\.kochi\\\\.jp\",\"higashiura\\\\.aichi\\\\.jp\",\"higashiyama\\\\.kyoto\\\\.jp\",\"higashiyamato\\\\.tokyo\\\\.jp\",\"higashiyodogawa\\\\.osaka\\\\.jp\",\"higashiyoshino\\\\.nara\\\\.jp\",\"hiji\\\\.oita\\\\.jp\",\"hikari\\\\.yamaguchi\\\\.jp\",\"hikawa\\\\.shimane\\\\.jp\",\"hikimi\\\\.shimane\\\\.jp\",\"hikone\\\\.shiga\\\\.jp\",\"himeji\\\\.hyogo\\\\.jp\",\"himeshima\\\\.oita\\\\.jp\",\"himi\\\\.toyama\\\\.jp\",\"hino\\\\.tokyo\\\\.jp\",\"hino\\\\.tottori\\\\.jp\",\"hinode\\\\.tokyo\\\\.jp\",\"hinohara\\\\.tokyo\\\\.jp\",\"hioki\\\\.kagoshima\\\\.jp\",\"hirado\\\\.nagasaki\\\\.jp\",\"hiraizumi\\\\.iwate\\\\.jp\",\"hirakata\\\\.osaka\\\\.jp\",\"hiranai\\\\.aomori\\\\.jp\",\"hirara\\\\.okinawa\\\\.jp\",\"hirata\\\\.fukushima\\\\.jp\",\"hiratsuka\\\\.kanagawa\\\\.jp\",\"hiraya\\\\.nagano\\\\.jp\",\"hirogawa\\\\.wakayama\\\\.jp\",\"hirokawa\\\\.fukuoka\\\\.jp\",\"hirono\\\\.fukushima\\\\.jp\",\"hirono\\\\.iwate\\\\.jp\",\"hiroo\\\\.hokkaido\\\\.jp\",\"hirosaki\\\\.aomori\\\\.jp\",\"hisayama\\\\.fukuoka\\\\.jp\",\"hita\\\\.oita\\\\.jp\",\"hitachi\\\\.ibaraki\\\\.jp\",\"hitachinaka\\\\.ibaraki\\\\.jp\",\"hitachiomiya\\\\.ibaraki\\\\.jp\",\"hitachiota\\\\.ibaraki\\\\.jp\",\"hizen\\\\.saga\\\\.jp\",\"hofu\\\\.yamaguchi\\\\.jp\",\"hokuryu\\\\.hokkaido\\\\.jp\",\"hokuto\\\\.hokkaido\\\\.jp\",\"hokuto\\\\.yamanashi\\\\.jp\",\"home\\\\.dyndns\\\\.org\",\"honai\\\\.ehime\\\\.jp\",\"honbetsu\\\\.hokkaido\\\\.jp\",\"hongo\\\\.hiroshima\\\\.jp\",\"honjo\\\\.akita\\\\.jp\",\"honjo\\\\.saitama\\\\.jp\",\"honjyo\\\\.akita\\\\.jp\",\"hoquiam\\\\.wa\\\\.us\",\"horokanai\\\\.hokkaido\\\\.jp\",\"horonobe\\\\.hokkaido\\\\.jp\",\"hosting\\\\.agentlab\\\\.page\",\"hosting\\\\.agentlab\\\\.run\",\"hr\\\\.eu\\\\.org\",\"hu\\\\.eu\\\\.org\",\"hyuga\\\\.miyazaki\\\\.jp\",\"ibara\\\\.okayama\\\\.jp\",\"ibaraki\\\\.ibaraki\\\\.jp\",\"ibaraki\\\\.osaka\\\\.jp\",\"ibigawa\\\\.gifu\\\\.jp\",\"ic\\\\.gov\\\\.pl\",\"ichiba\\\\.tokushima\\\\.jp\",\"ichihara\\\\.chiba\\\\.jp\",\"ichikai\\\\.tochigi\\\\.jp\",\"ichikawa\\\\.chiba\\\\.jp\",\"ichikawa\\\\.hyogo\\\\.jp\",\"ichikawamisato\\\\.yamanashi\\\\.jp\",\"ichinohe\\\\.iwate\\\\.jp\",\"ichinomiya\\\\.aichi\\\\.jp\",\"ichinomiya\\\\.chiba\\\\.jp\",\"ichinoseki\\\\.iwate\\\\.jp\",\"id\\\\.firewalledreplit\\\\.co\",\"id\\\\.forgerock\\\\.io\",\"id\\\\.repl\\\\.co\",\"id\\\\.replit\\\\.app\",\"ide\\\\.kyoto\\\\.jp\",\"ie\\\\.eu\\\\.org\",\"iheya\\\\.okinawa\\\\.jp\",\"iida\\\\.nagano\\\\.jp\",\"iide\\\\.yamagata\\\\.jp\",\"iijima\\\\.nagano\\\\.jp\",\"iitate\\\\.fukushima\\\\.jp\",\"iiyama\\\\.nagano\\\\.jp\",\"iizuka\\\\.fukuoka\\\\.jp\",\"iizuna\\\\.nagano\\\\.jp\",\"ikaruga\\\\.nara\\\\.jp\",\"ikata\\\\.ehime\\\\.jp\",\"ikawa\\\\.akita\\\\.jp\",\"ikeda\\\\.fukui\\\\.jp\",\"ikeda\\\\.gifu\\\\.jp\",\"ikeda\\\\.hokkaido\\\\.jp\",\"ikeda\\\\.nagano\\\\.jp\",\"ikeda\\\\.osaka\\\\.jp\",\"iki\\\\.nagasaki\\\\.jp\",\"ikoma\\\\.nara\\\\.jp\",\"ikusaka\\\\.nagano\\\\.jp\",\"il\\\\-central\\\\-1\\\\.elasticbeanstalk\\\\.com\",\"il\\\\.eu\\\\.org\",\"imabari\\\\.ehime\\\\.jp\",\"imakane\\\\.hokkaido\\\\.jp\",\"imari\\\\.saga\\\\.jp\",\"imizu\\\\.toyama\\\\.jp\",\"in\\\\.eu\\\\.org\",\"in\\\\.ngrok\\\\.io\",\"ina\\\\.ibaraki\\\\.jp\",\"ina\\\\.nagano\\\\.jp\",\"ina\\\\.saitama\\\\.jp\",\"inabe\\\\.mie\\\\.jp\",\"inagawa\\\\.hyogo\\\\.jp\",\"inagi\\\\.tokyo\\\\.jp\",\"inami\\\\.toyama\\\\.jp\",\"inami\\\\.wakayama\\\\.jp\",\"inashiki\\\\.ibaraki\\\\.jp\",\"inatsuki\\\\.fukuoka\\\\.jp\",\"inawashiro\\\\.fukushima\\\\.jp\",\"inazawa\\\\.aichi\\\\.jp\",\"indiasouthcentral\\\\-01\\\\.azurewebsites\\\\.net\",\"indonesiacentral\\\\-01\\\\.azurewebsites\\\\.net\",\"ine\\\\.kyoto\\\\.jp\",\"ino\\\\.kochi\\\\.jp\",\"instance\\\\.datadetect\\\\.com\",\"instances\\\\.spawn\\\\.cc\",\"int\\\\.eu\\\\.org\",\"inuyama\\\\.aichi\\\\.jp\",\"inzai\\\\.chiba\\\\.jp\",\"ip\\\\.linodeusercontent\\\\.com\",\"ipdisk\\\\.co\\\\.kr\",\"ipfs\\\\.nftstorage\\\\.link\",\"ipfs\\\\.storacha\\\\.link\",\"ipfs\\\\.w3s\\\\.link\",\"iran\\\\.liara\\\\.run\",\"iruma\\\\.saitama\\\\.jp\",\"is\\\\.eu\\\\.org\",\"is\\\\.gov\\\\.pl\",\"is\\\\.here\\\\.io\",\"isa\\\\.kagoshima\\\\.jp\",\"isahaya\\\\.nagasaki\\\\.jp\",\"ise\\\\.mie\\\\.jp\",\"isehara\\\\.kanagawa\\\\.jp\",\"isen\\\\.kagoshima\\\\.jp\",\"isesaki\\\\.gunma\\\\.jp\",\"ishigaki\\\\.okinawa\\\\.jp\",\"ishikari\\\\.hokkaido\\\\.jp\",\"ishikawa\\\\.fukushima\\\\.jp\",\"ishikawa\\\\.okinawa\\\\.jp\",\"ishinomaki\\\\.miyagi\\\\.jp\",\"israelcentral\\\\-01\\\\.azurewebsites\\\\.net\",\"israelnorthwest\\\\-01\\\\.azurewebsites\\\\.net\",\"isshiki\\\\.aichi\\\\.jp\",\"isumi\\\\.chiba\\\\.jp\",\"it1\\\\.jenv\\\\-aruba\\\\.cloud\",\"it\\\\.eu\\\\.org\",\"itabashi\\\\.tokyo\\\\.jp\",\"itako\\\\.ibaraki\\\\.jp\",\"itakura\\\\.gunma\\\\.jp\",\"italynorth\\\\-01\\\\.azurewebsites\\\\.net\",\"itami\\\\.hyogo\\\\.jp\",\"itano\\\\.tokushima\\\\.jp\",\"itayanagi\\\\.aomori\\\\.jp\",\"ito\\\\.shizuoka\\\\.jp\",\"itoigawa\\\\.niigata\\\\.jp\",\"itoman\\\\.okinawa\\\\.jp\",\"ivory\\\\.ne\\\\.jp\",\"iwade\\\\.wakayama\\\\.jp\",\"iwafune\\\\.tochigi\\\\.jp\",\"iwaizumi\\\\.iwate\\\\.jp\",\"iwaki\\\\.fukushima\\\\.jp\",\"iwakuni\\\\.yamaguchi\\\\.jp\",\"iwakura\\\\.aichi\\\\.jp\",\"iwama\\\\.ibaraki\\\\.jp\",\"iwamizawa\\\\.hokkaido\\\\.jp\",\"iwanai\\\\.hokkaido\\\\.jp\",\"iwanuma\\\\.miyagi\\\\.jp\",\"iwata\\\\.shizuoka\\\\.jp\",\"iwate\\\\.iwate\\\\.jp\",\"iwatsuki\\\\.saitama\\\\.jp\",\"iyo\\\\.ehime\\\\.jp\",\"izena\\\\.okinawa\\\\.jp\",\"izu\\\\.shizuoka\\\\.jp\",\"izumi\\\\.kagoshima\\\\.jp\",\"izumi\\\\.osaka\\\\.jp\",\"izumiotsu\\\\.osaka\\\\.jp\",\"izumisano\\\\.osaka\\\\.jp\",\"izumizaki\\\\.fukushima\\\\.jp\",\"izumo\\\\.shimane\\\\.jp\",\"izumozaki\\\\.niigata\\\\.jp\",\"izunokuni\\\\.shizuoka\\\\.jp\",\"j\\\\.scaleforce\\\\.net\",\"japaneast\\\\-01\\\\.azurewebsites\\\\.net\",\"japanwest\\\\-01\\\\.azurewebsites\\\\.net\",\"jc\\\\.neen\\\\.it\",\"jcloud\\\\-ver\\\\-jpc\\\\.ik\\\\-server\\\\.com\",\"jcloud\\\\.ik\\\\-server\\\\.com\",\"jed\\\\.wafaicloud\\\\.com\",\"jelastic\\\\.dogado\\\\.eu\",\"jelastic\\\\.saveincloud\\\\.net\",\"jinsekikogen\\\\.hiroshima\\\\.jp\",\"jioindiacentral\\\\-01\\\\.azurewebsites\\\\.net\",\"jioindiawest\\\\-01\\\\.azurewebsites\\\\.net\",\"jls\\\\-sto1\\\\.elastx\\\\.net\",\"jls\\\\-sto2\\\\.elastx\\\\.net\",\"jls\\\\-sto3\\\\.elastx\\\\.net\",\"joboji\\\\.iwate\\\\.jp\",\"joetsu\\\\.niigata\\\\.jp\",\"johana\\\\.toyama\\\\.jp\",\"joso\\\\.ibaraki\\\\.jp\",\"joyo\\\\.kyoto\\\\.jp\",\"jp\\\\.eu\\\\.org\",\"jp\\\\.ngrok\\\\.io\",\"js\\\\.wpenginepowered\\\\.com\",\"k12\\\\.ak\\\\.us\",\"k12\\\\.al\\\\.us\",\"k12\\\\.ar\\\\.us\",\"k12\\\\.as\\\\.us\",\"k12\\\\.az\\\\.us\",\"k12\\\\.ca\\\\.us\",\"k12\\\\.co\\\\.us\",\"k12\\\\.ct\\\\.us\",\"k12\\\\.dc\\\\.us\",\"k12\\\\.fl\\\\.us\",\"k12\\\\.ga\\\\.us\",\"k12\\\\.gu\\\\.us\",\"k12\\\\.ia\\\\.us\",\"k12\\\\.id\\\\.us\",\"k12\\\\.il\\\\.us\",\"k12\\\\.in\\\\.us\",\"k12\\\\.ks\\\\.us\",\"k12\\\\.ky\\\\.us\",\"k12\\\\.la\\\\.us\",\"k12\\\\.ma\\\\.us\",\"k12\\\\.md\\\\.us\",\"k12\\\\.me\\\\.us\",\"k12\\\\.mi\\\\.us\",\"k12\\\\.mn\\\\.us\",\"k12\\\\.mo\\\\.us\",\"k12\\\\.ms\\\\.us\",\"k12\\\\.mt\\\\.us\",\"k12\\\\.nc\\\\.us\",\"k12\\\\.ne\\\\.us\",\"k12\\\\.nh\\\\.us\",\"k12\\\\.nj\\\\.us\",\"k12\\\\.nm\\\\.us\",\"k12\\\\.nv\\\\.us\",\"k12\\\\.ny\\\\.us\",\"k12\\\\.oh\\\\.us\",\"k12\\\\.ok\\\\.us\",\"k12\\\\.or\\\\.us\",\"k12\\\\.pa\\\\.us\",\"k12\\\\.pr\\\\.us\",\"k12\\\\.sc\\\\.us\",\"k12\\\\.tn\\\\.us\",\"k12\\\\.tx\\\\.us\",\"k12\\\\.ut\\\\.us\",\"k12\\\\.va\\\\.us\",\"k12\\\\.vi\\\\.us\",\"k12\\\\.vt\\\\.us\",\"k12\\\\.wa\\\\.us\",\"k12\\\\.wi\\\\.us\",\"k12\\\\.wy\\\\.us\",\"k8s\\\\.scw\\\\.cloud\",\"kadena\\\\.okinawa\\\\.jp\",\"kadogawa\\\\.miyazaki\\\\.jp\",\"kadoma\\\\.osaka\\\\.jp\",\"kaga\\\\.ishikawa\\\\.jp\",\"kagami\\\\.kochi\\\\.jp\",\"kagamiishi\\\\.fukushima\\\\.jp\",\"kagamino\\\\.okayama\\\\.jp\",\"kagoshima\\\\.kagoshima\\\\.jp\",\"kaho\\\\.fukuoka\\\\.jp\",\"kahoku\\\\.ishikawa\\\\.jp\",\"kahoku\\\\.yamagata\\\\.jp\",\"kai\\\\.yamanashi\\\\.jp\",\"kainan\\\\.tokushima\\\\.jp\",\"kainan\\\\.wakayama\\\\.jp\",\"kaisei\\\\.kanagawa\\\\.jp\",\"kaita\\\\.hiroshima\\\\.jp\",\"kaizuka\\\\.osaka\\\\.jp\",\"kakamigahara\\\\.gifu\\\\.jp\",\"kakegawa\\\\.shizuoka\\\\.jp\",\"kakinoki\\\\.shimane\\\\.jp\",\"kakogawa\\\\.hyogo\\\\.jp\",\"kakuda\\\\.miyagi\\\\.jp\",\"kamagaya\\\\.chiba\\\\.jp\",\"kamaishi\\\\.iwate\\\\.jp\",\"kamakura\\\\.kanagawa\\\\.jp\",\"kameoka\\\\.kyoto\\\\.jp\",\"kameyama\\\\.mie\\\\.jp\",\"kami\\\\.kochi\\\\.jp\",\"kami\\\\.miyagi\\\\.jp\",\"kamiamakusa\\\\.kumamoto\\\\.jp\",\"kamifurano\\\\.hokkaido\\\\.jp\",\"kamigori\\\\.hyogo\\\\.jp\",\"kamiichi\\\\.toyama\\\\.jp\",\"kamiizumi\\\\.saitama\\\\.jp\",\"kamijima\\\\.ehime\\\\.jp\",\"kamikawa\\\\.hokkaido\\\\.jp\",\"kamikawa\\\\.hyogo\\\\.jp\",\"kamikawa\\\\.saitama\\\\.jp\",\"kamikitayama\\\\.nara\\\\.jp\",\"kamikoani\\\\.akita\\\\.jp\",\"kamimine\\\\.saga\\\\.jp\",\"kaminokawa\\\\.tochigi\\\\.jp\",\"kaminoyama\\\\.yamagata\\\\.jp\",\"kamioka\\\\.akita\\\\.jp\",\"kamisato\\\\.saitama\\\\.jp\",\"kamishihoro\\\\.hokkaido\\\\.jp\",\"kamisu\\\\.ibaraki\\\\.jp\",\"kamisunagawa\\\\.hokkaido\\\\.jp\",\"kamitonda\\\\.wakayama\\\\.jp\",\"kamitsue\\\\.oita\\\\.jp\",\"kamo\\\\.kyoto\\\\.jp\",\"kamo\\\\.niigata\\\\.jp\",\"kamoenai\\\\.hokkaido\\\\.jp\",\"kamogawa\\\\.chiba\\\\.jp\",\"kanan\\\\.osaka\\\\.jp\",\"kanazawa\\\\.ishikawa\\\\.jp\",\"kanegasaki\\\\.iwate\\\\.jp\",\"kaneyama\\\\.fukushima\\\\.jp\",\"kaneyama\\\\.yamagata\\\\.jp\",\"kani\\\\.gifu\\\\.jp\",\"kanie\\\\.aichi\\\\.jp\",\"kanmaki\\\\.nara\\\\.jp\",\"kanna\\\\.gunma\\\\.jp\",\"kannami\\\\.shizuoka\\\\.jp\",\"kanonji\\\\.kagawa\\\\.jp\",\"kanoya\\\\.kagoshima\\\\.jp\",\"kanra\\\\.gunma\\\\.jp\",\"kanuma\\\\.tochigi\\\\.jp\",\"kanzaki\\\\.saga\\\\.jp\",\"karasuyama\\\\.tochigi\\\\.jp\",\"karatsu\\\\.saga\\\\.jp\",\"kariwa\\\\.niigata\\\\.jp\",\"kariya\\\\.aichi\\\\.jp\",\"karuizawa\\\\.nagano\\\\.jp\",\"karumai\\\\.iwate\\\\.jp\",\"kasahara\\\\.gifu\\\\.jp\",\"kasai\\\\.hyogo\\\\.jp\",\"kasama\\\\.ibaraki\\\\.jp\",\"kasamatsu\\\\.gifu\\\\.jp\",\"kasaoka\\\\.okayama\\\\.jp\",\"kashiba\\\\.nara\\\\.jp\",\"kashihara\\\\.nara\\\\.jp\",\"kashima\\\\.ibaraki\\\\.jp\",\"kashima\\\\.saga\\\\.jp\",\"kashiwa\\\\.chiba\\\\.jp\",\"kashiwara\\\\.osaka\\\\.jp\",\"kashiwazaki\\\\.niigata\\\\.jp\",\"kasuga\\\\.fukuoka\\\\.jp\",\"kasuga\\\\.hyogo\\\\.jp\",\"kasugai\\\\.aichi\\\\.jp\",\"kasukabe\\\\.saitama\\\\.jp\",\"kasumigaura\\\\.ibaraki\\\\.jp\",\"kasuya\\\\.fukuoka\\\\.jp\",\"katagami\\\\.akita\\\\.jp\",\"katano\\\\.osaka\\\\.jp\",\"katashina\\\\.gunma\\\\.jp\",\"katori\\\\.chiba\\\\.jp\",\"katsuragi\\\\.nara\\\\.jp\",\"katsuragi\\\\.wakayama\\\\.jp\",\"katsushika\\\\.tokyo\\\\.jp\",\"katsuura\\\\.chiba\\\\.jp\",\"katsuyama\\\\.fukui\\\\.jp\",\"kawaba\\\\.gunma\\\\.jp\",\"kawachinagano\\\\.osaka\\\\.jp\",\"kawagoe\\\\.mie\\\\.jp\",\"kawagoe\\\\.saitama\\\\.jp\",\"kawaguchi\\\\.saitama\\\\.jp\",\"kawahara\\\\.tottori\\\\.jp\",\"kawai\\\\.iwate\\\\.jp\",\"kawai\\\\.nara\\\\.jp\",\"kawajima\\\\.saitama\\\\.jp\",\"kawakami\\\\.nagano\\\\.jp\",\"kawakami\\\\.nara\\\\.jp\",\"kawakita\\\\.ishikawa\\\\.jp\",\"kawamata\\\\.fukushima\\\\.jp\",\"kawaminami\\\\.miyazaki\\\\.jp\",\"kawanabe\\\\.kagoshima\\\\.jp\",\"kawanehon\\\\.shizuoka\\\\.jp\",\"kawanishi\\\\.hyogo\\\\.jp\",\"kawanishi\\\\.nara\\\\.jp\",\"kawanishi\\\\.yamagata\\\\.jp\",\"kawara\\\\.fukuoka\\\\.jp\",\"kawasaki\\\\.miyagi\\\\.jp\",\"kawatana\\\\.nagasaki\\\\.jp\",\"kawaue\\\\.gifu\\\\.jp\",\"kawazu\\\\.shizuoka\\\\.jp\",\"kayabe\\\\.hokkaido\\\\.jp\",\"kazo\\\\.saitama\\\\.jp\",\"kazuno\\\\.akita\\\\.jp\",\"keisen\\\\.fukuoka\\\\.jp\",\"kembuchi\\\\.hokkaido\\\\.jp\",\"keyport\\\\.wa\\\\.us\",\"kibichuo\\\\.okayama\\\\.jp\",\"kiho\\\\.mie\\\\.jp\",\"kihoku\\\\.ehime\\\\.jp\",\"kijo\\\\.miyazaki\\\\.jp\",\"kikonai\\\\.hokkaido\\\\.jp\",\"kikuchi\\\\.kumamoto\\\\.jp\",\"kikugawa\\\\.shizuoka\\\\.jp\",\"kimino\\\\.wakayama\\\\.jp\",\"kimitsu\\\\.chiba\\\\.jp\",\"kimobetsu\\\\.hokkaido\\\\.jp\",\"kin\\\\.okinawa\\\\.jp\",\"kingston\\\\.wa\\\\.us\",\"kinko\\\\.kagoshima\\\\.jp\",\"kinokawa\\\\.wakayama\\\\.jp\",\"kira\\\\.aichi\\\\.jp\",\"kiryu\\\\.gunma\\\\.jp\",\"kisarazu\\\\.chiba\\\\.jp\",\"kishiwada\\\\.osaka\\\\.jp\",\"kiso\\\\.nagano\\\\.jp\",\"kisofukushima\\\\.nagano\\\\.jp\",\"kisosaki\\\\.mie\\\\.jp\",\"kita\\\\.kyoto\\\\.jp\",\"kita\\\\.osaka\\\\.jp\",\"kita\\\\.tokyo\\\\.jp\",\"kitaaiki\\\\.nagano\\\\.jp\",\"kitaakita\\\\.akita\\\\.jp\",\"kitadaito\\\\.okinawa\\\\.jp\",\"kitagata\\\\.gifu\\\\.jp\",\"kitagata\\\\.saga\\\\.jp\",\"kitagawa\\\\.kochi\\\\.jp\",\"kitagawa\\\\.miyazaki\\\\.jp\",\"kitahata\\\\.saga\\\\.jp\",\"kitahiroshima\\\\.hokkaido\\\\.jp\",\"kitakami\\\\.iwate\\\\.jp\",\"kitakata\\\\.fukushima\\\\.jp\",\"kitakata\\\\.miyazaki\\\\.jp\",\"kitami\\\\.hokkaido\\\\.jp\",\"kitamoto\\\\.saitama\\\\.jp\",\"kitanakagusuku\\\\.okinawa\\\\.jp\",\"kitashiobara\\\\.fukushima\\\\.jp\",\"kitaura\\\\.miyazaki\\\\.jp\",\"kitayama\\\\.wakayama\\\\.jp\",\"kiwa\\\\.mie\\\\.jp\",\"kiyama\\\\.saga\\\\.jp\",\"kiyokawa\\\\.kanagawa\\\\.jp\",\"kiyosato\\\\.hokkaido\\\\.jp\",\"kiyose\\\\.tokyo\\\\.jp\",\"kiyosu\\\\.aichi\\\\.jp\",\"kizu\\\\.kyoto\\\\.jp\",\"kmpsp\\\\.gov\\\\.pl\",\"kobayashi\\\\.miyazaki\\\\.jp\",\"kochi\\\\.kochi\\\\.jp\",\"kodaira\\\\.tokyo\\\\.jp\",\"kofu\\\\.yamanashi\\\\.jp\",\"koga\\\\.fukuoka\\\\.jp\",\"koga\\\\.ibaraki\\\\.jp\",\"koganei\\\\.tokyo\\\\.jp\",\"koge\\\\.tottori\\\\.jp\",\"koka\\\\.shiga\\\\.jp\",\"kokonoe\\\\.oita\\\\.jp\",\"kokubunji\\\\.tokyo\\\\.jp\",\"komae\\\\.tokyo\\\\.jp\",\"komagane\\\\.nagano\\\\.jp\",\"komaki\\\\.aichi\\\\.jp\",\"komatsu\\\\.ishikawa\\\\.jp\",\"komatsushima\\\\.tokushima\\\\.jp\",\"komono\\\\.mie\\\\.jp\",\"komoro\\\\.nagano\\\\.jp\",\"konan\\\\.aichi\\\\.jp\",\"konan\\\\.shiga\\\\.jp\",\"konsulat\\\\.gov\\\\.pl\",\"koori\\\\.fukushima\\\\.jp\",\"koreacentral\\\\-01\\\\.azurewebsites\\\\.net\",\"koreasouth\\\\-01\\\\.azurewebsites\\\\.net\",\"koriyama\\\\.fukushima\\\\.jp\",\"koryo\\\\.nara\\\\.jp\",\"kosai\\\\.shizuoka\\\\.jp\",\"kosaka\\\\.akita\\\\.jp\",\"kosei\\\\.shiga\\\\.jp\",\"koshigaya\\\\.saitama\\\\.jp\",\"koshimizu\\\\.hokkaido\\\\.jp\",\"koshu\\\\.yamanashi\\\\.jp\",\"kosuge\\\\.yamanashi\\\\.jp\",\"kota\\\\.aichi\\\\.jp\",\"koto\\\\.shiga\\\\.jp\",\"koto\\\\.tokyo\\\\.jp\",\"kotohira\\\\.kagawa\\\\.jp\",\"kotoura\\\\.tottori\\\\.jp\",\"kouhoku\\\\.saga\\\\.jp\",\"kounosu\\\\.saitama\\\\.jp\",\"kouyama\\\\.kagoshima\\\\.jp\",\"kouzushima\\\\.tokyo\\\\.jp\",\"koya\\\\.wakayama\\\\.jp\",\"koza\\\\.wakayama\\\\.jp\",\"kozagawa\\\\.wakayama\\\\.jp\",\"kozaki\\\\.chiba\\\\.jp\",\"kppsp\\\\.gov\\\\.pl\",\"kr\\\\-naver\\\\-dev\\\\.ncloudstorage\\\\.com\",\"kr\\\\-naver\\\\.ncloudstorage\\\\.com\",\"kr\\\\-private\\\\.gov\\\\-ncloudstorage\\\\.com\",\"kr\\\\-private\\\\.ncloudstorage\\\\.com\",\"kr\\\\.eu\\\\.org\",\"kr\\\\.gov\\\\-ncloudstorage\\\\.com\",\"kr\\\\.ncloudstorage\\\\.com\",\"kuchinotsu\\\\.nagasaki\\\\.jp\",\"kudamatsu\\\\.yamaguchi\\\\.jp\",\"kudoyama\\\\.wakayama\\\\.jp\",\"kui\\\\.hiroshima\\\\.jp\",\"kuji\\\\.iwate\\\\.jp\",\"kuju\\\\.oita\\\\.jp\",\"kujukuri\\\\.chiba\\\\.jp\",\"kuki\\\\.saitama\\\\.jp\",\"kumagaya\\\\.saitama\\\\.jp\",\"kumakogen\\\\.ehime\\\\.jp\",\"kumamoto\\\\.kumamoto\\\\.jp\",\"kumano\\\\.hiroshima\\\\.jp\",\"kumano\\\\.mie\\\\.jp\",\"kumatori\\\\.osaka\\\\.jp\",\"kumejima\\\\.okinawa\\\\.jp\",\"kumenan\\\\.okayama\\\\.jp\",\"kumiyama\\\\.kyoto\\\\.jp\",\"kunigami\\\\.okinawa\\\\.jp\",\"kunimi\\\\.fukushima\\\\.jp\",\"kunisaki\\\\.oita\\\\.jp\",\"kunitachi\\\\.tokyo\\\\.jp\",\"kunitomi\\\\.miyazaki\\\\.jp\",\"kunneppu\\\\.hokkaido\\\\.jp\",\"kunohe\\\\.iwate\\\\.jp\",\"kurashiki\\\\.okayama\\\\.jp\",\"kurate\\\\.fukuoka\\\\.jp\",\"kure\\\\.hiroshima\\\\.jp\",\"kuriyama\\\\.hokkaido\\\\.jp\",\"kurobe\\\\.toyama\\\\.jp\",\"kurogi\\\\.fukuoka\\\\.jp\",\"kuroishi\\\\.aomori\\\\.jp\",\"kuroiso\\\\.tochigi\\\\.jp\",\"kuromatsunai\\\\.hokkaido\\\\.jp\",\"kurotaki\\\\.nara\\\\.jp\",\"kurume\\\\.fukuoka\\\\.jp\",\"kusatsu\\\\.gunma\\\\.jp\",\"kusatsu\\\\.shiga\\\\.jp\",\"kushima\\\\.miyazaki\\\\.jp\",\"kushimoto\\\\.wakayama\\\\.jp\",\"kushiro\\\\.hokkaido\\\\.jp\",\"kusu\\\\.oita\\\\.jp\",\"kutchan\\\\.hokkaido\\\\.jp\",\"kuwana\\\\.mie\\\\.jp\",\"kuzumaki\\\\.iwate\\\\.jp\",\"kwp\\\\.gov\\\\.pl\",\"kwpsp\\\\.gov\\\\.pl\",\"kyonan\\\\.chiba\\\\.jp\",\"kyotamba\\\\.kyoto\\\\.jp\",\"kyotanabe\\\\.kyoto\\\\.jp\",\"kyotango\\\\.kyoto\\\\.jp\",\"kyowa\\\\.akita\\\\.jp\",\"kyowa\\\\.hokkaido\\\\.jp\",\"kyuragi\\\\.saga\\\\.jp\",\"lg\\\\.biz\\\\.ng\",\"lib\\\\.ak\\\\.us\",\"lib\\\\.al\\\\.us\",\"lib\\\\.ar\\\\.us\",\"lib\\\\.as\\\\.us\",\"lib\\\\.az\\\\.us\",\"lib\\\\.ca\\\\.us\",\"lib\\\\.co\\\\.us\",\"lib\\\\.ct\\\\.us\",\"lib\\\\.dc\\\\.us\",\"lib\\\\.fl\\\\.us\",\"lib\\\\.ga\\\\.us\",\"lib\\\\.gu\\\\.us\",\"lib\\\\.hi\\\\.us\",\"lib\\\\.ia\\\\.us\",\"lib\\\\.id\\\\.us\",\"lib\\\\.il\\\\.us\",\"lib\\\\.in\\\\.us\",\"lib\\\\.ks\\\\.us\",\"lib\\\\.ky\\\\.us\",\"lib\\\\.la\\\\.us\",\"lib\\\\.ma\\\\.us\",\"lib\\\\.md\\\\.us\",\"lib\\\\.me\\\\.us\",\"lib\\\\.mi\\\\.us\",\"lib\\\\.mn\\\\.us\",\"lib\\\\.mo\\\\.us\",\"lib\\\\.mt\\\\.us\",\"lib\\\\.nc\\\\.us\",\"lib\\\\.ne\\\\.us\",\"lib\\\\.nh\\\\.us\",\"lib\\\\.nj\\\\.us\",\"lib\\\\.nm\\\\.us\",\"lib\\\\.nv\\\\.us\",\"lib\\\\.ny\\\\.us\",\"lib\\\\.oh\\\\.us\",\"lib\\\\.ok\\\\.us\",\"lib\\\\.or\\\\.us\",\"lib\\\\.pa\\\\.us\",\"lib\\\\.pr\\\\.us\",\"lib\\\\.ri\\\\.us\",\"lib\\\\.sc\\\\.us\",\"lib\\\\.sd\\\\.us\",\"lib\\\\.tn\\\\.us\",\"lib\\\\.tx\\\\.us\",\"lib\\\\.ut\\\\.us\",\"lib\\\\.va\\\\.us\",\"lib\\\\.vi\\\\.us\",\"lib\\\\.vt\\\\.us\",\"lib\\\\.wa\\\\.us\",\"lib\\\\.wi\\\\.us\",\"lib\\\\.wy\\\\.us\",\"lpg\\\\.objectstorage\\\\.ch\",\"lt\\\\.eu\\\\.org\",\"ltd\\\\.co\\\\.im\",\"lu\\\\.eu\\\\.org\",\"lug\\\\.org\\\\.uk\",\"lugs\\\\.org\\\\.uk\",\"lv\\\\.eu\\\\.org\",\"lynx\\\\.mythic\\\\-beasts\\\\.com\",\"ma\\\\.gov\\\\.br\",\"ma\\\\.leg\\\\.br\",\"machida\\\\.tokyo\\\\.jp\",\"maebashi\\\\.gunma\\\\.jp\",\"maibara\\\\.shiga\\\\.jp\",\"mail\\\\-box\\\\.ne\\\\.jp\",\"maizuru\\\\.kyoto\\\\.jp\",\"makinohara\\\\.shizuoka\\\\.jp\",\"makurazaki\\\\.kagoshima\\\\.jp\",\"malaysiawest\\\\-01\\\\.azurewebsites\\\\.net\",\"mamurogawa\\\\.yamagata\\\\.jp\",\"maniwa\\\\.okayama\\\\.jp\",\"manno\\\\.kagawa\\\\.jp\",\"map\\\\.fastly\\\\.net\",\"map\\\\.fastlylb\\\\.net\",\"marugame\\\\.kagawa\\\\.jp\",\"marumori\\\\.miyagi\\\\.jp\",\"masaki\\\\.ehime\\\\.jp\",\"mashike\\\\.hokkaido\\\\.jp\",\"mashiki\\\\.kumamoto\\\\.jp\",\"mashiko\\\\.tochigi\\\\.jp\",\"masuda\\\\.shimane\\\\.jp\",\"matsubara\\\\.osaka\\\\.jp\",\"matsubushi\\\\.saitama\\\\.jp\",\"matsuda\\\\.kanagawa\\\\.jp\",\"matsudo\\\\.chiba\\\\.jp\",\"matsue\\\\.shimane\\\\.jp\",\"matsukawa\\\\.nagano\\\\.jp\",\"matsumae\\\\.hokkaido\\\\.jp\",\"matsumoto\\\\.kagoshima\\\\.jp\",\"matsumoto\\\\.nagano\\\\.jp\",\"matsuno\\\\.ehime\\\\.jp\",\"matsusaka\\\\.mie\\\\.jp\",\"matsushige\\\\.tokushima\\\\.jp\",\"matsushima\\\\.miyagi\\\\.jp\",\"matsuura\\\\.nagasaki\\\\.jp\",\"matsuyama\\\\.ehime\\\\.jp\",\"matsuzaki\\\\.shizuoka\\\\.jp\",\"me\\\\-central\\\\-1\\\\.elasticbeanstalk\\\\.com\",\"me\\\\-south\\\\-1\\\\.elasticbeanstalk\\\\.com\",\"me\\\\.eu\\\\.org\",\"media\\\\.strapiapp\\\\.com\",\"meguro\\\\.tokyo\\\\.jp\",\"meiwa\\\\.gunma\\\\.jp\",\"meiwa\\\\.mie\\\\.jp\",\"members\\\\.linode\\\\.com\",\"mexicocentral\\\\-01\\\\.azurewebsites\\\\.net\",\"mg\\\\.gov\\\\.br\",\"mg\\\\.leg\\\\.br\",\"miasa\\\\.nagano\\\\.jp\",\"mibu\\\\.tochigi\\\\.jp\",\"midori\\\\.chiba\\\\.jp\",\"midori\\\\.gunma\\\\.jp\",\"mifune\\\\.kumamoto\\\\.jp\",\"mihama\\\\.aichi\\\\.jp\",\"mihama\\\\.chiba\\\\.jp\",\"mihama\\\\.fukui\\\\.jp\",\"mihama\\\\.mie\\\\.jp\",\"mihama\\\\.wakayama\\\\.jp\",\"mihara\\\\.hiroshima\\\\.jp\",\"mihara\\\\.kochi\\\\.jp\",\"miharu\\\\.fukushima\\\\.jp\",\"miho\\\\.ibaraki\\\\.jp\",\"mikasa\\\\.hokkaido\\\\.jp\",\"mikawa\\\\.yamagata\\\\.jp\",\"miki\\\\.hyogo\\\\.jp\",\"mima\\\\.tokushima\\\\.jp\",\"mimata\\\\.miyazaki\\\\.jp\",\"minakami\\\\.gunma\\\\.jp\",\"minamata\\\\.kumamoto\\\\.jp\",\"minami\\\\-alps\\\\.yamanashi\\\\.jp\",\"minami\\\\.fukuoka\\\\.jp\",\"minami\\\\.kyoto\\\\.jp\",\"minami\\\\.tokushima\\\\.jp\",\"minamiaiki\\\\.nagano\\\\.jp\",\"minamiashigara\\\\.kanagawa\\\\.jp\",\"minamiawaji\\\\.hyogo\\\\.jp\",\"minamiboso\\\\.chiba\\\\.jp\",\"minamidaito\\\\.okinawa\\\\.jp\",\"minamiechizen\\\\.fukui\\\\.jp\",\"minamifurano\\\\.hokkaido\\\\.jp\",\"minamiise\\\\.mie\\\\.jp\",\"minamiizu\\\\.shizuoka\\\\.jp\",\"minamimaki\\\\.nagano\\\\.jp\",\"minamiminowa\\\\.nagano\\\\.jp\",\"minamioguni\\\\.kumamoto\\\\.jp\",\"minamisanriku\\\\.miyagi\\\\.jp\",\"minamitane\\\\.kagoshima\\\\.jp\",\"minamiuonuma\\\\.niigata\\\\.jp\",\"minamiyamashiro\\\\.kyoto\\\\.jp\",\"minano\\\\.saitama\\\\.jp\",\"minato\\\\.osaka\\\\.jp\",\"minato\\\\.tokyo\\\\.jp\",\"mino\\\\.gifu\\\\.jp\",\"minobu\\\\.yamanashi\\\\.jp\",\"minoh\\\\.osaka\\\\.jp\",\"minokamo\\\\.gifu\\\\.jp\",\"minowa\\\\.nagano\\\\.jp\",\"mints\\\\.ne\\\\.jp\",\"misaki\\\\.okayama\\\\.jp\",\"misaki\\\\.osaka\\\\.jp\",\"misasa\\\\.tottori\\\\.jp\",\"misato\\\\.akita\\\\.jp\",\"misato\\\\.miyagi\\\\.jp\",\"misato\\\\.saitama\\\\.jp\",\"misato\\\\.shimane\\\\.jp\",\"misato\\\\.wakayama\\\\.jp\",\"misawa\\\\.aomori\\\\.jp\",\"mishima\\\\.fukushima\\\\.jp\",\"mishima\\\\.shizuoka\\\\.jp\",\"misugi\\\\.mie\\\\.jp\",\"mitaka\\\\.tokyo\\\\.jp\",\"mitake\\\\.gifu\\\\.jp\",\"mitane\\\\.akita\\\\.jp\",\"mito\\\\.ibaraki\\\\.jp\",\"mitou\\\\.yamaguchi\\\\.jp\",\"mitoyo\\\\.kagawa\\\\.jp\",\"mitsue\\\\.nara\\\\.jp\",\"mitsuke\\\\.niigata\\\\.jp\",\"miura\\\\.kanagawa\\\\.jp\",\"miyada\\\\.nagano\\\\.jp\",\"miyake\\\\.nara\\\\.jp\",\"miyako\\\\.fukuoka\\\\.jp\",\"miyako\\\\.iwate\\\\.jp\",\"miyakonojo\\\\.miyazaki\\\\.jp\",\"miyama\\\\.fukuoka\\\\.jp\",\"miyama\\\\.mie\\\\.jp\",\"miyashiro\\\\.saitama\\\\.jp\",\"miyawaka\\\\.fukuoka\\\\.jp\",\"miyazaki\\\\.miyazaki\\\\.jp\",\"miyazu\\\\.kyoto\\\\.jp\",\"miyoshi\\\\.aichi\\\\.jp\",\"miyoshi\\\\.hiroshima\\\\.jp\",\"miyoshi\\\\.saitama\\\\.jp\",\"miyoshi\\\\.tokushima\\\\.jp\",\"miyota\\\\.nagano\\\\.jp\",\"mizuho\\\\.tokyo\\\\.jp\",\"mizumaki\\\\.fukuoka\\\\.jp\",\"mizunami\\\\.gifu\\\\.jp\",\"mizusawa\\\\.iwate\\\\.jp\",\"mk\\\\.eu\\\\.org\",\"mobara\\\\.chiba\\\\.jp\",\"mochizuki\\\\.nagano\\\\.jp\",\"mock\\\\.pstmn\\\\.io\",\"moka\\\\.tochigi\\\\.jp\",\"mokuren\\\\.ne\\\\.jp\",\"mombetsu\\\\.hokkaido\\\\.jp\",\"moriguchi\\\\.osaka\\\\.jp\",\"morimachi\\\\.shizuoka\\\\.jp\",\"morioka\\\\.iwate\\\\.jp\",\"moriya\\\\.ibaraki\\\\.jp\",\"moriyama\\\\.shiga\\\\.jp\",\"moriyoshi\\\\.akita\\\\.jp\",\"morotsuka\\\\.miyazaki\\\\.jp\",\"moroyama\\\\.saitama\\\\.jp\",\"moseushi\\\\.hokkaido\\\\.jp\",\"motegi\\\\.tochigi\\\\.jp\",\"motobu\\\\.okinawa\\\\.jp\",\"motosu\\\\.gifu\\\\.jp\",\"motoyama\\\\.kochi\\\\.jp\",\"ms\\\\.gov\\\\.br\",\"ms\\\\.leg\\\\.br\",\"mt\\\\.eu\\\\.org\",\"mt\\\\.gov\\\\.br\",\"mt\\\\.leg\\\\.br\",\"mugi\\\\.tokushima\\\\.jp\",\"muika\\\\.niigata\\\\.jp\",\"mukawa\\\\.hokkaido\\\\.jp\",\"muko\\\\.kyoto\\\\.jp\",\"munakata\\\\.fukuoka\\\\.jp\",\"mup\\\\.gov\\\\.pl\",\"murakami\\\\.niigata\\\\.jp\",\"murata\\\\.miyagi\\\\.jp\",\"murayama\\\\.yamagata\\\\.jp\",\"muroran\\\\.hokkaido\\\\.jp\",\"muroto\\\\.kochi\\\\.jp\",\"mus\\\\.mi\\\\.us\",\"musashimurayama\\\\.tokyo\\\\.jp\",\"musashino\\\\.tokyo\\\\.jp\",\"mutsu\\\\.aomori\\\\.jp\",\"mutsuzawa\\\\.chiba\\\\.jp\",\"mw\\\\.gov\\\\.pl\",\"my\\\\.canva\\\\.site\",\"my\\\\.canvasite\\\\.cn\",\"my\\\\.eu\\\\.org\",\"mymailer\\\\.com\\\\.tw\",\"myoko\\\\.niigata\\\\.jp\",\"myspreadshop\\\\.co\\\\.uk\",\"myspreadshop\\\\.com\\\\.au\",\"mytabit\\\\.co\\\\.il\",\"nabari\\\\.mie\\\\.jp\",\"nachikatsuura\\\\.wakayama\\\\.jp\",\"nagahama\\\\.shiga\\\\.jp\",\"nagai\\\\.yamagata\\\\.jp\",\"nagano\\\\.nagano\\\\.jp\",\"naganohara\\\\.gunma\\\\.jp\",\"nagaoka\\\\.niigata\\\\.jp\",\"nagaokakyo\\\\.kyoto\\\\.jp\",\"nagara\\\\.chiba\\\\.jp\",\"nagareyama\\\\.chiba\\\\.jp\",\"nagasaki\\\\.nagasaki\\\\.jp\",\"nagasu\\\\.kumamoto\\\\.jp\",\"nagato\\\\.yamaguchi\\\\.jp\",\"nagatoro\\\\.saitama\\\\.jp\",\"nagawa\\\\.nagano\\\\.jp\",\"nagi\\\\.okayama\\\\.jp\",\"nagiso\\\\.nagano\\\\.jp\",\"nago\\\\.okinawa\\\\.jp\",\"naha\\\\.okinawa\\\\.jp\",\"nahari\\\\.kochi\\\\.jp\",\"naie\\\\.hokkaido\\\\.jp\",\"naka\\\\.hiroshima\\\\.jp\",\"naka\\\\.ibaraki\\\\.jp\",\"nakadomari\\\\.aomori\\\\.jp\",\"nakagawa\\\\.fukuoka\\\\.jp\",\"nakagawa\\\\.hokkaido\\\\.jp\",\"nakagawa\\\\.nagano\\\\.jp\",\"nakagawa\\\\.tokushima\\\\.jp\",\"nakagusuku\\\\.okinawa\\\\.jp\",\"nakagyo\\\\.kyoto\\\\.jp\",\"nakai\\\\.kanagawa\\\\.jp\",\"nakama\\\\.fukuoka\\\\.jp\",\"nakamichi\\\\.yamanashi\\\\.jp\",\"nakamura\\\\.kochi\\\\.jp\",\"nakaniikawa\\\\.toyama\\\\.jp\",\"nakano\\\\.nagano\\\\.jp\",\"nakano\\\\.tokyo\\\\.jp\",\"nakanojo\\\\.gunma\\\\.jp\",\"nakanoto\\\\.ishikawa\\\\.jp\",\"nakasatsunai\\\\.hokkaido\\\\.jp\",\"nakatane\\\\.kagoshima\\\\.jp\",\"nakatombetsu\\\\.hokkaido\\\\.jp\",\"nakatsugawa\\\\.gifu\\\\.jp\",\"nakayama\\\\.yamagata\\\\.jp\",\"nakijin\\\\.okinawa\\\\.jp\",\"namegata\\\\.ibaraki\\\\.jp\",\"namegawa\\\\.saitama\\\\.jp\",\"namerikawa\\\\.toyama\\\\.jp\",\"namie\\\\.fukushima\\\\.jp\",\"namikata\\\\.ehime\\\\.jp\",\"nanae\\\\.hokkaido\\\\.jp\",\"nanao\\\\.ishikawa\\\\.jp\",\"nanbu\\\\.tottori\\\\.jp\",\"nanbu\\\\.yamanashi\\\\.jp\",\"nango\\\\.fukushima\\\\.jp\",\"nanjo\\\\.okinawa\\\\.jp\",\"nankoku\\\\.kochi\\\\.jp\",\"nanmoku\\\\.gunma\\\\.jp\",\"nanporo\\\\.hokkaido\\\\.jp\",\"nantan\\\\.kyoto\\\\.jp\",\"nanto\\\\.toyama\\\\.jp\",\"nanyo\\\\.yamagata\\\\.jp\",\"naoshima\\\\.kagawa\\\\.jp\",\"nara\\\\.nara\\\\.jp\",\"narashino\\\\.chiba\\\\.jp\",\"narita\\\\.chiba\\\\.jp\",\"narusawa\\\\.yamanashi\\\\.jp\",\"naruto\\\\.tokushima\\\\.jp\",\"nasu\\\\.tochigi\\\\.jp\",\"nasushiobara\\\\.tochigi\\\\.jp\",\"natori\\\\.miyagi\\\\.jp\",\"nayoro\\\\.hokkaido\\\\.jp\",\"nemuro\\\\.hokkaido\\\\.jp\",\"nerima\\\\.tokyo\\\\.jp\",\"nes\\\\.akershus\\\\.no\",\"nes\\\\.buskerud\\\\.no\",\"net\\\\.eu\\\\.org\",\"newzealandnorth\\\\-01\\\\.azurewebsites\\\\.net\",\"neyagawa\\\\.osaka\\\\.jp\",\"ng\\\\.eu\\\\.org\",\"nh\\\\-serv\\\\.co\\\\.uk\",\"nichinan\\\\.miyazaki\\\\.jp\",\"nichinan\\\\.tottori\\\\.jp\",\"niigata\\\\.niigata\\\\.jp\",\"niihama\\\\.ehime\\\\.jp\",\"niikappu\\\\.hokkaido\\\\.jp\",\"niimi\\\\.okayama\\\\.jp\",\"niiza\\\\.saitama\\\\.jp\",\"nikaho\\\\.akita\\\\.jp\",\"niki\\\\.hokkaido\\\\.jp\",\"nikko\\\\.tochigi\\\\.jp\",\"ninohe\\\\.iwate\\\\.jp\",\"ninomiya\\\\.kanagawa\\\\.jp\",\"nirasaki\\\\.yamanashi\\\\.jp\",\"nishi\\\\.fukuoka\\\\.jp\",\"nishi\\\\.osaka\\\\.jp\",\"nishiaizu\\\\.fukushima\\\\.jp\",\"nishiarita\\\\.saga\\\\.jp\",\"nishiawakura\\\\.okayama\\\\.jp\",\"nishiazai\\\\.shiga\\\\.jp\",\"nishigo\\\\.fukushima\\\\.jp\",\"nishihara\\\\.kumamoto\\\\.jp\",\"nishihara\\\\.okinawa\\\\.jp\",\"nishiizu\\\\.shizuoka\\\\.jp\",\"nishikata\\\\.tochigi\\\\.jp\",\"nishikatsura\\\\.yamanashi\\\\.jp\",\"nishikawa\\\\.yamagata\\\\.jp\",\"nishimera\\\\.miyazaki\\\\.jp\",\"nishinomiya\\\\.hyogo\\\\.jp\",\"nishinoomote\\\\.kagoshima\\\\.jp\",\"nishinoshima\\\\.shimane\\\\.jp\",\"nishio\\\\.aichi\\\\.jp\",\"nishiokoppe\\\\.hokkaido\\\\.jp\",\"nishitosa\\\\.kochi\\\\.jp\",\"nishiwaki\\\\.hyogo\\\\.jp\",\"nisshin\\\\.aichi\\\\.jp\",\"niyodogawa\\\\.kochi\\\\.jp\",\"nl\\\\.eu\\\\.org\",\"no\\\\-ip\\\\.co\\\\.uk\",\"no\\\\.eu\\\\.org\",\"nobeoka\\\\.miyazaki\\\\.jp\",\"noboribetsu\\\\.hokkaido\\\\.jp\",\"noda\\\\.chiba\\\\.jp\",\"noda\\\\.iwate\\\\.jp\",\"nogata\\\\.fukuoka\\\\.jp\",\"nogi\\\\.tochigi\\\\.jp\",\"noheji\\\\.aomori\\\\.jp\",\"nomi\\\\.ishikawa\\\\.jp\",\"nonoichi\\\\.ishikawa\\\\.jp\",\"nordeste\\\\-idc\\\\.saveincloud\\\\.net\",\"northcentralus\\\\-01\\\\.azurewebsites\\\\.net\",\"northcentralusstage\\\\-01\\\\.azurewebsites\\\\.net\",\"northeastus5\\\\-01\\\\.azurewebsites\\\\.net\",\"northeurope\\\\-01\\\\.azurewebsites\\\\.net\",\"norwayeast\\\\-01\\\\.azurewebsites\\\\.net\",\"norwaywest\\\\-01\\\\.azurewebsites\\\\.net\",\"nose\\\\.osaka\\\\.jp\",\"nosegawa\\\\.nara\\\\.jp\",\"noshiro\\\\.akita\\\\.jp\",\"noto\\\\.ishikawa\\\\.jp\",\"notogawa\\\\.shiga\\\\.jp\",\"nozawaonsen\\\\.nagano\\\\.jp\",\"nsw\\\\.edu\\\\.au\",\"nt\\\\.edu\\\\.au\",\"numata\\\\.gunma\\\\.jp\",\"numata\\\\.hokkaido\\\\.jp\",\"numazu\\\\.shizuoka\\\\.jp\",\"nyuzen\\\\.toyama\\\\.jp\",\"nz\\\\.eu\\\\.org\",\"oamishirasato\\\\.chiba\\\\.jp\",\"oarai\\\\.ibaraki\\\\.jp\",\"obama\\\\.fukui\\\\.jp\",\"obama\\\\.nagasaki\\\\.jp\",\"obanazawa\\\\.yamagata\\\\.jp\",\"obihiro\\\\.hokkaido\\\\.jp\",\"obira\\\\.hokkaido\\\\.jp\",\"objects\\\\.lp\\\\.dev\",\"obu\\\\.aichi\\\\.jp\",\"obuse\\\\.nagano\\\\.jp\",\"ocelot\\\\.mythic\\\\-beasts\\\\.com\",\"ochi\\\\.kochi\\\\.jp\",\"odate\\\\.akita\\\\.jp\",\"odawara\\\\.kanagawa\\\\.jp\",\"oe\\\\.yamagata\\\\.jp\",\"ofunato\\\\.iwate\\\\.jp\",\"oga\\\\.akita\\\\.jp\",\"ogaki\\\\.gifu\\\\.jp\",\"ogano\\\\.saitama\\\\.jp\",\"ogasawara\\\\.tokyo\\\\.jp\",\"ogata\\\\.akita\\\\.jp\",\"ogawa\\\\.ibaraki\\\\.jp\",\"ogawa\\\\.nagano\\\\.jp\",\"ogawa\\\\.saitama\\\\.jp\",\"ogawara\\\\.miyagi\\\\.jp\",\"ogi\\\\.saga\\\\.jp\",\"ogimi\\\\.okinawa\\\\.jp\",\"ogori\\\\.fukuoka\\\\.jp\",\"ogose\\\\.saitama\\\\.jp\",\"oguchi\\\\.aichi\\\\.jp\",\"oguni\\\\.kumamoto\\\\.jp\",\"oguni\\\\.yamagata\\\\.jp\",\"oharu\\\\.aichi\\\\.jp\",\"ohda\\\\.shimane\\\\.jp\",\"ohi\\\\.fukui\\\\.jp\",\"ohira\\\\.miyagi\\\\.jp\",\"ohira\\\\.tochigi\\\\.jp\",\"ohkura\\\\.yamagata\\\\.jp\",\"ohtawara\\\\.tochigi\\\\.jp\",\"oi\\\\.kanagawa\\\\.jp\",\"oia\\\\.gov\\\\.pl\",\"oirase\\\\.aomori\\\\.jp\",\"oirm\\\\.gov\\\\.pl\",\"oishida\\\\.yamagata\\\\.jp\",\"oiso\\\\.kanagawa\\\\.jp\",\"oita\\\\.oita\\\\.jp\",\"oizumi\\\\.gunma\\\\.jp\",\"oji\\\\.nara\\\\.jp\",\"ojiya\\\\.niigata\\\\.jp\",\"okagaki\\\\.fukuoka\\\\.jp\",\"okawa\\\\.fukuoka\\\\.jp\",\"okawa\\\\.kochi\\\\.jp\",\"okaya\\\\.nagano\\\\.jp\",\"okayama\\\\.okayama\\\\.jp\",\"okazaki\\\\.aichi\\\\.jp\",\"oke\\\\.gov\\\\.pl\",\"okegawa\\\\.saitama\\\\.jp\",\"oketo\\\\.hokkaido\\\\.jp\",\"oki\\\\.fukuoka\\\\.jp\",\"okinawa\\\\.okinawa\\\\.jp\",\"okinoshima\\\\.shimane\\\\.jp\",\"okoppe\\\\.hokkaido\\\\.jp\",\"okuizumo\\\\.shimane\\\\.jp\",\"okuma\\\\.fukushima\\\\.jp\",\"okutama\\\\.tokyo\\\\.jp\",\"olympia\\\\.wa\\\\.us\",\"omachi\\\\.nagano\\\\.jp\",\"omachi\\\\.saga\\\\.jp\",\"omaezaki\\\\.shizuoka\\\\.jp\",\"ome\\\\.tokyo\\\\.jp\",\"omi\\\\.nagano\\\\.jp\",\"omi\\\\.niigata\\\\.jp\",\"omigawa\\\\.chiba\\\\.jp\",\"omihachiman\\\\.shiga\\\\.jp\",\"omitama\\\\.ibaraki\\\\.jp\",\"omiya\\\\.saitama\\\\.jp\",\"omotego\\\\.fukushima\\\\.jp\",\"omura\\\\.nagasaki\\\\.jp\",\"omuta\\\\.fukuoka\\\\.jp\",\"on\\\\.biz\\\\.ng\",\"on\\\\.expo\\\\.app\",\"on\\\\.spaceapp\\\\.dev\",\"onagawa\\\\.miyagi\\\\.jp\",\"oncilla\\\\.mythic\\\\-beasts\\\\.com\",\"onga\\\\.fukuoka\\\\.jp\",\"onjuku\\\\.chiba\\\\.jp\",\"onna\\\\.okinawa\\\\.jp\",\"ono\\\\.fukui\\\\.jp\",\"ono\\\\.fukushima\\\\.jp\",\"ono\\\\.hyogo\\\\.jp\",\"onojo\\\\.fukuoka\\\\.jp\",\"onomichi\\\\.hiroshima\\\\.jp\",\"onza\\\\.mythic\\\\-beasts\\\\.com\",\"ookuwa\\\\.nagano\\\\.jp\",\"ooshika\\\\.nagano\\\\.jp\",\"oow\\\\.gov\\\\.pl\",\"opal\\\\.ne\\\\.jp\",\"ora\\\\.gunma\\\\.jp\",\"os\\\\.hedmark\\\\.no\",\"os\\\\.hordaland\\\\.no\",\"osakasayama\\\\.osaka\\\\.jp\",\"osaki\\\\.miyagi\\\\.jp\",\"osakikamijima\\\\.hiroshima\\\\.jp\",\"oschr\\\\.gov\\\\.pl\",\"oseto\\\\.nagasaki\\\\.jp\",\"oshima\\\\.tokyo\\\\.jp\",\"oshima\\\\.yamaguchi\\\\.jp\",\"oshino\\\\.yamanashi\\\\.jp\",\"oshu\\\\.iwate\\\\.jp\",\"ota\\\\.gunma\\\\.jp\",\"ota\\\\.tokyo\\\\.jp\",\"otake\\\\.hiroshima\\\\.jp\",\"otaki\\\\.chiba\\\\.jp\",\"otaki\\\\.nagano\\\\.jp\",\"otaki\\\\.saitama\\\\.jp\",\"otama\\\\.fukushima\\\\.jp\",\"otari\\\\.nagano\\\\.jp\",\"otaru\\\\.hokkaido\\\\.jp\",\"oto\\\\.fukuoka\\\\.jp\",\"otobe\\\\.hokkaido\\\\.jp\",\"otofuke\\\\.hokkaido\\\\.jp\",\"otoineppu\\\\.hokkaido\\\\.jp\",\"otoyo\\\\.kochi\\\\.jp\",\"otsu\\\\.shiga\\\\.jp\",\"otsuchi\\\\.iwate\\\\.jp\",\"otsuki\\\\.kochi\\\\.jp\",\"otsuki\\\\.yamanashi\\\\.jp\",\"ouchi\\\\.saga\\\\.jp\",\"ouda\\\\.nara\\\\.jp\",\"oum\\\\.gov\\\\.pl\",\"oumu\\\\.hokkaido\\\\.jp\",\"owani\\\\.aomori\\\\.jp\",\"owariasahi\\\\.aichi\\\\.jp\",\"oyabe\\\\.toyama\\\\.jp\",\"oyama\\\\.tochigi\\\\.jp\",\"oyamazaki\\\\.kyoto\\\\.jp\",\"oyodo\\\\.nara\\\\.jp\",\"ozora\\\\.hokkaido\\\\.jp\",\"ozu\\\\.ehime\\\\.jp\",\"ozu\\\\.kumamoto\\\\.jp\",\"p\\\\.tawk\\\\.email\",\"p\\\\.tawkto\\\\.email\",\"pa\\\\.gov\\\\.br\",\"pa\\\\.gov\\\\.pl\",\"pa\\\\.leg\\\\.br\",\"paas\\\\.beebyte\\\\.io\",\"paas\\\\.hosted\\\\-by\\\\-previder\\\\.com\",\"paas\\\\.massivegrid\\\\.com\",\"pages\\\\.torproject\\\\.net\",\"pages\\\\.wiardweb\\\\.com\",\"pb\\\\.gov\\\\.br\",\"pb\\\\.leg\\\\.br\",\"pe\\\\.gov\\\\.br\",\"pe\\\\.leg\\\\.br\",\"phx\\\\.enscaled\\\\.us\",\"pi\\\\.gov\\\\.br\",\"pi\\\\.leg\\\\.br\",\"pinb\\\\.gov\\\\.pl\",\"pippu\\\\.hokkaido\\\\.jp\",\"piw\\\\.gov\\\\.pl\",\"pl\\\\.eu\\\\.org\",\"plc\\\\.co\\\\.im\",\"po\\\\.gov\\\\.pl\",\"polandcentral\\\\-01\\\\.azurewebsites\\\\.net\",\"port\\\\-angeles\\\\.wa\\\\.us\",\"port\\\\-ludlow\\\\.wa\\\\.us\",\"port\\\\-orchard\\\\.wa\\\\.us\",\"port\\\\-townsend\\\\.wa\\\\.us\",\"poulsbo\\\\.wa\\\\.us\",\"pr\\\\.gov\\\\.br\",\"pr\\\\.gov\\\\.pl\",\"pr\\\\.leg\\\\.br\",\"preview\\\\.csb\\\\.app\",\"preview\\\\.emergentagent\\\\.com\",\"preview\\\\.vekrunapp\\\\.com\",\"preview\\\\.xmit\\\\.co\",\"pro\\\\.typeform\\\\.com\",\"prod\\\\.enter\\\\.pro\",\"production\\\\.weweb\\\\.app\",\"psp\\\\.gov\\\\.pl\",\"psse\\\\.gov\\\\.pl\",\"pt\\\\.eu\\\\.org\",\"pub\\\\.atoms\\\\.world\",\"pup\\\\.gov\\\\.pl\",\"qatarcentral\\\\-01\\\\.azurewebsites\\\\.net\",\"qld\\\\.edu\\\\.au\",\"qld\\\\.gov\\\\.au\",\"r\\\\.cdn77\\\\.net\",\"raffleentry\\\\.org\\\\.uk\",\"rag\\\\-cloud\\\\-ch\\\\.hosteur\\\\.com\",\"rag\\\\-cloud\\\\.hosteur\\\\.com\",\"rankoshi\\\\.hokkaido\\\\.jp\",\"ranzan\\\\.saitama\\\\.jp\",\"ravpage\\\\.co\\\\.il\",\"realtime\\\\.supabase\\\\.co\",\"rebun\\\\.hokkaido\\\\.jp\",\"redmond\\\\.wa\\\\.us\",\"relay\\\\.evervault\\\\.app\",\"relay\\\\.evervault\\\\.dev\",\"renton\\\\.wa\\\\.us\",\"rifu\\\\.miyagi\\\\.jp\",\"rikubetsu\\\\.hokkaido\\\\.jp\",\"rikuzentakata\\\\.iwate\\\\.jp\",\"rishiri\\\\.hokkaido\\\\.jp\",\"rishirifuji\\\\.hokkaido\\\\.jp\",\"ritto\\\\.shiga\\\\.jp\",\"rj\\\\.gov\\\\.br\",\"rj\\\\.leg\\\\.br\",\"rma\\\\.objectstorage\\\\.ch\",\"rn\\\\.gov\\\\.br\",\"rn\\\\.leg\\\\.br\",\"ro\\\\.eu\\\\.org\",\"ro\\\\.gov\\\\.br\",\"ro\\\\.leg\\\\.br\",\"rokunohe\\\\.aomori\\\\.jp\",\"rr\\\\.gov\\\\.br\",\"rr\\\\.leg\\\\.br\",\"rs\\\\.gov\\\\.br\",\"rs\\\\.leg\\\\.br\",\"rs\\\\.webaccel\\\\.jp\",\"rsc\\\\.cdn77\\\\.org\",\"rsc\\\\.contentproxy9\\\\.cz\",\"ru\\\\.eu\\\\.org\",\"runs\\\\.onstackit\\\\.cloud\",\"ryd\\\\.wafaicloud\\\\.com\",\"ryokami\\\\.saitama\\\\.jp\",\"ryugasaki\\\\.ibaraki\\\\.jp\",\"ryuoh\\\\.shiga\\\\.jp\",\"rzgw\\\\.gov\\\\.pl\",\"s3\\\\-1\\\\.amazonaws\\\\.com\",\"s3\\\\-ap\\\\-east\\\\-1\\\\.amazonaws\\\\.com\",\"s3\\\\-ap\\\\-northeast\\\\-1\\\\.amazonaws\\\\.com\",\"s3\\\\-ap\\\\-northeast\\\\-2\\\\.amazonaws\\\\.com\",\"s3\\\\-ap\\\\-northeast\\\\-3\\\\.amazonaws\\\\.com\",\"s3\\\\-ap\\\\-south\\\\-1\\\\.amazonaws\\\\.com\",\"s3\\\\-ap\\\\-southeast\\\\-1\\\\.amazonaws\\\\.com\",\"s3\\\\-ap\\\\-southeast\\\\-2\\\\.amazonaws\\\\.com\",\"s3\\\\-ca\\\\-central\\\\-1\\\\.amazonaws\\\\.com\",\"s3\\\\-eu\\\\-central\\\\-1\\\\.amazonaws\\\\.com\",\"s3\\\\-eu\\\\-north\\\\-1\\\\.amazonaws\\\\.com\",\"s3\\\\-eu\\\\-west\\\\-1\\\\.amazonaws\\\\.com\",\"s3\\\\-eu\\\\-west\\\\-2\\\\.amazonaws\\\\.com\",\"s3\\\\-eu\\\\-west\\\\-3\\\\.amazonaws\\\\.com\",\"s3\\\\-external\\\\-1\\\\.amazonaws\\\\.com\",\"s3\\\\-fips\\\\-us\\\\-gov\\\\-east\\\\-1\\\\.amazonaws\\\\.com\",\"s3\\\\-fips\\\\-us\\\\-gov\\\\-west\\\\-1\\\\.amazonaws\\\\.com\",\"s3\\\\-me\\\\-south\\\\-1\\\\.amazonaws\\\\.com\",\"s3\\\\-sa\\\\-east\\\\-1\\\\.amazonaws\\\\.com\",\"s3\\\\-us\\\\-east\\\\-2\\\\.amazonaws\\\\.com\",\"s3\\\\-us\\\\-gov\\\\-east\\\\-1\\\\.amazonaws\\\\.com\",\"s3\\\\-us\\\\-gov\\\\-west\\\\-1\\\\.amazonaws\\\\.com\",\"s3\\\\-us\\\\-west\\\\-1\\\\.amazonaws\\\\.com\",\"s3\\\\-us\\\\-west\\\\-2\\\\.amazonaws\\\\.com\",\"s3\\\\-website\\\\-ap\\\\-northeast\\\\-1\\\\.amazonaws\\\\.com\",\"s3\\\\-website\\\\-ap\\\\-southeast\\\\-1\\\\.amazonaws\\\\.com\",\"s3\\\\-website\\\\-ap\\\\-southeast\\\\-2\\\\.amazonaws\\\\.com\",\"s3\\\\-website\\\\-eu\\\\-west\\\\-1\\\\.amazonaws\\\\.com\",\"s3\\\\-website\\\\-sa\\\\-east\\\\-1\\\\.amazonaws\\\\.com\",\"s3\\\\-website\\\\-us\\\\-east\\\\-1\\\\.amazonaws\\\\.com\",\"s3\\\\-website\\\\-us\\\\-gov\\\\-west\\\\-1\\\\.amazonaws\\\\.com\",\"s3\\\\-website\\\\-us\\\\-west\\\\-1\\\\.amazonaws\\\\.com\",\"s3\\\\-website\\\\-us\\\\-west\\\\-2\\\\.amazonaws\\\\.com\",\"s3\\\\.amazonaws\\\\.com\",\"s3\\\\.k2\\\\.cloud\",\"s3\\\\.teckids\\\\.org\",\"sa\\\\-east\\\\-1\\\\.elasticbeanstalk\\\\.com\",\"sa\\\\.edu\\\\.au\",\"sa\\\\.gov\\\\.au\",\"sa\\\\.gov\\\\.pl\",\"sa\\\\.ngrok\\\\.io\",\"sabae\\\\.fukui\\\\.jp\",\"sado\\\\.niigata\\\\.jp\",\"saga\\\\.saga\\\\.jp\",\"sagae\\\\.yamagata\\\\.jp\",\"sagamihara\\\\.kanagawa\\\\.jp\",\"saigawa\\\\.fukuoka\\\\.jp\",\"saijo\\\\.ehime\\\\.jp\",\"saikai\\\\.nagasaki\\\\.jp\",\"saiki\\\\.oita\\\\.jp\",\"saitama\\\\.saitama\\\\.jp\",\"saito\\\\.miyazaki\\\\.jp\",\"saka\\\\.hiroshima\\\\.jp\",\"sakado\\\\.saitama\\\\.jp\",\"sakae\\\\.chiba\\\\.jp\",\"sakae\\\\.nagano\\\\.jp\",\"sakahogi\\\\.gifu\\\\.jp\",\"sakai\\\\.fukui\\\\.jp\",\"sakai\\\\.ibaraki\\\\.jp\",\"sakai\\\\.osaka\\\\.jp\",\"sakaiminato\\\\.tottori\\\\.jp\",\"sakaki\\\\.nagano\\\\.jp\",\"sakata\\\\.yamagata\\\\.jp\",\"sakawa\\\\.kochi\\\\.jp\",\"sakegawa\\\\.yamagata\\\\.jp\",\"saku\\\\.nagano\\\\.jp\",\"sakuho\\\\.nagano\\\\.jp\",\"sakura\\\\.chiba\\\\.jp\",\"sakura\\\\.ne\\\\.jp\",\"sakura\\\\.tochigi\\\\.jp\",\"sakuragawa\\\\.ibaraki\\\\.jp\",\"sakurai\\\\.nara\\\\.jp\",\"sakyo\\\\.kyoto\\\\.jp\",\"samegawa\\\\.fukushima\\\\.jp\",\"samukawa\\\\.kanagawa\\\\.jp\",\"sanagochi\\\\.tokushima\\\\.jp\",\"sanda\\\\.hyogo\\\\.jp\",\"sandbox\\\\.deno\\\\.net\",\"sandbox\\\\.modelence\\\\.app\",\"sande\\\\.more\\\\-og\\\\-romsdal\\\\.no\",\"sande\\\\.m\\u00f8re\\\\-og\\\\-romsdal\\\\.no\",\"sande\\\\.vestfold\\\\.no\",\"sango\\\\.nara\\\\.jp\",\"sanjo\\\\.niigata\\\\.jp\",\"sannan\\\\.hyogo\\\\.jp\",\"sannohe\\\\.aomori\\\\.jp\",\"sano\\\\.tochigi\\\\.jp\",\"sanuki\\\\.kagawa\\\\.jp\",\"saroma\\\\.hokkaido\\\\.jp\",\"sarufutsu\\\\.hokkaido\\\\.jp\",\"sasaguri\\\\.fukuoka\\\\.jp\",\"sasayama\\\\.hyogo\\\\.jp\",\"sasebo\\\\.nagasaki\\\\.jp\",\"satosho\\\\.okayama\\\\.jp\",\"satsumasendai\\\\.kagoshima\\\\.jp\",\"satte\\\\.saitama\\\\.jp\",\"sayama\\\\.osaka\\\\.jp\",\"sayama\\\\.saitama\\\\.jp\",\"sayo\\\\.hyogo\\\\.jp\",\"sc\\\\.gov\\\\.br\",\"sc\\\\.leg\\\\.br\",\"scalebook\\\\.scw\\\\.cloud\",\"sdn\\\\.gov\\\\.pl\",\"se\\\\.eu\\\\.org\",\"se\\\\.gov\\\\.br\",\"se\\\\.leg\\\\.br\",\"sea\\\\.wa\\\\.us\",\"seattle\\\\.wa\\\\.us\",\"seihi\\\\.nagasaki\\\\.jp\",\"seika\\\\.kyoto\\\\.jp\",\"seiro\\\\.niigata\\\\.jp\",\"seirou\\\\.niigata\\\\.jp\",\"seiyo\\\\.ehime\\\\.jp\",\"sekd1\\\\.beebyteapp\\\\.io\",\"seki\\\\.gifu\\\\.jp\",\"sekigahara\\\\.gifu\\\\.jp\",\"sekikawa\\\\.niigata\\\\.jp\",\"semboku\\\\.akita\\\\.jp\",\"semine\\\\.miyagi\\\\.jp\",\"sennan\\\\.osaka\\\\.jp\",\"seprox\\\\.hooc\\\\.me\",\"sequim\\\\.wa\\\\.us\",\"sera\\\\.hiroshima\\\\.jp\",\"seranishi\\\\.hiroshima\\\\.jp\",\"service\\\\.gov\\\\.scot\",\"service\\\\.gov\\\\.uk\",\"servicebus\\\\.usgovcloudapi\\\\.net\",\"servicebus\\\\.windows\\\\.net\",\"setagaya\\\\.tokyo\\\\.jp\",\"seto\\\\.aichi\\\\.jp\",\"setouchi\\\\.okayama\\\\.jp\",\"settsu\\\\.osaka\\\\.jp\",\"shakotan\\\\.hokkaido\\\\.jp\",\"shari\\\\.hokkaido\\\\.jp\",\"shelton\\\\.wa\\\\.us\",\"shibata\\\\.miyagi\\\\.jp\",\"shibata\\\\.niigata\\\\.jp\",\"shibecha\\\\.hokkaido\\\\.jp\",\"shibetsu\\\\.hokkaido\\\\.jp\",\"shibukawa\\\\.gunma\\\\.jp\",\"shibuya\\\\.tokyo\\\\.jp\",\"shichikashuku\\\\.miyagi\\\\.jp\",\"shichinohe\\\\.aomori\\\\.jp\",\"shiiba\\\\.miyazaki\\\\.jp\",\"shijonawate\\\\.osaka\\\\.jp\",\"shika\\\\.ishikawa\\\\.jp\",\"shikabe\\\\.hokkaido\\\\.jp\",\"shikama\\\\.miyagi\\\\.jp\",\"shikaoi\\\\.hokkaido\\\\.jp\",\"shikatsu\\\\.aichi\\\\.jp\",\"shiki\\\\.saitama\\\\.jp\",\"shikokuchuo\\\\.ehime\\\\.jp\",\"shima\\\\.mie\\\\.jp\",\"shimabara\\\\.nagasaki\\\\.jp\",\"shimada\\\\.shizuoka\\\\.jp\",\"shimamaki\\\\.hokkaido\\\\.jp\",\"shimamoto\\\\.osaka\\\\.jp\",\"shimane\\\\.shimane\\\\.jp\",\"shimizu\\\\.hokkaido\\\\.jp\",\"shimizu\\\\.shizuoka\\\\.jp\",\"shimoda\\\\.shizuoka\\\\.jp\",\"shimodate\\\\.ibaraki\\\\.jp\",\"shimofusa\\\\.chiba\\\\.jp\",\"shimogo\\\\.fukushima\\\\.jp\",\"shimoichi\\\\.nara\\\\.jp\",\"shimoji\\\\.okinawa\\\\.jp\",\"shimokawa\\\\.hokkaido\\\\.jp\",\"shimokitayama\\\\.nara\\\\.jp\",\"shimonita\\\\.gunma\\\\.jp\",\"shimonoseki\\\\.yamaguchi\\\\.jp\",\"shimosuwa\\\\.nagano\\\\.jp\",\"shimotsuke\\\\.tochigi\\\\.jp\",\"shimotsuma\\\\.ibaraki\\\\.jp\",\"shinagawa\\\\.tokyo\\\\.jp\",\"shinanomachi\\\\.nagano\\\\.jp\",\"shingo\\\\.aomori\\\\.jp\",\"shingu\\\\.fukuoka\\\\.jp\",\"shingu\\\\.hyogo\\\\.jp\",\"shingu\\\\.wakayama\\\\.jp\",\"shinichi\\\\.hiroshima\\\\.jp\",\"shinjo\\\\.nara\\\\.jp\",\"shinjo\\\\.okayama\\\\.jp\",\"shinjo\\\\.yamagata\\\\.jp\",\"shinjuku\\\\.tokyo\\\\.jp\",\"shinkamigoto\\\\.nagasaki\\\\.jp\",\"shinonsen\\\\.hyogo\\\\.jp\",\"shinshinotsu\\\\.hokkaido\\\\.jp\",\"shinshiro\\\\.aichi\\\\.jp\",\"shinto\\\\.gunma\\\\.jp\",\"shintoku\\\\.hokkaido\\\\.jp\",\"shintomi\\\\.miyazaki\\\\.jp\",\"shinyoshitomi\\\\.fukuoka\\\\.jp\",\"shiogama\\\\.miyagi\\\\.jp\",\"shiojiri\\\\.nagano\\\\.jp\",\"shioya\\\\.tochigi\\\\.jp\",\"shirahama\\\\.wakayama\\\\.jp\",\"shirakawa\\\\.fukushima\\\\.jp\",\"shirakawa\\\\.gifu\\\\.jp\",\"shirako\\\\.chiba\\\\.jp\",\"shiranuka\\\\.hokkaido\\\\.jp\",\"shiraoi\\\\.hokkaido\\\\.jp\",\"shiraoka\\\\.saitama\\\\.jp\",\"shirataka\\\\.yamagata\\\\.jp\",\"shiriuchi\\\\.hokkaido\\\\.jp\",\"shiroi\\\\.chiba\\\\.jp\",\"shiroishi\\\\.miyagi\\\\.jp\",\"shiroishi\\\\.saga\\\\.jp\",\"shirosato\\\\.ibaraki\\\\.jp\",\"shishikui\\\\.tokushima\\\\.jp\",\"shiso\\\\.hyogo\\\\.jp\",\"shisui\\\\.chiba\\\\.jp\",\"shitara\\\\.aichi\\\\.jp\",\"shiwa\\\\.iwate\\\\.jp\",\"shizukuishi\\\\.iwate\\\\.jp\",\"shizuoka\\\\.shizuoka\\\\.jp\",\"shobara\\\\.hiroshima\\\\.jp\",\"shonai\\\\.fukuoka\\\\.jp\",\"shonai\\\\.yamagata\\\\.jp\",\"shoo\\\\.okayama\\\\.jp\",\"shop\\\\.brendly\\\\.ba\",\"shop\\\\.brendly\\\\.hr\",\"shop\\\\.brendly\\\\.rs\",\"showa\\\\.fukushima\\\\.jp\",\"showa\\\\.gunma\\\\.jp\",\"showa\\\\.yamanashi\\\\.jp\",\"shunan\\\\.yamaguchi\\\\.jp\",\"si\\\\.eu\\\\.org\",\"silverdale\\\\.wa\\\\.us\",\"simplesite\\\\.com\\\\.br\",\"site\\\\.hosting\\\\-cluster\\\\.nl\",\"site\\\\.rb\\\\-hosting\\\\.io\",\"site\\\\.tb\\\\-hosting\\\\.com\",\"site\\\\.transip\\\\.me\",\"site\\\\.webhosting\\\\.be\",\"sites\\\\.aspirethemes\\\\.com\",\"sites\\\\.reliantlabs\\\\.dev\",\"sk\\\\.eu\\\\.org\",\"sko\\\\.gov\\\\.pl\",\"smartlabeling\\\\.scw\\\\.cloud\",\"sn\\\\.mynetname\\\\.net\",\"so\\\\.gov\\\\.pl\",\"sobetsu\\\\.hokkaido\\\\.jp\",\"soc\\\\.srcf\\\\.net\",\"sodegaura\\\\.chiba\\\\.jp\",\"soeda\\\\.fukuoka\\\\.jp\",\"soja\\\\.okayama\\\\.jp\",\"soka\\\\.saitama\\\\.jp\",\"soma\\\\.fukushima\\\\.jp\",\"soni\\\\.nara\\\\.jp\",\"soo\\\\.kagoshima\\\\.jp\",\"sosa\\\\.chiba\\\\.jp\",\"southafricanorth\\\\-01\\\\.azurewebsites\\\\.net\",\"southafricawest\\\\-01\\\\.azurewebsites\\\\.net\",\"southcentralus2\\\\-01\\\\.azurewebsites\\\\.net\",\"southcentralus\\\\-01\\\\.azurewebsites\\\\.net\",\"southeastasia\\\\-01\\\\.azurewebsites\\\\.net\",\"southeastus5\\\\-01\\\\.azurewebsites\\\\.net\",\"southindia\\\\-01\\\\.azurewebsites\\\\.net\",\"sowa\\\\.ibaraki\\\\.jp\",\"sp\\\\.gov\\\\.br\",\"sp\\\\.leg\\\\.br\",\"spaincentral\\\\-01\\\\.azurewebsites\\\\.net\",\"sphinx\\\\.mythic\\\\-beasts\\\\.com\",\"sr\\\\.gov\\\\.pl\",\"stage\\\\.nodeart\\\\.io\",\"staging\\\\.expo\\\\.app\",\"staging\\\\.weweb\\\\.app\",\"staging\\\\.wordsmithmcpcontent\\\\.com\",\"starostwo\\\\.gov\\\\.pl\",\"static\\\\.hf\\\\.space\",\"static\\\\.observableusercontent\\\\.com\",\"sth\\\\.ac\\\\.at\",\"storage\\\\.supabase\\\\.co\",\"storage\\\\.yandexcloud\\\\.net\",\"sue\\\\.fukuoka\\\\.jp\",\"suginami\\\\.tokyo\\\\.jp\",\"sugito\\\\.saitama\\\\.jp\",\"suifu\\\\.ibaraki\\\\.jp\",\"suita\\\\.osaka\\\\.jp\",\"sukagawa\\\\.fukushima\\\\.jp\",\"sukumo\\\\.kochi\\\\.jp\",\"sumida\\\\.tokyo\\\\.jp\",\"sumita\\\\.iwate\\\\.jp\",\"sumomo\\\\.ne\\\\.jp\",\"sumoto\\\\.hyogo\\\\.jp\",\"sumoto\\\\.kumamoto\\\\.jp\",\"sunagawa\\\\.hokkaido\\\\.jp\",\"susaki\\\\.kochi\\\\.jp\",\"susono\\\\.shizuoka\\\\.jp\",\"suwa\\\\.nagano\\\\.jp\",\"suzaka\\\\.nagano\\\\.jp\",\"suzu\\\\.ishikawa\\\\.jp\",\"suzuka\\\\.mie\\\\.jp\",\"swedencentral\\\\-01\\\\.azurewebsites\\\\.net\",\"swedensouth\\\\-01\\\\.azurewebsites\\\\.net\",\"switzerlandnorth\\\\-01\\\\.azurewebsites\\\\.net\",\"switzerlandwest\\\\-01\\\\.azurewebsites\\\\.net\",\"t3\\\\.storage\\\\.dev\",\"t3\\\\.storageapi\\\\.dev\",\"tabayama\\\\.yamanashi\\\\.jp\",\"tabitorder\\\\.co\\\\.il\",\"tabuse\\\\.yamaguchi\\\\.jp\",\"tachiarai\\\\.fukuoka\\\\.jp\",\"tachikawa\\\\.tokyo\\\\.jp\",\"tadaoka\\\\.osaka\\\\.jp\",\"tado\\\\.mie\\\\.jp\",\"tadotsu\\\\.kagawa\\\\.jp\",\"tagajo\\\\.miyagi\\\\.jp\",\"tagami\\\\.niigata\\\\.jp\",\"tagawa\\\\.fukuoka\\\\.jp\",\"tahara\\\\.aichi\\\\.jp\",\"taiji\\\\.wakayama\\\\.jp\",\"taiki\\\\.hokkaido\\\\.jp\",\"taiki\\\\.mie\\\\.jp\",\"tainai\\\\.niigata\\\\.jp\",\"taira\\\\.toyama\\\\.jp\",\"taishi\\\\.hyogo\\\\.jp\",\"taishi\\\\.osaka\\\\.jp\",\"taishin\\\\.fukushima\\\\.jp\",\"taito\\\\.tokyo\\\\.jp\",\"taiwa\\\\.miyagi\\\\.jp\",\"taiwannorth\\\\-01\\\\.azurewebsites\\\\.net\",\"taiwannorthwest\\\\-01\\\\.azurewebsites\\\\.net\",\"tajimi\\\\.gifu\\\\.jp\",\"tajiri\\\\.osaka\\\\.jp\",\"taka\\\\.hyogo\\\\.jp\",\"takagi\\\\.nagano\\\\.jp\",\"takahagi\\\\.ibaraki\\\\.jp\",\"takahama\\\\.aichi\\\\.jp\",\"takahama\\\\.fukui\\\\.jp\",\"takaharu\\\\.miyazaki\\\\.jp\",\"takahashi\\\\.okayama\\\\.jp\",\"takahata\\\\.yamagata\\\\.jp\",\"takaishi\\\\.osaka\\\\.jp\",\"takamatsu\\\\.kagawa\\\\.jp\",\"takamori\\\\.kumamoto\\\\.jp\",\"takamori\\\\.nagano\\\\.jp\",\"takanabe\\\\.miyazaki\\\\.jp\",\"takanezawa\\\\.tochigi\\\\.jp\",\"takaoka\\\\.toyama\\\\.jp\",\"takarazuka\\\\.hyogo\\\\.jp\",\"takasago\\\\.hyogo\\\\.jp\",\"takasaki\\\\.gunma\\\\.jp\",\"takashima\\\\.shiga\\\\.jp\",\"takasu\\\\.hokkaido\\\\.jp\",\"takata\\\\.fukuoka\\\\.jp\",\"takatori\\\\.nara\\\\.jp\",\"takatsuki\\\\.osaka\\\\.jp\",\"takatsuki\\\\.shiga\\\\.jp\",\"takayama\\\\.gifu\\\\.jp\",\"takayama\\\\.gunma\\\\.jp\",\"takayama\\\\.nagano\\\\.jp\",\"takazaki\\\\.miyazaki\\\\.jp\",\"takehara\\\\.hiroshima\\\\.jp\",\"taketa\\\\.oita\\\\.jp\",\"taketomi\\\\.okinawa\\\\.jp\",\"taki\\\\.mie\\\\.jp\",\"takikawa\\\\.hokkaido\\\\.jp\",\"takino\\\\.hyogo\\\\.jp\",\"takinoue\\\\.hokkaido\\\\.jp\",\"takko\\\\.aomori\\\\.jp\",\"tako\\\\.chiba\\\\.jp\",\"taku\\\\.saga\\\\.jp\",\"tama\\\\.tokyo\\\\.jp\",\"tamakawa\\\\.fukushima\\\\.jp\",\"tamaki\\\\.mie\\\\.jp\",\"tamamura\\\\.gunma\\\\.jp\",\"tamano\\\\.okayama\\\\.jp\",\"tamatsukuri\\\\.ibaraki\\\\.jp\",\"tamayu\\\\.shimane\\\\.jp\",\"tamba\\\\.hyogo\\\\.jp\",\"tanabe\\\\.kyoto\\\\.jp\",\"tanabe\\\\.wakayama\\\\.jp\",\"tanagura\\\\.fukushima\\\\.jp\",\"tanohata\\\\.iwate\\\\.jp\",\"tara\\\\.saga\\\\.jp\",\"tarama\\\\.okinawa\\\\.jp\",\"tarui\\\\.gifu\\\\.jp\",\"tarumizu\\\\.kagoshima\\\\.jp\",\"tas\\\\.edu\\\\.au\",\"tas\\\\.gov\\\\.au\",\"tatebayashi\\\\.gunma\\\\.jp\",\"tateshina\\\\.nagano\\\\.jp\",\"tateyama\\\\.chiba\\\\.jp\",\"tateyama\\\\.toyama\\\\.jp\",\"tatsuno\\\\.hyogo\\\\.jp\",\"tatsuno\\\\.nagano\\\\.jp\",\"tawaramoto\\\\.nara\\\\.jp\",\"tec\\\\.mi\\\\.us\",\"tendo\\\\.yamagata\\\\.jp\",\"tenei\\\\.fukushima\\\\.jp\",\"tenkawa\\\\.nara\\\\.jp\",\"tenri\\\\.nara\\\\.jp\",\"teshikaga\\\\.hokkaido\\\\.jp\",\"tn\\\\.oxa\\\\.cloud\",\"to\\\\.gov\\\\.br\",\"to\\\\.leg\\\\.br\",\"toba\\\\.mie\\\\.jp\",\"tobe\\\\.ehime\\\\.jp\",\"tobetsu\\\\.hokkaido\\\\.jp\",\"tobishima\\\\.aichi\\\\.jp\",\"tochigi\\\\.tochigi\\\\.jp\",\"tochio\\\\.niigata\\\\.jp\",\"toda\\\\.saitama\\\\.jp\",\"toei\\\\.aichi\\\\.jp\",\"toga\\\\.toyama\\\\.jp\",\"togakushi\\\\.nagano\\\\.jp\",\"togane\\\\.chiba\\\\.jp\",\"togitsu\\\\.nagasaki\\\\.jp\",\"togo\\\\.aichi\\\\.jp\",\"togura\\\\.nagano\\\\.jp\",\"tohma\\\\.hokkaido\\\\.jp\",\"tohnosho\\\\.chiba\\\\.jp\",\"toho\\\\.fukuoka\\\\.jp\",\"tokai\\\\.aichi\\\\.jp\",\"tokai\\\\.ibaraki\\\\.jp\",\"tokamachi\\\\.niigata\\\\.jp\",\"tokashiki\\\\.okinawa\\\\.jp\",\"toki\\\\.gifu\\\\.jp\",\"tokigawa\\\\.saitama\\\\.jp\",\"tokoname\\\\.aichi\\\\.jp\",\"tokorozawa\\\\.saitama\\\\.jp\",\"tokushima\\\\.tokushima\\\\.jp\",\"tokuyama\\\\.yamaguchi\\\\.jp\",\"tomakomai\\\\.hokkaido\\\\.jp\",\"tomari\\\\.hokkaido\\\\.jp\",\"tome\\\\.miyagi\\\\.jp\",\"tomi\\\\.nagano\\\\.jp\",\"tomigusuku\\\\.okinawa\\\\.jp\",\"tomika\\\\.gifu\\\\.jp\",\"tomioka\\\\.gunma\\\\.jp\",\"tomisato\\\\.chiba\\\\.jp\",\"tomiya\\\\.miyagi\\\\.jp\",\"tomobe\\\\.ibaraki\\\\.jp\",\"tonaki\\\\.okinawa\\\\.jp\",\"tonami\\\\.toyama\\\\.jp\",\"tondabayashi\\\\.osaka\\\\.jp\",\"tone\\\\.ibaraki\\\\.jp\",\"tono\\\\.iwate\\\\.jp\",\"tonosho\\\\.kagawa\\\\.jp\",\"toon\\\\.ehime\\\\.jp\",\"topaz\\\\.ne\\\\.jp\",\"torahime\\\\.shiga\\\\.jp\",\"toride\\\\.ibaraki\\\\.jp\",\"tosa\\\\.kochi\\\\.jp\",\"tosashimizu\\\\.kochi\\\\.jp\",\"toshima\\\\.tokyo\\\\.jp\",\"tosu\\\\.saga\\\\.jp\",\"tottori\\\\.tottori\\\\.jp\",\"towada\\\\.aomori\\\\.jp\",\"toya\\\\.hokkaido\\\\.jp\",\"toyako\\\\.hokkaido\\\\.jp\",\"toyama\\\\.toyama\\\\.jp\",\"toyo\\\\.kochi\\\\.jp\",\"toyoake\\\\.aichi\\\\.jp\",\"toyohashi\\\\.aichi\\\\.jp\",\"toyokawa\\\\.aichi\\\\.jp\",\"toyonaka\\\\.osaka\\\\.jp\",\"toyone\\\\.aichi\\\\.jp\",\"toyono\\\\.osaka\\\\.jp\",\"toyooka\\\\.hyogo\\\\.jp\",\"toyosato\\\\.shiga\\\\.jp\",\"toyota\\\\.aichi\\\\.jp\",\"toyota\\\\.yamaguchi\\\\.jp\",\"toyotomi\\\\.hokkaido\\\\.jp\",\"toyotsu\\\\.fukuoka\\\\.jp\",\"toyoura\\\\.hokkaido\\\\.jp\",\"tozawa\\\\.yamagata\\\\.jp\",\"tr\\\\.eu\\\\.org\",\"tsu\\\\.mie\\\\.jp\",\"tsubame\\\\.niigata\\\\.jp\",\"tsubata\\\\.ishikawa\\\\.jp\",\"tsubetsu\\\\.hokkaido\\\\.jp\",\"tsuchiura\\\\.ibaraki\\\\.jp\",\"tsuga\\\\.tochigi\\\\.jp\",\"tsugaru\\\\.aomori\\\\.jp\",\"tsuiki\\\\.fukuoka\\\\.jp\",\"tsukigata\\\\.hokkaido\\\\.jp\",\"tsukiyono\\\\.gunma\\\\.jp\",\"tsukuba\\\\.ibaraki\\\\.jp\",\"tsukui\\\\.kanagawa\\\\.jp\",\"tsukumi\\\\.oita\\\\.jp\",\"tsumagoi\\\\.gunma\\\\.jp\",\"tsunan\\\\.niigata\\\\.jp\",\"tsuno\\\\.kochi\\\\.jp\",\"tsuno\\\\.miyazaki\\\\.jp\",\"tsuru\\\\.yamanashi\\\\.jp\",\"tsuruga\\\\.fukui\\\\.jp\",\"tsurugashima\\\\.saitama\\\\.jp\",\"tsurugi\\\\.ishikawa\\\\.jp\",\"tsuruoka\\\\.yamagata\\\\.jp\",\"tsuruta\\\\.aomori\\\\.jp\",\"tsushima\\\\.aichi\\\\.jp\",\"tsushima\\\\.nagasaki\\\\.jp\",\"tsuwano\\\\.shimane\\\\.jp\",\"tsuyama\\\\.okayama\\\\.jp\",\"tun\\\\.unrent\\\\.page\",\"u\\\\.channelsdvr\\\\.net\",\"uaecentral\\\\-01\\\\.azurewebsites\\\\.net\",\"uaenorth\\\\-01\\\\.azurewebsites\\\\.net\",\"ube\\\\.yamaguchi\\\\.jp\",\"uchihara\\\\.ibaraki\\\\.jp\",\"uchiko\\\\.ehime\\\\.jp\",\"uchinada\\\\.ishikawa\\\\.jp\",\"uchinomi\\\\.kagawa\\\\.jp\",\"uda\\\\.nara\\\\.jp\",\"udono\\\\.mie\\\\.jp\",\"ueda\\\\.nagano\\\\.jp\",\"ueno\\\\.gunma\\\\.jp\",\"uenohara\\\\.yamanashi\\\\.jp\",\"ug\\\\.gov\\\\.pl\",\"ugim\\\\.gov\\\\.pl\",\"ui\\\\.nabu\\\\.casa\",\"uji\\\\.kyoto\\\\.jp\",\"ujiie\\\\.tochigi\\\\.jp\",\"ujitawara\\\\.kyoto\\\\.jp\",\"uk\\\\.eu\\\\.org\",\"uk\\\\.oxa\\\\.cloud\",\"uk\\\\.primetel\\\\.cloud\",\"uk\\\\.reclaim\\\\.cloud\",\"uki\\\\.kumamoto\\\\.jp\",\"ukiha\\\\.fukuoka\\\\.jp\",\"uksouth\\\\-01\\\\.azurewebsites\\\\.net\",\"ukwest\\\\-01\\\\.azurewebsites\\\\.net\",\"um\\\\.gov\\\\.pl\",\"umaji\\\\.kochi\\\\.jp\",\"umi\\\\.fukuoka\\\\.jp\",\"umig\\\\.gov\\\\.pl\",\"unazuki\\\\.toyama\\\\.jp\",\"unnan\\\\.shimane\\\\.jp\",\"unzen\\\\.nagasaki\\\\.jp\",\"uonuma\\\\.niigata\\\\.jp\",\"uozu\\\\.toyama\\\\.jp\",\"up\\\\.railway\\\\.app\",\"upow\\\\.gov\\\\.pl\",\"uppo\\\\.gov\\\\.pl\",\"urakawa\\\\.hokkaido\\\\.jp\",\"urasoe\\\\.okinawa\\\\.jp\",\"urausu\\\\.hokkaido\\\\.jp\",\"urawa\\\\.saitama\\\\.jp\",\"urayasu\\\\.chiba\\\\.jp\",\"ureshino\\\\.mie\\\\.jp\",\"uruma\\\\.okinawa\\\\.jp\",\"uryu\\\\.hokkaido\\\\.jp\",\"us\\\\-1\\\\.evennode\\\\.com\",\"us\\\\-2\\\\.evennode\\\\.com\",\"us\\\\-3\\\\.evennode\\\\.com\",\"us\\\\-4\\\\.evennode\\\\.com\",\"us\\\\-east\\\\-1\\\\.amazonaws\\\\.com\",\"us\\\\-east\\\\-1\\\\.convex\\\\.cloud\",\"us\\\\-east\\\\-1\\\\.convex\\\\.site\",\"us\\\\-east\\\\-1\\\\.elasticbeanstalk\\\\.com\",\"us\\\\-east\\\\-2\\\\.elasticbeanstalk\\\\.com\",\"us\\\\-gov\\\\-east\\\\-1\\\\.elasticbeanstalk\\\\.com\",\"us\\\\-gov\\\\-west\\\\-1\\\\.elasticbeanstalk\\\\.com\",\"us\\\\-west\\\\-1\\\\.elasticbeanstalk\\\\.com\",\"us\\\\-west\\\\-2\\\\.elasticbeanstalk\\\\.com\",\"us\\\\.eu\\\\.org\",\"us\\\\.gov\\\\.pl\",\"us\\\\.ngrok\\\\.io\",\"us\\\\.platform\\\\.sh\",\"us\\\\.reclaim\\\\.cloud\",\"us\\\\.vesence\\\\.app\",\"usa\\\\.oita\\\\.jp\",\"user\\\\.party\\\\.eus\",\"user\\\\.srcf\\\\.net\",\"user\\\\.webaccel\\\\.jp\",\"ushiku\\\\.ibaraki\\\\.jp\",\"usui\\\\.fukuoka\\\\.jp\",\"usuki\\\\.oita\\\\.jp\",\"utashinai\\\\.hokkaido\\\\.jp\",\"utazu\\\\.kagawa\\\\.jp\",\"uto\\\\.kumamoto\\\\.jp\",\"utsunomiya\\\\.tochigi\\\\.jp\",\"uw\\\\.gov\\\\.pl\",\"uwajima\\\\.ehime\\\\.jp\",\"uzs\\\\.gov\\\\.pl\",\"valer\\\\.hedmark\\\\.no\",\"valer\\\\.ostfold\\\\.no\",\"vic\\\\.edu\\\\.au\",\"vic\\\\.gov\\\\.au\",\"vip\\\\.jelastic\\\\.cloud\",\"vps\\\\.hrsn\\\\.net\",\"vps\\\\.mcdir\\\\.ru\",\"vs\\\\.mythic\\\\-beasts\\\\.com\",\"v\\u00e5ler\\\\.hedmark\\\\.no\",\"v\\u00e5ler\\\\.\\u00f8stfold\\\\.no\",\"wa\\\\.edu\\\\.au\",\"wa\\\\.gov\\\\.au\",\"wada\\\\.nagano\\\\.jp\",\"wajiki\\\\.tokushima\\\\.jp\",\"wajima\\\\.ishikawa\\\\.jp\",\"wakasa\\\\.fukui\\\\.jp\",\"wakasa\\\\.tottori\\\\.jp\",\"wakayama\\\\.wakayama\\\\.jp\",\"wake\\\\.okayama\\\\.jp\",\"wakkanai\\\\.hokkaido\\\\.jp\",\"wakuya\\\\.miyagi\\\\.jp\",\"wanouchi\\\\.gifu\\\\.jp\",\"warabi\\\\.saitama\\\\.jp\",\"washtenaw\\\\.mi\\\\.us\",\"wassamu\\\\.hokkaido\\\\.jp\",\"watarai\\\\.mie\\\\.jp\",\"watari\\\\.miyagi\\\\.jp\",\"waw\\\\.scw\\\\.site\",\"wazuka\\\\.kyoto\\\\.jp\",\"web\\\\.erp\\\\.dev\",\"web\\\\.val\\\\.run\",\"website\\\\.k2\\\\.cloud\",\"website\\\\.yandexcloud\\\\.net\",\"weeklylottery\\\\.org\\\\.uk\",\"west1\\\\-us\\\\.cloudjiffy\\\\.net\",\"westcentralus\\\\-01\\\\.azurewebsites\\\\.net\",\"westeurope\\\\-01\\\\.azurewebsites\\\\.net\",\"westeurope\\\\.azurestaticapps\\\\.net\",\"westindia\\\\-01\\\\.azurewebsites\\\\.net\",\"westus2\\\\-01\\\\.azurewebsites\\\\.net\",\"westus2\\\\.azurestaticapps\\\\.net\",\"westus3\\\\-01\\\\.azurewebsites\\\\.net\",\"westus\\\\-01\\\\.azurewebsites\\\\.net\",\"wien\\\\.funkfeuer\\\\.at\",\"wif\\\\.gov\\\\.pl\",\"wiih\\\\.gov\\\\.pl\",\"winb\\\\.gov\\\\.pl\",\"wios\\\\.gov\\\\.pl\",\"witd\\\\.gov\\\\.pl\",\"with\\\\.playit\\\\.plus\",\"wiw\\\\.gov\\\\.pl\",\"wkz\\\\.gov\\\\.pl\",\"wsa\\\\.gov\\\\.pl\",\"wskr\\\\.gov\\\\.pl\",\"wsse\\\\.gov\\\\.pl\",\"wuoz\\\\.gov\\\\.pl\",\"wzmiuw\\\\.gov\\\\.pl\",\"x\\\\.mythic\\\\-beasts\\\\.com\",\"xen\\\\.prgmr\\\\.com\",\"yabu\\\\.hyogo\\\\.jp\",\"yabuki\\\\.fukushima\\\\.jp\",\"yachimata\\\\.chiba\\\\.jp\",\"yachiyo\\\\.chiba\\\\.jp\",\"yachiyo\\\\.ibaraki\\\\.jp\",\"yaese\\\\.okinawa\\\\.jp\",\"yahaba\\\\.iwate\\\\.jp\",\"yahiko\\\\.niigata\\\\.jp\",\"yaita\\\\.tochigi\\\\.jp\",\"yaizu\\\\.shizuoka\\\\.jp\",\"yakage\\\\.okayama\\\\.jp\",\"yakumo\\\\.hokkaido\\\\.jp\",\"yakumo\\\\.shimane\\\\.jp\",\"yali\\\\.mythic\\\\-beasts\\\\.com\",\"yamada\\\\.fukuoka\\\\.jp\",\"yamada\\\\.iwate\\\\.jp\",\"yamada\\\\.toyama\\\\.jp\",\"yamaga\\\\.kumamoto\\\\.jp\",\"yamagata\\\\.gifu\\\\.jp\",\"yamagata\\\\.ibaraki\\\\.jp\",\"yamagata\\\\.nagano\\\\.jp\",\"yamagata\\\\.yamagata\\\\.jp\",\"yamakita\\\\.kanagawa\\\\.jp\",\"yamamoto\\\\.miyagi\\\\.jp\",\"yamanakako\\\\.yamanashi\\\\.jp\",\"yamanashi\\\\.yamanashi\\\\.jp\",\"yamanobe\\\\.yamagata\\\\.jp\",\"yamanouchi\\\\.nagano\\\\.jp\",\"yamashina\\\\.kyoto\\\\.jp\",\"yamato\\\\.fukushima\\\\.jp\",\"yamato\\\\.kanagawa\\\\.jp\",\"yamato\\\\.kumamoto\\\\.jp\",\"yamatokoriyama\\\\.nara\\\\.jp\",\"yamatotakada\\\\.nara\\\\.jp\",\"yamatsuri\\\\.fukushima\\\\.jp\",\"yamazoe\\\\.nara\\\\.jp\",\"yame\\\\.fukuoka\\\\.jp\",\"yanagawa\\\\.fukuoka\\\\.jp\",\"yanaizu\\\\.fukushima\\\\.jp\",\"yao\\\\.osaka\\\\.jp\",\"yaotsu\\\\.gifu\\\\.jp\",\"yarrow\\\\-point\\\\.wa\\\\.us\",\"yasaka\\\\.nagano\\\\.jp\",\"yashio\\\\.saitama\\\\.jp\",\"yashiro\\\\.hyogo\\\\.jp\",\"yasu\\\\.shiga\\\\.jp\",\"yasuda\\\\.kochi\\\\.jp\",\"yasugi\\\\.shimane\\\\.jp\",\"yasuoka\\\\.nagano\\\\.jp\",\"yatomi\\\\.aichi\\\\.jp\",\"yatsuka\\\\.shimane\\\\.jp\",\"yatsushiro\\\\.kumamoto\\\\.jp\",\"yawara\\\\.ibaraki\\\\.jp\",\"yawata\\\\.kyoto\\\\.jp\",\"yawatahama\\\\.ehime\\\\.jp\",\"yazu\\\\.tottori\\\\.jp\",\"yoichi\\\\.hokkaido\\\\.jp\",\"yoita\\\\.niigata\\\\.jp\",\"yoka\\\\.hyogo\\\\.jp\",\"yokaichiba\\\\.chiba\\\\.jp\",\"yokawa\\\\.hyogo\\\\.jp\",\"yokkaichi\\\\.mie\\\\.jp\",\"yokoshibahikari\\\\.chiba\\\\.jp\",\"yokosuka\\\\.kanagawa\\\\.jp\",\"yokote\\\\.akita\\\\.jp\",\"yokoze\\\\.saitama\\\\.jp\",\"yomitan\\\\.okinawa\\\\.jp\",\"yonabaru\\\\.okinawa\\\\.jp\",\"yonago\\\\.tottori\\\\.jp\",\"yonaguni\\\\.okinawa\\\\.jp\",\"yonezawa\\\\.yamagata\\\\.jp\",\"yono\\\\.saitama\\\\.jp\",\"yorii\\\\.saitama\\\\.jp\",\"yoro\\\\.gifu\\\\.jp\",\"yoshida\\\\.saitama\\\\.jp\",\"yoshida\\\\.shizuoka\\\\.jp\",\"yoshikawa\\\\.saitama\\\\.jp\",\"yoshimi\\\\.saitama\\\\.jp\",\"yoshino\\\\.nara\\\\.jp\",\"yoshinogari\\\\.saga\\\\.jp\",\"yoshioka\\\\.gunma\\\\.jp\",\"yotsukaido\\\\.chiba\\\\.jp\",\"yuasa\\\\.wakayama\\\\.jp\",\"yufu\\\\.oita\\\\.jp\",\"yugawa\\\\.fukushima\\\\.jp\",\"yugawara\\\\.kanagawa\\\\.jp\",\"yuki\\\\.ibaraki\\\\.jp\",\"yukuhashi\\\\.fukuoka\\\\.jp\",\"yura\\\\.wakayama\\\\.jp\",\"yurihonjo\\\\.akita\\\\.jp\",\"yusuhara\\\\.kochi\\\\.jp\",\"yusui\\\\.kagoshima\\\\.jp\",\"yuu\\\\.yamaguchi\\\\.jp\",\"yuza\\\\.yamagata\\\\.jp\",\"yuzawa\\\\.niigata\\\\.jp\",\"zama\\\\.kanagawa\\\\.jp\",\"zamami\\\\.okinawa\\\\.jp\",\"zao\\\\.miyagi\\\\.jp\",\"zentsuji\\\\.kagawa\\\\.jp\",\"zp\\\\.gov\\\\.pl\",\"zpisdn\\\\.gov\\\\.pl\",\"zushi\\\\.kanagawa\\\\.jp\",\"0\\\\.bg\",\"0am\\\\.jp\",\"0g0\\\\.jp\",\"0j0\\\\.jp\",\"0t0\\\\.jp\",\"123hjemmeside\\\\.dk\",\"123hjemmeside\\\\.no\",\"123homepage\\\\.it\",\"123kotisivu\\\\.fi\",\"123minsida\\\\.se\",\"123miweb\\\\.es\",\"123paginaweb\\\\.pt\",\"123siteweb\\\\.fr\",\"123webseite\\\\.at\",\"123webseite\\\\.de\",\"123website\\\\.be\",\"123website\\\\.ch\",\"123website\\\\.lu\",\"123website\\\\.nl\",\"12hp\\\\.at\",\"12hp\\\\.ch\",\"12hp\\\\.de\",\"1337\\\\.pictures\",\"16\\\\-b\\\\.it\",\"180r\\\\.com\",\"1\\\\.bg\",\"1cooldns\\\\.com\",\"1sol\\\\.pk\",\"2000\\\\.hu\",\"2038\\\\.io\",\"2\\\\-d\\\\.jp\",\"2\\\\.bg\",\"2ix\\\\.at\",\"2ix\\\\.ch\",\"2ix\\\\.de\",\"32\\\\-b\\\\.it\",\"3\\\\.bg\",\"3utilities\\\\.com\",\"4\\\\.at\",\"4\\\\.bg\",\"4lima\\\\.at\",\"4lima\\\\.ch\",\"4lima\\\\.de\",\"4u\\\\.com\",\"5\\\\.bg\",\"5g\\\\.in\",\"611\\\\.to\",\"64\\\\-b\\\\.it\",\"6\\\\.bg\",\"6g\\\\.in\",\"7\\\\.bg\",\"8\\\\.bg\",\"9\\\\.bg\",\"9guacu\\\\.br\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.ck\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.er\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.fk\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.jm\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.mm\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.np\",\"[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\\\\.pg\",\"\\\\!www\\\\.ck\",\"a2hosted\\\\.com\",\"a\\\\.bg\",\"a\\\\.se\",\"aa\\\\.no\",\"aaa\\\\.pro\",\"aarborte\\\\.no\",\"ab\\\\.ca\",\"abasthan\\\\.app\",\"abc\\\\.br\",\"abg\\\\.ec\",\"abkhazia\\\\.su\",\"abo\\\\.pa\",\"abr\\\\.it\",\"abrdns\\\\.com\",\"abruzzo\\\\.it\",\"abyme\\\\.dev\",\"ac\\\\.ae\",\"ac\\\\.at\",\"ac\\\\.bd\",\"ac\\\\.be\",\"ac\\\\.bw\",\"ac\\\\.ci\",\"ac\\\\.cn\",\"ac\\\\.cr\",\"ac\\\\.cy\",\"ac\\\\.eg\",\"ac\\\\.fj\",\"ac\\\\.gn\",\"ac\\\\.id\",\"ac\\\\.il\",\"ac\\\\.im\",\"ac\\\\.in\",\"ac\\\\.ir\",\"ac\\\\.jp\",\"ac\\\\.ke\",\"ac\\\\.kr\",\"ac\\\\.lk\",\"ac\\\\.ls\",\"ac\\\\.ma\",\"ac\\\\.me\",\"ac\\\\.ml\",\"ac\\\\.mu\",\"ac\\\\.mw\",\"ac\\\\.mz\",\"ac\\\\.ni\",\"ac\\\\.nz\",\"ac\\\\.pa\",\"ac\\\\.pk\",\"ac\\\\.pr\",\"ac\\\\.rs\",\"ac\\\\.ru\",\"ac\\\\.rw\",\"ac\\\\.se\",\"ac\\\\.sz\",\"ac\\\\.th\",\"ac\\\\.tz\",\"ac\\\\.ug\",\"ac\\\\.uk\",\"ac\\\\.vn\",\"ac\\\\.za\",\"ac\\\\.zm\",\"ac\\\\.zw\",\"aca\\\\.pro\",\"academia\\\\.bo\",\"accesscam\\\\.org\",\"accident\\\\-investigation\\\\.aero\",\"accident\\\\-prevention\\\\.aero\",\"acct\\\\.pro\",\"act\\\\.au\",\"activetrail\\\\.biz\",\"ad\\\\.jp\",\"ad\\\\.vn\",\"adm\\\\.br\",\"adm\\\\.ec\",\"adobeaemcloud\\\\.com\",\"adobeaemcloud\\\\.net\",\"adobeio\\\\-static\\\\.net\",\"adobeioruntime\\\\.net\",\"adult\\\\.ht\",\"adv\\\\.br\",\"adv\\\\.mz\",\"adygeya\\\\.ru\",\"adygeya\\\\.su\",\"ae\\\\.kg\",\"ae\\\\.org\",\"aejrie\\\\.no\",\"aem\\\\.live\",\"aem\\\\.network\",\"aem\\\\.page\",\"aem\\\\.reviews\",\"aero\\\\.in\",\"aero\\\\.mv\",\"aerobatic\\\\.aero\",\"aeroclub\\\\.aero\",\"aerodrome\\\\.aero\",\"aeroport\\\\.fr\",\"afjord\\\\.no\",\"africa\\\\.bj\",\"africa\\\\.com\",\"ag\\\\.it\",\"agdenes\\\\.no\",\"agent37\\\\.app\",\"agental\\\\.site\",\"agents\\\\.aero\",\"agilevibes\\\\.app\",\"agr\\\\.br\",\"agrar\\\\.hu\",\"agri\\\\.jo\",\"agric\\\\.bw\",\"agric\\\\.za\",\"agrigento\\\\.it\",\"agro\\\\.bj\",\"agro\\\\.bo\",\"agro\\\\.pl\",\"agron\\\\.ec\",\"ah\\\\.cn\",\"ah\\\\.no\",\"ai\\\\.bd\",\"ai\\\\.id\",\"ai\\\\.in\",\"ai\\\\.jo\",\"ai\\\\.kr\",\"ai\\\\.studio\",\"ai\\\\.vn\",\"aichi\\\\.jp\",\"aid\\\\.pl\",\"aip\\\\.ee\",\"air\\\\-surveillance\\\\.aero\",\"air\\\\-traffic\\\\-control\\\\.aero\",\"aircraft\\\\.aero\",\"airline\\\\.aero\",\"airport\\\\.aero\",\"airtraffic\\\\.aero\",\"aiven\\\\.app\",\"aiwebinfra\\\\.app\",\"aju\\\\.br\",\"ak\\\\.us\",\"akadns\\\\.net\",\"akamai\\\\-staging\\\\.net\",\"akamai\\\\.net\",\"akamaiedge\\\\-staging\\\\.net\",\"akamaiedge\\\\.net\",\"akamaihd\\\\-staging\\\\.net\",\"akamaihd\\\\.net\",\"akamaiorigin\\\\-staging\\\\.net\",\"akamaiorigin\\\\.net\",\"akamaized\\\\-staging\\\\.net\",\"akamaized\\\\.net\",\"akita\\\\.jp\",\"aknoluokta\\\\.no\",\"akrehamn\\\\.no\",\"aktyubinsk\\\\.su\",\"al\\\\.it\",\"al\\\\.no\",\"al\\\\.us\",\"alaheadju\\\\.no\",\"aland\\\\.fi\",\"alessandria\\\\.it\",\"alesund\\\\.no\",\"algard\\\\.no\",\"alibabacloudcs\\\\.com\",\"alstahaug\\\\.no\",\"alt\\\\.na\",\"alt\\\\.za\",\"alta\\\\.no\",\"altervista\\\\.org\",\"alto\\\\-adige\\\\.it\",\"altoadige\\\\.it\",\"alumni\\\\.in\",\"alvdal\\\\.no\",\"alwaysdata\\\\.net\",\"am\\\\.br\",\"am\\\\.in\",\"amazonlightsail\\\\.com\",\"ambulance\\\\.aero\",\"amli\\\\.no\",\"amot\\\\.no\",\"amp\\\\.pr\",\"amplifyapp\\\\.com\",\"an\\\\.it\",\"anani\\\\.br\",\"ancona\\\\.it\",\"andasuolo\\\\.no\",\"andebu\\\\.no\",\"andoy\\\\.no\",\"andria\\\\-barletta\\\\-trani\\\\.it\",\"andria\\\\-trani\\\\-barletta\\\\.it\",\"andriabarlettatrani\\\\.it\",\"andriatranibarletta\\\\.it\",\"and\\u00f8y\\\\.no\",\"angiang\\\\.vn\",\"angry\\\\.jp\",\"antagonist\\\\.cloud\",\"ao\\\\.it\",\"aomori\\\\.jp\",\"aosta\\\\-valley\\\\.it\",\"aosta\\\\.it\",\"aostavalley\\\\.it\",\"aoste\\\\.it\",\"ap\\\\.it\",\"ap\\\\.vn\",\"aparecida\\\\.br\",\"api\\\\.br\",\"apigee\\\\.io\",\"app\\\\-ionos\\\\.space\",\"app\\\\.br\",\"applippli\\\\.site\",\"appmedo\\\\.com\",\"apps\\\\-1and1\\\\.com\",\"apps\\\\-1and1\\\\.net\",\"appspacehosted\\\\.com\",\"appspaceusercontent\\\\.com\",\"appspot\\\\.com\",\"appudo\\\\.net\",\"appwrite\\\\.global\",\"appwrite\\\\.network\",\"aq\\\\.it\",\"ar\\\\.it\",\"ar\\\\.us\",\"architectes\\\\.bj\",\"ardal\\\\.no\",\"aremark\\\\.no\",\"arendal\\\\.no\",\"arezzo\\\\.it\",\"arkhangelsk\\\\.su\",\"armenia\\\\.su\",\"arna\\\\.no\",\"arq\\\\.br\",\"arqt\\\\.ec\",\"art\\\\.br\",\"art\\\\.do\",\"art\\\\.dz\",\"art\\\\.ec\",\"art\\\\.ht\",\"art\\\\.ml\",\"art\\\\.pl\",\"art\\\\.sn\",\"arte\\\\.bo\",\"artifen\\\\.site\",\"arts\\\\.nf\",\"arts\\\\.ro\",\"arts\\\\.ve\",\"arvanedge\\\\.ir\",\"arvo\\\\.network\",\"as\\\\.us\",\"ascoli\\\\-piceno\\\\.it\",\"ascolipiceno\\\\.it\",\"aseral\\\\.no\",\"ashgabad\\\\.su\",\"asker\\\\.no\",\"askim\\\\.no\",\"askoy\\\\.no\",\"askvoll\\\\.no\",\"ask\\u00f8y\\\\.no\",\"asn\\\\.au\",\"asn\\\\.lv\",\"asnes\\\\.no\",\"ass\\\\.km\",\"assessments\\\\.cx\",\"assn\\\\.lk\",\"asso\\\\.ci\",\"asso\\\\.dz\",\"asso\\\\.fr\",\"asso\\\\.gp\",\"asso\\\\.ht\",\"asso\\\\.km\",\"asso\\\\.mc\",\"asso\\\\.ml\",\"asso\\\\.nc\",\"asso\\\\.re\",\"association\\\\.aero\",\"assur\\\\.bj\",\"asti\\\\.it\",\"at\\\\-band\\\\-camp\\\\.net\",\"at\\\\.it\",\"ath\\\\.cx\",\"atm\\\\.pl\",\"atmeta\\\\.com\",\"ato\\\\.br\",\"atoms\\\\.world\",\"audnedal\\\\.no\",\"augustow\\\\.pl\",\"aukra\\\\.no\",\"aure\\\\.no\",\"aurland\\\\.no\",\"aurskog\\\\-holand\\\\.no\",\"aurskog\\\\-h\\u00f8land\\\\.no\",\"aus\\\\.basketball\",\"austevoll\\\\.no\",\"austrheim\\\\.no\",\"authgear\\\\-staging\\\\.com\",\"authgearapps\\\\.com\",\"author\\\\.aero\",\"auto\\\\.pl\",\"av\\\\.it\",\"av\\\\.tr\",\"avellino\\\\.it\",\"averoy\\\\.no\",\"aver\\u00f8y\\\\.no\",\"avocat\\\\.fr\",\"avocat\\\\.pro\",\"avocats\\\\.bj\",\"avoues\\\\.fr\",\"awsapps\\\\.com\",\"awsglobalaccelerator\\\\.com\",\"az\\\\.us\",\"azerbaijan\\\\.su\",\"azimuth\\\\.network\",\"azure\\\\-api\\\\.net\",\"azure\\\\-api\\\\.us\",\"azure\\\\-mobile\\\\.net\",\"azureedge\\\\.net\",\"azurefd\\\\.net\",\"azurestaticapps\\\\.net\",\"azurewebsites\\\\.net\",\"azurewebsites\\\\.us\",\"a\\u00e9roport\\\\.ci\",\"b\\\\-data\\\\.io\",\"b\\\\.bg\",\"b\\\\.br\",\"b\\\\.se\",\"ba\\\\.it\",\"babia\\\\-gora\\\\.pl\",\"babyblue\\\\.jp\",\"babymilk\\\\.jp\",\"bacgiang\\\\.vn\",\"backan\\\\.vn\",\"backdrop\\\\.jp\",\"baclieu\\\\.vn\",\"bacninh\\\\.vn\",\"badaddja\\\\.no\",\"bahcavuotna\\\\.no\",\"bahccavuotna\\\\.no\",\"baidar\\\\.no\",\"bajddar\\\\.no\",\"balashov\\\\.su\",\"balat\\\\.no\",\"balena\\\\-devices\\\\.com\",\"balestrand\\\\.no\",\"ballangen\\\\.no\",\"ballooning\\\\.aero\",\"balsan\\\\-sudtirol\\\\.it\",\"balsan\\\\-suedtirol\\\\.it\",\"balsan\\\\-s\\u00fcdtirol\\\\.it\",\"balsan\\\\.it\",\"balsfjord\\\\.no\",\"bambina\\\\.jp\",\"bamble\\\\.no\",\"bank\\\\.in\",\"bar\\\\.ec\",\"bar\\\\.pro\",\"bardu\\\\.no\",\"bari\\\\.it\",\"baria\\\\-vungtau\\\\.vn\",\"barletta\\\\-trani\\\\-andria\\\\.it\",\"barlettatraniandria\\\\.it\",\"barrel\\\\-of\\\\-knowledge\\\\.info\",\"barrell\\\\-of\\\\-knowledge\\\\.info\",\"barsy\\\\.bg\",\"barsy\\\\.ca\",\"barsy\\\\.club\",\"barsy\\\\.de\",\"barsy\\\\.dev\",\"barsy\\\\.eu\",\"barsy\\\\.gr\",\"barsy\\\\.in\",\"barsy\\\\.info\",\"barsy\\\\.io\",\"barsy\\\\.me\",\"barsy\\\\.menu\",\"barsy\\\\.mobi\",\"barsy\\\\.net\",\"barsy\\\\.online\",\"barsy\\\\.org\",\"barsy\\\\.pro\",\"barsy\\\\.pub\",\"barsy\\\\.ro\",\"barsy\\\\.rs\",\"barsy\\\\.shop\",\"barsy\\\\.site\",\"barsy\\\\.store\",\"barsy\\\\.support\",\"barsy\\\\.uk\",\"barsycenter\\\\.com\",\"barsyonline\\\\.com\",\"barsyonline\\\\.menu\",\"barsyonline\\\\.shop\",\"barueri\\\\.br\",\"barum\\\\.no\",\"bas\\\\.it\",\"base44\\\\-sandbox\\\\.com\",\"base44\\\\.app\",\"base\\\\.ec\",\"base\\\\.shop\",\"bashkiria\\\\.ru\",\"bashkiria\\\\.su\",\"basicserver\\\\.io\",\"basilicata\\\\.it\",\"batsfjord\\\\.no\",\"bbroot\\\\.com\",\"bbs\\\\.tr\",\"bc\\\\.ca\",\"bd\\\\.se\",\"beagleboard\\\\.io\",\"bearalvahki\\\\.no\",\"bearalv\\u00e1hki\\\\.no\",\"bearblog\\\\.dev\",\"beardu\\\\.no\",\"bearly\\\\.sh\",\"bedzin\\\\.pl\",\"beep\\\\.pl\",\"beiarn\\\\.no\",\"bel\\\\.tr\",\"belem\\\\.br\",\"belluno\\\\.it\",\"benevento\\\\.it\",\"bentre\\\\.vn\",\"berg\\\\.no\",\"bergamo\\\\.it\",\"bergen\\\\.no\",\"berlevag\\\\.no\",\"berlev\\u00e5g\\\\.no\",\"beskidy\\\\.pl\",\"bet\\\\.ar\",\"bet\\\\.br\",\"better\\\\-than\\\\.tv\",\"bg5\\\\.net\",\"bg\\\\.it\",\"bhz\\\\.br\",\"bi\\\\.it\",\"bialowieza\\\\.pl\",\"bialystok\\\\.pl\",\"bib\\\\.br\",\"bib\\\\.ve\",\"bielawa\\\\.pl\",\"biella\\\\.it\",\"bielsko\\\\.pl\",\"bieszczady\\\\.pl\",\"bievat\\\\.no\",\"biev\\u00e1t\\\\.no\",\"bigscoots\\\\-staging\\\\.com\",\"bihar\\\\.in\",\"bindal\\\\.no\",\"binhdinh\\\\.vn\",\"binhduong\\\\.vn\",\"binhphuoc\\\\.vn\",\"binhthuan\\\\.vn\",\"bio\\\\.br\",\"bir\\\\.ru\",\"birkenes\\\\.no\",\"bitbucket\\\\.io\",\"bitter\\\\.jp\",\"biz\\\\.az\",\"biz\\\\.bb\",\"biz\\\\.cy\",\"biz\\\\.dk\",\"biz\\\\.et\",\"biz\\\\.fj\",\"biz\\\\.gh\",\"biz\\\\.id\",\"biz\\\\.in\",\"biz\\\\.ki\",\"biz\\\\.ls\",\"biz\\\\.mv\",\"biz\\\\.mw\",\"biz\\\\.my\",\"biz\\\\.ng\",\"biz\\\\.ni\",\"biz\\\\.nr\",\"biz\\\\.pk\",\"biz\\\\.pl\",\"biz\\\\.pr\",\"biz\\\\.ss\",\"biz\\\\.tj\",\"biz\\\\.tr\",\"biz\\\\.tt\",\"biz\\\\.ua\",\"biz\\\\.vn\",\"biz\\\\.wf\",\"biz\\\\.zm\",\"bj\\\\.cn\",\"bjerkreim\\\\.no\",\"bjugn\\\\.no\",\"bl\\\\.it\",\"blackbaudcdn\\\\.net\",\"blacktops\\\\.app\",\"blacktops\\\\.page\",\"blog\\\\.bo\",\"blog\\\\.br\",\"blogdns\\\\.com\",\"blogdns\\\\.net\",\"blogdns\\\\.org\",\"blogsite\\\\.org\",\"blogspot\\\\.com\",\"blogsyte\\\\.com\",\"bluebite\\\\.io\",\"blush\\\\.jp\",\"bmd\\\\.br\",\"bmoattachments\\\\.org\",\"bn\\\\.it\",\"bnr\\\\.la\",\"bo\\\\.it\",\"boavista\\\\.br\",\"bodo\\\\.no\",\"bod\\u00f8\\\\.no\",\"bokn\\\\.no\",\"boldlygoingnowhere\\\\.org\",\"boleslawiec\\\\.pl\",\"bolivia\\\\.bo\",\"bologna\\\\.it\",\"bolt\\\\.host\",\"bolt\\\\.hu\",\"bolzano\\\\-altoadige\\\\.it\",\"bolzano\\\\.it\",\"bomlo\\\\.no\",\"bona\\\\.jp\",\"bonto\\\\.page\",\"boo\\\\.jp\",\"book\\\\.online\",\"boomla\\\\.net\",\"bot\\\\.cd\",\"botda\\\\.sh\",\"botdash\\\\.app\",\"botdash\\\\.dev\",\"botdash\\\\.gg\",\"botdash\\\\.net\",\"botdash\\\\.xyz\",\"bounceme\\\\.net\",\"boutir\\\\.com\",\"box\\\\.ca\",\"boxfuse\\\\.io\",\"boy\\\\.jp\",\"boyfriend\\\\.jp\",\"bozen\\\\-sudtirol\\\\.it\",\"bozen\\\\-suedtirol\\\\.it\",\"bozen\\\\-s\\u00fcdtirol\\\\.it\",\"bozen\\\\.it\",\"bplaced\\\\.com\",\"bplaced\\\\.de\",\"bplaced\\\\.net\",\"br\\\\.com\",\"br\\\\.it\",\"brainerce\\\\.app\",\"brand\\\\.se\",\"brasilia\\\\.me\",\"brave\\\\.app\",\"brave\\\\.dev\",\"brave\\\\.io\",\"bremanger\\\\.no\",\"brescia\\\\.it\",\"brindisi\\\\.it\",\"broke\\\\-it\\\\.net\",\"broker\\\\.aero\",\"bronnoy\\\\.no\",\"bronnoysund\\\\.no\",\"browsersafetymark\\\\.io\",\"brumunddal\\\\.no\",\"bryansk\\\\.su\",\"bryne\\\\.no\",\"br\\u00f8nn\\u00f8y\\\\.no\",\"br\\u00f8nn\\u00f8ysund\\\\.no\",\"bs\\\\.it\",\"bsb\\\\.br\",\"bss\\\\.design\",\"bt\\\\.it\",\"bu\\\\.no\",\"bubbleapps\\\\.io\",\"budejju\\\\.no\",\"builtwithdark\\\\.com\",\"bukhara\\\\.su\",\"bulsan\\\\-sudtirol\\\\.it\",\"bulsan\\\\-suedtirol\\\\.it\",\"bulsan\\\\-s\\u00fcdtirol\\\\.it\",\"bulsan\\\\.it\",\"bumbleshrimp\\\\.com\",\"busan\\\\.kr\",\"business\\\\.in\",\"but\\\\.jp\",\"buyshop\\\\.jp\",\"buyshouses\\\\.net\",\"bydgoszcz\\\\.pl\",\"byen\\\\.site\",\"bygland\\\\.no\",\"bykle\\\\.no\",\"bytom\\\\.pl\",\"bz\\\\.it\",\"b\\u00e1hcavuotna\\\\.no\",\"b\\u00e1hccavuotna\\\\.no\",\"b\\u00e1id\\u00e1r\\\\.no\",\"b\\u00e1jddar\\\\.no\",\"b\\u00e1l\\u00e1t\\\\.no\",\"b\\u00e5d\\u00e5ddj\\u00e5\\\\.no\",\"b\\u00e5tsfjord\\\\.no\",\"b\\u00e6rum\\\\.no\",\"b\\u00f8mlo\\\\.no\",\"c01\\\\.kr\",\"c66\\\\.me\",\"c\\\\-om\\\\.kr\",\"c\\\\-om\\\\.us\",\"c\\\\.bg\",\"c\\\\.se\",\"ca\\\\.in\",\"ca\\\\.it\",\"ca\\\\.us\",\"caa\\\\.aero\",\"cable\\\\-modem\\\\.org\",\"caffeine\\\\.site\",\"caffeine\\\\.xyz\",\"cafjs\\\\.com\",\"cagliari\\\\.it\",\"cahcesuolo\\\\.no\",\"cal\\\\.it\",\"calabria\\\\.it\",\"calculators\\\\.cx\",\"caltanissetta\\\\.it\",\"cam\\\\.it\",\"camau\\\\.vn\",\"camdvr\\\\.org\",\"campania\\\\.it\",\"campidano\\\\-medio\\\\.it\",\"campidanomedio\\\\.it\",\"campinagrande\\\\.br\",\"campinas\\\\.br\",\"campobasso\\\\.it\",\"can\\\\.re\",\"candypop\\\\.jp\",\"cans\\\\.page\",\"cantho\\\\.vn\",\"canva\\\\-apps\\\\.cn\",\"canva\\\\-apps\\\\.com\",\"canva\\\\-code\\\\.cn\",\"canva\\\\-hosted\\\\-embed\\\\.com\",\"canva\\\\.link\",\"canva\\\\.run\",\"canvacode\\\\.com\",\"caobang\\\\.vn\",\"capoo\\\\.jp\",\"carbonia\\\\-iglesias\\\\.it\",\"carboniaiglesias\\\\.it\",\"cargo\\\\.aero\",\"carrara\\\\-massa\\\\.it\",\"carraramassa\\\\.it\",\"carrd\\\\.co\",\"casacam\\\\.net\",\"caserta\\\\.it\",\"casino\\\\.hu\",\"catania\\\\.it\",\"catanzaro\\\\.it\",\"catering\\\\.aero\",\"catfood\\\\.jp\",\"caxias\\\\.br\",\"cb\\\\.it\",\"cbg\\\\.ru\",\"cc\\\\.cd\",\"cc\\\\.ua\",\"cci\\\\.fr\",\"ccwu\\\\.cc\",\"cdn77\\\\-ssl\\\\.net\",\"cdn77\\\\-storage\\\\.com\",\"cdn\\\\-edges\\\\.net\",\"ce\\\\.it\",\"cechire\\\\.com\",\"ceero\\\\.site\",\"certification\\\\.aero\",\"cesena\\\\-forli\\\\.it\",\"cesena\\\\-forl\\u00ec\\\\.it\",\"cesenaforli\\\\.it\",\"cesenaforl\\u00ec\\\\.it\",\"cf\\\\-ipfs\\\\.com\",\"cfolks\\\\.pl\",\"ch\\\\.it\",\"chambagri\\\\.fr\",\"championship\\\\.aero\",\"channelsdvr\\\\.net\",\"charter\\\\.aero\",\"chatgpt\\\\.site\",\"cheap\\\\.jp\",\"chef\\\\.ec\",\"cherkassy\\\\.ua\",\"cherkasy\\\\.ua\",\"chernigov\\\\.ua\",\"chernihiv\\\\.ua\",\"chernivtsi\\\\.ua\",\"chernovtsy\\\\.ua\",\"chiba\\\\.jp\",\"chicappa\\\\.jp\",\"chieti\\\\.it\",\"chillout\\\\.jp\",\"chimkent\\\\.su\",\"chips\\\\.jp\",\"chirurgiens\\\\-dentistes\\\\-en\\\\-france\\\\.fr\",\"chirurgiens\\\\-dentistes\\\\.fr\",\"chowder\\\\.jp\",\"chu\\\\.jp\",\"chungbuk\\\\.kr\",\"chungnam\\\\.kr\",\"ci\\\\.it\",\"ciao\\\\.jp\",\"ciencia\\\\.bo\",\"cieszyn\\\\.pl\",\"cim\\\\.br\",\"ciscofreak\\\\.com\",\"cistron\\\\.nl\",\"city\\\\.hu\",\"civilaviation\\\\.aero\",\"ck\\\\.ua\",\"cl\\\\.it\",\"clan\\\\.rip\",\"claude\\\\.app\",\"claudeusercontent\\\\.com\",\"clerk\\\\.app\",\"clerkstage\\\\.app\",\"cleverapps\\\\.cc\",\"cleverapps\\\\.io\",\"cleverapps\\\\.tech\",\"clickrising\\\\.net\",\"cloud66\\\\.ws\",\"cloud\\\\-ip\\\\.biz\",\"cloud\\\\-ip\\\\.cc\",\"cloud\\\\.goog\",\"cloud\\\\.run\",\"cloudaccess\\\\.host\",\"cloudaccess\\\\.net\",\"cloudapp\\\\.net\",\"cloudbeesusercontent\\\\.io\",\"cloudflare\\\\-ipfs\\\\.com\",\"cloudflare\\\\.app\",\"cloudflare\\\\.net\",\"cloudfront\\\\.net\",\"cloudfunctions\\\\.net\",\"cloudjiffy\\\\.net\",\"cloudns\\\\.asia\",\"cloudns\\\\.be\",\"cloudns\\\\.biz\",\"cloudns\\\\.cc\",\"cloudns\\\\.ch\",\"cloudns\\\\.cl\",\"cloudns\\\\.club\",\"cloudns\\\\.cx\",\"cloudns\\\\.eu\",\"cloudns\\\\.in\",\"cloudns\\\\.info\",\"cloudns\\\\.nz\",\"cloudns\\\\.org\",\"cloudns\\\\.ph\",\"cloudns\\\\.pro\",\"cloudns\\\\.pw\",\"cloudns\\\\.us\",\"cloudsite\\\\.builders\",\"cloudycluster\\\\.net\",\"cloudzyro\\\\.app\",\"club\\\\.aero\",\"club\\\\.tw\",\"clusterz\\\\.app\",\"cn\\\\.com\",\"cn\\\\.in\",\"cn\\\\.it\",\"cn\\\\.ua\",\"cng\\\\.br\",\"cnpy\\\\.gdn\",\"cnt\\\\.br\",\"co\\\\.ae\",\"co\\\\.ag\",\"co\\\\.am\",\"co\\\\.ao\",\"co\\\\.at\",\"co\\\\.az\",\"co\\\\.bb\",\"co\\\\.bd\",\"co\\\\.bi\",\"co\\\\.bj\",\"co\\\\.bn\",\"co\\\\.business\",\"co\\\\.bw\",\"co\\\\.bz\",\"co\\\\.ca\",\"co\\\\.ci\",\"co\\\\.cl\",\"co\\\\.cm\",\"co\\\\.com\",\"co\\\\.cr\",\"co\\\\.cv\",\"co\\\\.cz\",\"co\\\\.de\",\"co\\\\.dk\",\"co\\\\.dm\",\"co\\\\.education\",\"co\\\\.events\",\"co\\\\.financial\",\"co\\\\.fo\",\"co\\\\.gg\",\"co\\\\.gl\",\"co\\\\.gy\",\"co\\\\.hu\",\"co\\\\.id\",\"co\\\\.il\",\"co\\\\.im\",\"co\\\\.in\",\"co\\\\.io\",\"co\\\\.ir\",\"co\\\\.it\",\"co\\\\.je\",\"co\\\\.jp\",\"co\\\\.ke\",\"co\\\\.kr\",\"co\\\\.krd\",\"co\\\\.lc\",\"co\\\\.ls\",\"co\\\\.ma\",\"co\\\\.me\",\"co\\\\.mg\",\"co\\\\.mu\",\"co\\\\.mw\",\"co\\\\.mz\",\"co\\\\.na\",\"co\\\\.network\",\"co\\\\.ni\",\"co\\\\.nl\",\"co\\\\.no\",\"co\\\\.nz\",\"co\\\\.om\",\"co\\\\.pl\",\"co\\\\.place\",\"co\\\\.pn\",\"co\\\\.ro\",\"co\\\\.rs\",\"co\\\\.rw\",\"co\\\\.scot\",\"co\\\\.site\",\"co\\\\.ss\",\"co\\\\.st\",\"co\\\\.sz\",\"co\\\\.technology\",\"co\\\\.th\",\"co\\\\.tj\",\"co\\\\.tm\",\"co\\\\.tt\",\"co\\\\.tz\",\"co\\\\.ua\",\"co\\\\.ug\",\"co\\\\.uk\",\"co\\\\.us\",\"co\\\\.uz\",\"co\\\\.ve\",\"co\\\\.vi\",\"co\\\\.za\",\"co\\\\.zm\",\"co\\\\.zw\",\"cocotte\\\\.jp\",\"codara\\\\.cloud\",\"codeberg\\\\.page\",\"codepen\\\\.app\",\"codepen\\\\.dev\",\"codespot\\\\.com\",\"codigate\\\\.app\",\"col\\\\.ng\",\"collegefan\\\\.org\",\"com\\\\.ac\",\"com\\\\.af\",\"com\\\\.ag\",\"com\\\\.ai\",\"com\\\\.al\",\"com\\\\.am\",\"com\\\\.ar\",\"com\\\\.au\",\"com\\\\.aw\",\"com\\\\.az\",\"com\\\\.ba\",\"com\\\\.bb\",\"com\\\\.bd\",\"com\\\\.bh\",\"com\\\\.bi\",\"com\\\\.bj\",\"com\\\\.bm\",\"com\\\\.bn\",\"com\\\\.bo\",\"com\\\\.br\",\"com\\\\.bs\",\"com\\\\.bt\",\"com\\\\.by\",\"com\\\\.bz\",\"com\\\\.ci\",\"com\\\\.cm\",\"com\\\\.cn\",\"com\\\\.co\",\"com\\\\.cu\",\"com\\\\.cv\",\"com\\\\.cw\",\"com\\\\.cy\",\"com\\\\.de\",\"com\\\\.dm\",\"com\\\\.do\",\"com\\\\.dz\",\"com\\\\.ec\",\"com\\\\.ee\",\"com\\\\.eg\",\"com\\\\.es\",\"com\\\\.et\",\"com\\\\.fj\",\"com\\\\.fm\",\"com\\\\.fo\",\"com\\\\.fr\",\"com\\\\.ge\",\"com\\\\.gh\",\"com\\\\.gi\",\"com\\\\.gl\",\"com\\\\.gn\",\"com\\\\.gp\",\"com\\\\.gr\",\"com\\\\.gt\",\"com\\\\.gu\",\"com\\\\.gy\",\"com\\\\.hk\",\"com\\\\.hn\",\"com\\\\.hr\",\"com\\\\.ht\",\"com\\\\.im\",\"com\\\\.in\",\"com\\\\.io\",\"com\\\\.iq\",\"com\\\\.jo\",\"com\\\\.kg\",\"com\\\\.kh\",\"com\\\\.ki\",\"com\\\\.km\",\"com\\\\.kp\",\"com\\\\.kw\",\"com\\\\.ky\",\"com\\\\.kz\",\"com\\\\.la\",\"com\\\\.lb\",\"com\\\\.lc\",\"com\\\\.lk\",\"com\\\\.lr\",\"com\\\\.lv\",\"com\\\\.ly\",\"com\\\\.mg\",\"com\\\\.mk\",\"com\\\\.ml\",\"com\\\\.mo\",\"com\\\\.ms\",\"com\\\\.mt\",\"com\\\\.mu\",\"com\\\\.mv\",\"com\\\\.mw\",\"com\\\\.mx\",\"com\\\\.my\",\"com\\\\.na\",\"com\\\\.nf\",\"com\\\\.ng\",\"com\\\\.ni\",\"com\\\\.nr\",\"com\\\\.om\",\"com\\\\.pa\",\"com\\\\.pe\",\"com\\\\.pf\",\"com\\\\.ph\",\"com\\\\.pk\",\"com\\\\.pl\",\"com\\\\.pr\",\"com\\\\.ps\",\"com\\\\.pt\",\"com\\\\.py\",\"com\\\\.qa\",\"com\\\\.re\",\"com\\\\.ro\",\"com\\\\.ru\",\"com\\\\.sa\",\"com\\\\.sb\",\"com\\\\.sc\",\"com\\\\.sd\",\"com\\\\.se\",\"com\\\\.sg\",\"com\\\\.sh\",\"com\\\\.sl\",\"com\\\\.sn\",\"com\\\\.so\",\"com\\\\.ss\",\"com\\\\.st\",\"com\\\\.sv\",\"com\\\\.sy\",\"com\\\\.tj\",\"com\\\\.tm\",\"com\\\\.tn\",\"com\\\\.to\",\"com\\\\.tr\",\"com\\\\.tt\",\"com\\\\.tw\",\"com\\\\.ua\",\"com\\\\.ug\",\"com\\\\.uy\",\"com\\\\.uz\",\"com\\\\.vc\",\"com\\\\.ve\",\"com\\\\.vi\",\"com\\\\.vn\",\"com\\\\.vu\",\"com\\\\.ws\",\"com\\\\.ye\",\"com\\\\.zm\",\"commune\\\\.am\",\"community\\\\-pro\\\\.de\",\"community\\\\-pro\\\\.net\",\"como\\\\.it\",\"conf\\\\.au\",\"conf\\\\.lv\",\"conference\\\\.aero\",\"conn\\\\.uk\",\"consulado\\\\.st\",\"consultant\\\\.aero\",\"consulting\\\\.aero\",\"cont\\\\.ec\",\"contagem\\\\.br\",\"control\\\\.aero\",\"convex\\\\.app\",\"convex\\\\.cloud\",\"convex\\\\.site\",\"coolblog\\\\.jp\",\"coop\\\\.ar\",\"coop\\\\.br\",\"coop\\\\.ht\",\"coop\\\\.in\",\"coop\\\\.km\",\"coop\\\\.mv\",\"coop\\\\.mw\",\"coop\\\\.py\",\"coop\\\\.rw\",\"cooperativa\\\\.bo\",\"copro\\\\.uk\",\"corespeed\\\\.app\",\"cosenza\\\\.it\",\"couchpotatofries\\\\.org\",\"council\\\\.aero\",\"coz\\\\.br\",\"cpa\\\\.ec\",\"cpa\\\\.pro\",\"cpanel\\\\.site\",\"cprapid\\\\.com\",\"cpserver\\\\.com\",\"cq\\\\.cn\",\"cr\\\\.it\",\"cr\\\\.ua\",\"craft\\\\.me\",\"cranky\\\\.jp\",\"crap\\\\.jp\",\"crbts\\\\.app\",\"crd\\\\.co\",\"cremona\\\\.it\",\"crew\\\\.aero\",\"cri\\\\.br\",\"cri\\\\.nz\",\"crimea\\\\.ua\",\"crotone\\\\.it\",\"cs\\\\.in\",\"cs\\\\.it\",\"csb\\\\.app\",\"csx\\\\.cc\",\"ct\\\\.it\",\"ct\\\\.us\",\"ctfcloud\\\\.net\",\"ctfd\\\\.io\",\"cue\\\\.ec\",\"cuiaba\\\\.br\",\"cuneo\\\\.it\",\"curitiba\\\\.br\",\"cutegirl\\\\.jp\",\"cutveysites\\\\.com\",\"cv\\\\.ua\",\"cx\\\\.ua\",\"cyb\\\\.ge\",\"cyon\\\\.link\",\"cyon\\\\.site\",\"cz\\\\.it\",\"czeladz\\\\.pl\",\"czest\\\\.pl\",\"d\\\\.bg\",\"d\\\\.se\",\"daa\\\\.jp\",\"daegu\\\\.kr\",\"daejeon\\\\.kr\",\"daemon\\\\.asia\",\"dagestan\\\\.ru\",\"dagestan\\\\.su\",\"daklak\\\\.vn\",\"daknong\\\\.vn\",\"damnserver\\\\.com\",\"danang\\\\.vn\",\"darklang\\\\.io\",\"dattolocal\\\\.com\",\"dattolocal\\\\.net\",\"dattorelay\\\\.com\",\"dattoweb\\\\.com\",\"davvenjarga\\\\.no\",\"davvenj\\u00e1rga\\\\.no\",\"davvesiida\\\\.no\",\"daynight\\\\.jp\",\"dc\\\\.us\",\"ddns\\\\-ip\\\\.net\",\"ddns\\\\.berlin\",\"ddns\\\\.ge\",\"ddns\\\\.me\",\"ddns\\\\.net\",\"ddns\\\\.wtf\",\"ddnsfree\\\\.com\",\"ddnsgeek\\\\.com\",\"ddnsguru\\\\.com\",\"ddnsking\\\\.com\",\"ddnss\\\\.de\",\"ddnss\\\\.org\",\"ddnssec\\\\.de\",\"de5\\\\.net\",\"de\\\\.com\",\"de\\\\.cool\",\"de\\\\.us\",\"deatnu\\\\.no\",\"debian\\\\.net\",\"deca\\\\.jp\",\"deci\\\\.jp\",\"dedibox\\\\.fr\",\"dedyn\\\\.io\",\"deed\\\\.page\",\"deepdynamic\\\\.space\",\"def\\\\.br\",\"definima\\\\.io\",\"definima\\\\.net\",\"delhi\\\\.in\",\"dell\\\\-ogliastra\\\\.it\",\"dellogliastra\\\\.it\",\"democracia\\\\.bo\",\"demon\\\\.nl\",\"deno\\\\-staging\\\\.dev\",\"deno\\\\.dev\",\"deno\\\\.net\",\"dent\\\\.ec\",\"dep\\\\.no\",\"deployagent\\\\.com\",\"deployagent\\\\.space\",\"deporte\\\\.bo\",\"des\\\\.br\",\"desa\\\\.id\",\"design\\\\.aero\",\"det\\\\.br\",\"deus\\\\-canvas\\\\.com\",\"deuxfleurs\\\\.eu\",\"deuxfleurs\\\\.page\",\"dev\\\\.br\",\"dev\\\\.cv\",\"development\\\\.run\",\"dfirma\\\\.pl\",\"dgca\\\\.aero\",\"dgn\\\\.ec\",\"dielddanuorri\\\\.no\",\"dienbien\\\\.vn\",\"digick\\\\.jp\",\"digicompute\\\\.dev\",\"directwp\\\\.eu\",\"disco\\\\.ec\",\"discordsays\\\\.com\",\"discordsez\\\\.com\",\"discourse\\\\.diy\",\"discourse\\\\.group\",\"discourse\\\\.team\",\"diskstation\\\\.me\",\"diskussionsbereich\\\\.de\",\"ditchyourip\\\\.com\",\"divtasvuodna\\\\.no\",\"divttasvuotna\\\\.no\",\"dix\\\\.asia\",\"dkonto\\\\.pl\",\"dlugoleka\\\\.pl\",\"dn\\\\.ua\",\"dnepropetrovsk\\\\.ua\",\"dni\\\\.us\",\"dnipropetrovsk\\\\.ua\",\"dns\\\\-cloud\\\\.net\",\"dns\\\\-dynamic\\\\.net\",\"dns\\\\.army\",\"dns\\\\.navy\",\"dnsabr\\\\.com\",\"dnsalias\\\\.com\",\"dnsalias\\\\.net\",\"dnsalias\\\\.org\",\"dnsdojo\\\\.com\",\"dnsdojo\\\\.net\",\"dnsdojo\\\\.org\",\"dnsfor\\\\.me\",\"dnshome\\\\.at\",\"dnshome\\\\.cloud\",\"dnshome\\\\.de\",\"dnshome\\\\.eu\",\"dnshome\\\\.it\",\"dnsiskinky\\\\.com\",\"dnsking\\\\.ch\",\"dnsup\\\\.net\",\"dnsupdate\\\\.info\",\"dnsupdater\\\\.de\",\"doc\\\\.ec\",\"docsflowy\\\\.site\",\"does\\\\-it\\\\.net\",\"doesntexist\\\\.com\",\"doesntexist\\\\.org\",\"dojin\\\\.com\",\"donetsk\\\\.ua\",\"dongnai\\\\.vn\",\"dongthap\\\\.vn\",\"donna\\\\.no\",\"dontexist\\\\.com\",\"dontexist\\\\.net\",\"dontexist\\\\.org\",\"doomdns\\\\.com\",\"doomdns\\\\.org\",\"dopaas\\\\.com\",\"dovre\\\\.no\",\"dp\\\\.ua\",\"dpdns\\\\.org\",\"dr\\\\.in\",\"dr\\\\.tr\",\"draftbit\\\\.dev\",\"draftbit\\\\.page\",\"drammen\\\\.no\",\"drangedal\\\\.no\",\"drayddns\\\\.com\",\"dreamhosters\\\\.com\",\"drive\\\\-platform\\\\.com\",\"drive\\\\-platform\\\\.io\",\"drobak\\\\.no\",\"drr\\\\.ac\",\"dr\\u00f8bak\\\\.no\",\"dscloud\\\\.biz\",\"dscloud\\\\.me\",\"dscloud\\\\.mobi\",\"dsmynas\\\\.com\",\"dsmynas\\\\.net\",\"dsmynas\\\\.org\",\"duckdns\\\\.org\",\"durumis\\\\.com\",\"dvrcam\\\\.info\",\"dvrdns\\\\.org\",\"dy\\\\.fi\",\"dyn\\\\-berlin\\\\.de\",\"dyn\\\\-ip24\\\\.de\",\"dyn\\\\-o\\\\-saur\\\\.com\",\"dyn\\\\.ninja\",\"dyn\\\\.now\",\"dynalias\\\\.com\",\"dynalias\\\\.net\",\"dynalias\\\\.org\",\"dynamic\\\\-dns\\\\.info\",\"dynamisches\\\\-dns\\\\.de\",\"dynathome\\\\.net\",\"dyndns1\\\\.de\",\"dyndns\\\\-at\\\\-home\\\\.com\",\"dyndns\\\\-at\\\\-work\\\\.com\",\"dyndns\\\\-blog\\\\.com\",\"dyndns\\\\-free\\\\.com\",\"dyndns\\\\-home\\\\.com\",\"dyndns\\\\-ip\\\\.com\",\"dyndns\\\\-mail\\\\.com\",\"dyndns\\\\-office\\\\.com\",\"dyndns\\\\-pics\\\\.com\",\"dyndns\\\\-remote\\\\.com\",\"dyndns\\\\-server\\\\.com\",\"dyndns\\\\-web\\\\.com\",\"dyndns\\\\-wiki\\\\.com\",\"dyndns\\\\-work\\\\.com\",\"dyndns\\\\.biz\",\"dyndns\\\\.info\",\"dyndns\\\\.org\",\"dyndns\\\\.tv\",\"dyndns\\\\.ws\",\"dyndnssec\\\\.de\",\"dynns\\\\.com\",\"dynserv\\\\.org\",\"dynu\\\\.net\",\"dynuddns\\\\.com\",\"dynuddns\\\\.net\",\"dynuhosting\\\\.com\",\"dynv6\\\\.net\",\"dyroy\\\\.no\",\"dyr\\u00f8y\\\\.no\",\"d\\u00f8nna\\\\.no\",\"e12\\\\.ve\",\"e164\\\\.arpa\",\"e2b\\\\.app\",\"e4\\\\.cz\",\"e\\\\.bg\",\"e\\\\.id\",\"e\\\\.se\",\"east\\\\-kazakhstan\\\\.su\",\"easypanel\\\\.app\",\"easypanel\\\\.host\",\"eating\\\\-organic\\\\.net\",\"ebiz\\\\.tw\",\"ec\\\\.cc\",\"ecn\\\\.br\",\"eco\\\\.bj\",\"eco\\\\.br\",\"ecologia\\\\.bo\",\"ecommerce\\\\-shop\\\\.pl\",\"econo\\\\.bj\",\"economia\\\\.bo\",\"ed\\\\.ao\",\"ed\\\\.ci\",\"ed\\\\.cr\",\"ed\\\\.jp\",\"edgecompute\\\\.app\",\"edgekey\\\\-staging\\\\.net\",\"edgekey\\\\.net\",\"edgestack\\\\.me\",\"edgesuite\\\\-staging\\\\.net\",\"edgesuite\\\\.net\",\"editorx\\\\.io\",\"edu\\\\.ac\",\"edu\\\\.af\",\"edu\\\\.al\",\"edu\\\\.ao\",\"edu\\\\.ar\",\"edu\\\\.au\",\"edu\\\\.az\",\"edu\\\\.ba\",\"edu\\\\.bb\",\"edu\\\\.bd\",\"edu\\\\.bh\",\"edu\\\\.bi\",\"edu\\\\.bj\",\"edu\\\\.bm\",\"edu\\\\.bn\",\"edu\\\\.bo\",\"edu\\\\.br\",\"edu\\\\.bs\",\"edu\\\\.bt\",\"edu\\\\.bz\",\"edu\\\\.ci\",\"edu\\\\.cn\",\"edu\\\\.co\",\"edu\\\\.cu\",\"edu\\\\.cv\",\"edu\\\\.cw\",\"edu\\\\.dm\",\"edu\\\\.do\",\"edu\\\\.dz\",\"edu\\\\.ec\",\"edu\\\\.ee\",\"edu\\\\.eg\",\"edu\\\\.es\",\"edu\\\\.et\",\"edu\\\\.fj\",\"edu\\\\.fm\",\"edu\\\\.gd\",\"edu\\\\.ge\",\"edu\\\\.gh\",\"edu\\\\.gi\",\"edu\\\\.gl\",\"edu\\\\.gn\",\"edu\\\\.gp\",\"edu\\\\.gr\",\"edu\\\\.gt\",\"edu\\\\.gu\",\"edu\\\\.gy\",\"edu\\\\.hk\",\"edu\\\\.hn\",\"edu\\\\.ht\",\"edu\\\\.in\",\"edu\\\\.io\",\"edu\\\\.iq\",\"edu\\\\.it\",\"edu\\\\.jo\",\"edu\\\\.kg\",\"edu\\\\.kh\",\"edu\\\\.ki\",\"edu\\\\.km\",\"edu\\\\.kn\",\"edu\\\\.kp\",\"edu\\\\.krd\",\"edu\\\\.kw\",\"edu\\\\.ky\",\"edu\\\\.kz\",\"edu\\\\.la\",\"edu\\\\.lb\",\"edu\\\\.lc\",\"edu\\\\.lk\",\"edu\\\\.lr\",\"edu\\\\.ls\",\"edu\\\\.lv\",\"edu\\\\.ly\",\"edu\\\\.me\",\"edu\\\\.mg\",\"edu\\\\.mk\",\"edu\\\\.ml\",\"edu\\\\.mn\",\"edu\\\\.mo\",\"edu\\\\.ms\",\"edu\\\\.mt\",\"edu\\\\.mv\",\"edu\\\\.mw\",\"edu\\\\.mx\",\"edu\\\\.my\",\"edu\\\\.mz\",\"edu\\\\.ng\",\"edu\\\\.ni\",\"edu\\\\.nr\",\"edu\\\\.om\",\"edu\\\\.pa\",\"edu\\\\.pe\",\"edu\\\\.pf\",\"edu\\\\.ph\",\"edu\\\\.pk\",\"edu\\\\.pl\",\"edu\\\\.pn\",\"edu\\\\.pr\",\"edu\\\\.ps\",\"edu\\\\.pt\",\"edu\\\\.py\",\"edu\\\\.qa\",\"edu\\\\.rs\",\"edu\\\\.ru\",\"edu\\\\.sa\",\"edu\\\\.sb\",\"edu\\\\.sc\",\"edu\\\\.sd\",\"edu\\\\.sg\",\"edu\\\\.sl\",\"edu\\\\.sn\",\"edu\\\\.so\",\"edu\\\\.ss\",\"edu\\\\.st\",\"edu\\\\.sv\",\"edu\\\\.sy\",\"edu\\\\.tj\",\"edu\\\\.tm\",\"edu\\\\.to\",\"edu\\\\.tr\",\"edu\\\\.tt\",\"edu\\\\.tw\",\"edu\\\\.ua\",\"edu\\\\.ug\",\"edu\\\\.uy\",\"edu\\\\.vc\",\"edu\\\\.ve\",\"edu\\\\.vg\",\"edu\\\\.vn\",\"edu\\\\.vu\",\"edu\\\\.ws\",\"edu\\\\.ye\",\"edu\\\\.za\",\"edu\\\\.zm\",\"educator\\\\.aero\",\"edugit\\\\.io\",\"ee\\\\.cd\",\"eek\\\\.jp\",\"eero\\\\-stage\\\\.online\",\"eero\\\\.online\",\"egersund\\\\.no\",\"egoism\\\\.jp\",\"ehime\\\\.jp\",\"eid\\\\.no\",\"eidfjord\\\\.no\",\"eidsberg\\\\.no\",\"eidskog\\\\.no\",\"eidsvoll\\\\.no\",\"eigersund\\\\.no\",\"ekloges\\\\.cy\",\"elasticbeanstalk\\\\.com\",\"elblag\\\\.pl\",\"elementor\\\\.cloud\",\"elementor\\\\.cool\",\"elf\\\\.site\",\"eliv\\\\-api\\\\.kr\",\"eliv\\\\-cdn\\\\.kr\",\"eliv\\\\-dns\\\\.kr\",\"elk\\\\.pl\",\"elverum\\\\.no\",\"emb\\\\.kw\",\"embaixada\\\\.st\",\"emergency\\\\.aero\",\"emergent\\\\.cloud\",\"emergent\\\\.host\",\"emilia\\\\-romagna\\\\.it\",\"emiliaromagna\\\\.it\",\"emp\\\\.br\",\"emprende\\\\.ve\",\"empresa\\\\.bo\",\"emr\\\\.it\",\"en\\\\.it\",\"encoreapi\\\\.com\",\"encr\\\\.app\",\"endofinternet\\\\.net\",\"endofinternet\\\\.org\",\"endoftheinternet\\\\.org\",\"enebakk\\\\.no\",\"enf\\\\.br\",\"eng\\\\.br\",\"eng\\\\.ec\",\"eng\\\\.jo\",\"eng\\\\.pro\",\"engerdal\\\\.no\",\"engine\\\\.aero\",\"engineer\\\\.aero\",\"enna\\\\.it\",\"ens\\\\.tn\",\"enscaled\\\\.sg\",\"enterprisecloud\\\\.nu\",\"entertainment\\\\.aero\",\"entrypages\\\\.net\",\"equipment\\\\.aero\",\"er\\\\.in\",\"erotica\\\\.hu\",\"erotika\\\\.hu\",\"erp\\\\.dev\",\"es\\\\.kr\",\"esm\\\\.ec\",\"esp\\\\.br\",\"est\\\\-a\\\\-la\\\\-maison\\\\.com\",\"est\\\\-a\\\\-la\\\\-masion\\\\.com\",\"est\\\\-le\\\\-patron\\\\.com\",\"est\\\\-mon\\\\-blogueur\\\\.com\",\"est\\\\.pr\",\"etc\\\\.br\",\"eti\\\\.br\",\"etne\\\\.no\",\"etnedal\\\\.no\",\"eu1\\\\-plenit\\\\.com\",\"eu\\\\.cc\",\"eu\\\\.com\",\"eu\\\\.int\",\"eu\\\\.org\",\"eun\\\\.eg\",\"eureka\\\\.zone\",\"eurodir\\\\.ru\",\"evenassi\\\\.no\",\"evenes\\\\.no\",\"even\\u00e1\\u0161\\u0161i\\\\.no\",\"evje\\\\-og\\\\-hornnes\\\\.no\",\"exchange\\\\.aero\",\"exe\\\\.xyz\",\"exnet\\\\.su\",\"experts\\\\-comptables\\\\.fr\",\"expo\\\\.app\",\"express\\\\.aero\",\"f5\\\\.si\",\"f\\\\.bg\",\"f\\\\.se\",\"faable\\\\.link\",\"fakefur\\\\.jp\",\"fam\\\\.pk\",\"familyds\\\\.com\",\"familyds\\\\.net\",\"familyds\\\\.org\",\"fantasyleague\\\\.cc\",\"far\\\\.br\",\"farsund\\\\.no\",\"fashionstore\\\\.jp\",\"fastedge\\\\.app\",\"fastly\\\\-edge\\\\.com\",\"fastly\\\\-terrarium\\\\.com\",\"fastlylb\\\\.net\",\"fastvps\\\\-server\\\\.com\",\"fastvps\\\\.host\",\"fastvps\\\\.site\",\"fauske\\\\.no\",\"fbx\\\\-os\\\\.fr\",\"fbxos\\\\.fr\",\"fc\\\\.it\",\"fe\\\\.it\",\"federation\\\\.aero\",\"fedje\\\\.no\",\"fedorainfracloud\\\\.org\",\"fedorapeople\\\\.org\",\"feedback\\\\.ac\",\"feira\\\\.br\",\"fem\\\\.jp\",\"fermo\\\\.it\",\"ferrara\\\\.it\",\"ferrite\\\\.run\",\"feste\\\\-ip\\\\.net\",\"fet\\\\.no\",\"fetsund\\\\.no\",\"fg\\\\.it\",\"fh\\\\-muenster\\\\.io\",\"fh\\\\.se\",\"fhs\\\\.no\",\"fhsk\\\\.se\",\"fhv\\\\.se\",\"fi\\\\.cr\",\"fi\\\\.it\",\"fie\\\\.ee\",\"figma\\\\-gov\\\\.site\",\"figma\\\\.site\",\"filegear\\\\-sg\\\\.me\",\"filegear\\\\.me\",\"film\\\\.hu\",\"fin\\\\.ec\",\"fin\\\\.in\",\"fin\\\\.tn\",\"finnoy\\\\.no\",\"finn\\u00f8y\\\\.no\",\"firebaseapp\\\\.com\",\"firenze\\\\.it\",\"firewall\\\\-gateway\\\\.com\",\"firewall\\\\-gateway\\\\.de\",\"firewall\\\\-gateway\\\\.net\",\"firewalledreplit\\\\.co\",\"firm\\\\.dk\",\"firm\\\\.ht\",\"firm\\\\.in\",\"firm\\\\.nf\",\"firm\\\\.ng\",\"firm\\\\.ro\",\"firm\\\\.ve\",\"fitjar\\\\.no\",\"fj\\\\.cn\",\"fj\\\\.kg\",\"fjaler\\\\.no\",\"fjell\\\\.no\",\"fl\\\\.us\",\"fla\\\\.no\",\"flakstad\\\\.no\",\"flatanger\\\\.no\",\"fldrv\\\\.com\",\"flekkefjord\\\\.no\",\"flesberg\\\\.no\",\"flier\\\\.jp\",\"flight\\\\.aero\",\"flog\\\\.br\",\"flop\\\\.jp\",\"floppy\\\\.jp\",\"flora\\\\.no\",\"florence\\\\.it\",\"floripa\\\\.br\",\"floro\\\\.no\",\"flor\\u00f8\\\\.no\",\"flutterflow\\\\.app\",\"fly\\\\.dev\",\"flypod\\\\.page\",\"fl\\u00e5\\\\.no\",\"fm\\\\.br\",\"fm\\\\.it\",\"fm\\\\.jo\",\"fm\\\\.no\",\"fnd\\\\.br\",\"foggia\\\\.it\",\"folkebibl\\\\.no\",\"folldal\\\\.no\",\"fool\\\\.jp\",\"for\\\\-better\\\\.biz\",\"for\\\\-more\\\\.biz\",\"for\\\\-our\\\\.info\",\"for\\\\-some\\\\.biz\",\"for\\\\-the\\\\.biz\",\"forde\\\\.no\",\"forgeblocks\\\\.com\",\"forli\\\\-cesena\\\\.it\",\"forlicesena\\\\.it\",\"forl\\u00ec\\\\-cesena\\\\.it\",\"forl\\u00eccesena\\\\.it\",\"forms\\\\.ac\",\"forsand\\\\.no\",\"fortal\\\\.br\",\"forum\\\\.hu\",\"forumz\\\\.info\",\"fosnes\\\\.no\",\"fot\\\\.br\",\"fot\\\\.ec\",\"foundable\\\\.app\",\"foz\\\\.br\",\"fr\\\\.it\",\"framer\\\\.ai\",\"framer\\\\.app\",\"framer\\\\.media\",\"framer\\\\.photos\",\"framer\\\\.website\",\"framer\\\\.wiki\",\"framercanvas\\\\.com\",\"framersandbox\\\\.com\",\"frana\\\\.no\",\"fredrikstad\\\\.no\",\"freebox\\\\-os\\\\.com\",\"freebox\\\\-os\\\\.fr\",\"freeboxos\\\\.com\",\"freeboxos\\\\.fr\",\"freeddns\\\\.org\",\"freeddns\\\\.us\",\"freedesktop\\\\.org\",\"freemyip\\\\.com\",\"freesite\\\\.host\",\"freight\\\\.aero\",\"frenchkiss\\\\.jp\",\"freshasite\\\\.com\",\"friuli\\\\-v\\\\-giulia\\\\.it\",\"friuli\\\\-ve\\\\-giulia\\\\.it\",\"friuli\\\\-vegiulia\\\\.it\",\"friuli\\\\-venezia\\\\-giulia\\\\.it\",\"friuli\\\\-veneziagiulia\\\\.it\",\"friuli\\\\-vgiulia\\\\.it\",\"friuliv\\\\-giulia\\\\.it\",\"friulive\\\\-giulia\\\\.it\",\"friulivegiulia\\\\.it\",\"friulivenezia\\\\-giulia\\\\.it\",\"friuliveneziagiulia\\\\.it\",\"friulivgiulia\\\\.it\",\"frmr\\\\.app\",\"frmr\\\\.build\",\"frmr\\\\.link\",\"frmr\\\\.run\",\"frogn\\\\.no\",\"froland\\\\.no\",\"from\\\\-ak\\\\.com\",\"from\\\\-al\\\\.com\",\"from\\\\-ar\\\\.com\",\"from\\\\-az\\\\.net\",\"from\\\\-ca\\\\.com\",\"from\\\\-co\\\\.net\",\"from\\\\-ct\\\\.com\",\"from\\\\-dc\\\\.com\",\"from\\\\-de\\\\.com\",\"from\\\\-fl\\\\.com\",\"from\\\\-ga\\\\.com\",\"from\\\\-hi\\\\.com\",\"from\\\\-ia\\\\.com\",\"from\\\\-id\\\\.com\",\"from\\\\-il\\\\.com\",\"from\\\\-in\\\\.com\",\"from\\\\-ks\\\\.com\",\"from\\\\-ky\\\\.com\",\"from\\\\-la\\\\.net\",\"from\\\\-ma\\\\.com\",\"from\\\\-md\\\\.com\",\"from\\\\-me\\\\.org\",\"from\\\\-mi\\\\.com\",\"from\\\\-mn\\\\.com\",\"from\\\\-mo\\\\.com\",\"from\\\\-ms\\\\.com\",\"from\\\\-mt\\\\.com\",\"from\\\\-nc\\\\.com\",\"from\\\\-nd\\\\.com\",\"from\\\\-ne\\\\.com\",\"from\\\\-nh\\\\.com\",\"from\\\\-nj\\\\.com\",\"from\\\\-nm\\\\.com\",\"from\\\\-nv\\\\.com\",\"from\\\\-ny\\\\.net\",\"from\\\\-oh\\\\.com\",\"from\\\\-ok\\\\.com\",\"from\\\\-or\\\\.com\",\"from\\\\-pa\\\\.com\",\"from\\\\-pr\\\\.com\",\"from\\\\-ri\\\\.com\",\"from\\\\-sc\\\\.com\",\"from\\\\-sd\\\\.com\",\"from\\\\-tn\\\\.com\",\"from\\\\-tx\\\\.com\",\"from\\\\-ut\\\\.com\",\"from\\\\-va\\\\.com\",\"from\\\\-vt\\\\.com\",\"from\\\\-wa\\\\.com\",\"from\\\\-wi\\\\.com\",\"from\\\\-wv\\\\.com\",\"from\\\\-wy\\\\.com\",\"from\\\\.hr\",\"from\\\\.tv\",\"frosinone\\\\.it\",\"frosta\\\\.no\",\"froya\\\\.no\",\"fr\\u00e6na\\\\.no\",\"fr\\u00f8ya\\\\.no\",\"fs\\\\.kg\",\"fspages\\\\.org\",\"fst\\\\.br\",\"ftpaccess\\\\.cc\",\"fuel\\\\.aero\",\"fuettertdasnetz\\\\.de\",\"fukui\\\\.jp\",\"fukuoka\\\\.jp\",\"fukushima\\\\.jp\",\"funnels\\\\.cx\",\"fuoisku\\\\.no\",\"fuossko\\\\.no\",\"furry\\\\.biz\",\"fusa\\\\.no\",\"fusebase\\\\.site\",\"futurehosting\\\\.at\",\"futuremailing\\\\.at\",\"fvg\\\\.it\",\"fylkesbibl\\\\.no\",\"fyresdal\\\\.no\",\"f\\u00f8rde\\\\.no\",\"g12\\\\.br\",\"g\\\\.bg\",\"g\\\\.se\",\"ga\\\\.us\",\"gadget\\\\.app\",\"gadget\\\\.host\",\"gaivuotna\\\\.no\",\"gal\\\\.ec\",\"galsa\\\\.no\",\"game\\\\-host\\\\.org\",\"game\\\\-server\\\\.cc\",\"game\\\\.tw\",\"games\\\\.hu\",\"gamvik\\\\.no\",\"gangaviika\\\\.no\",\"gangwon\\\\.kr\",\"gaular\\\\.no\",\"gausdal\\\\.no\",\"gb\\\\.net\",\"gc\\\\.ca\",\"gcorecdn\\\\.com\",\"gd\\\\.cn\",\"gda\\\\.pl\",\"gdansk\\\\.pl\",\"gdynia\\\\.pl\",\"ge\\\\.it\",\"geek\\\\.nz\",\"geekgalaxy\\\\.com\",\"gen\\\\.in\",\"gen\\\\.ng\",\"gen\\\\.nz\",\"gen\\\\.tr\",\"genoa\\\\.it\",\"genova\\\\.it\",\"gentapps\\\\.com\",\"gentlentapis\\\\.com\",\"geo\\\\.br\",\"georgia\\\\.su\",\"getadri\\\\.app\",\"getmyip\\\\.com\",\"gets\\\\-it\\\\.net\",\"ggf\\\\.br\",\"ggff\\\\.net\",\"gialai\\\\.vn\",\"giehtavuoatna\\\\.no\",\"gielda\\\\.no\",\"gifu\\\\.jp\",\"giize\\\\.com\",\"gildeskal\\\\.no\",\"gildesk\\u00e5l\\\\.no\",\"ginta\\\\.page\",\"girlfriend\\\\.jp\",\"girly\\\\.jp\",\"giske\\\\.no\",\"git\\\\-repos\\\\.de\",\"gitbook\\\\.io\",\"github\\\\.app\",\"github\\\\.io\",\"githubpreview\\\\.dev\",\"githubusercontent\\\\.com\",\"gitlab\\\\.io\",\"gitmoap\\\\.page\",\"gitpage\\\\.si\",\"gjemnes\\\\.no\",\"gjerdrum\\\\.no\",\"gjerstad\\\\.no\",\"gjesdal\\\\.no\",\"gjovik\\\\.no\",\"gj\\u00f8vik\\\\.no\",\"gkp\\\\.pk\",\"gleeze\\\\.com\",\"glideos\\\\.app\",\"gliding\\\\.aero\",\"gliwice\\\\.pl\",\"glogow\\\\.pl\",\"gloomy\\\\.jp\",\"gloppen\\\\.no\",\"gmina\\\\.pl\",\"gniezno\\\\.pl\",\"go\\\\.ci\",\"go\\\\.cr\",\"go\\\\.id\",\"go\\\\.it\",\"go\\\\.jp\",\"go\\\\.ke\",\"go\\\\.kr\",\"go\\\\.th\",\"go\\\\.tj\",\"go\\\\.tz\",\"go\\\\.ug\",\"gob\\\\.ar\",\"gob\\\\.bo\",\"gob\\\\.cl\",\"gob\\\\.cu\",\"gob\\\\.do\",\"gob\\\\.ec\",\"gob\\\\.es\",\"gob\\\\.gt\",\"gob\\\\.hn\",\"gob\\\\.mx\",\"gob\\\\.ni\",\"gob\\\\.pa\",\"gob\\\\.pe\",\"gob\\\\.pk\",\"gob\\\\.sv\",\"gob\\\\.ve\",\"gog\\\\.pk\",\"goiania\\\\.br\",\"goip\\\\.de\",\"gok\\\\.pk\",\"gol\\\\.no\",\"golffan\\\\.us\",\"gonna\\\\.jp\",\"googleapis\\\\.com\",\"googlecode\\\\.com\",\"gop\\\\.pk\",\"gorizia\\\\.it\",\"gorlice\\\\.pl\",\"gos\\\\.pk\",\"gotdns\\\\.ch\",\"gotdns\\\\.com\",\"gotdns\\\\.org\",\"gotpantheon\\\\.com\",\"goupile\\\\.fr\",\"gouv\\\\.ci\",\"gouv\\\\.fr\",\"gouv\\\\.ht\",\"gouv\\\\.km\",\"gouv\\\\.ml\",\"gouv\\\\.sn\",\"gov\\\\.ac\",\"gov\\\\.ae\",\"gov\\\\.af\",\"gov\\\\.al\",\"gov\\\\.ao\",\"gov\\\\.ar\",\"gov\\\\.as\",\"gov\\\\.au\",\"gov\\\\.az\",\"gov\\\\.ba\",\"gov\\\\.bb\",\"gov\\\\.bd\",\"gov\\\\.bf\",\"gov\\\\.bh\",\"gov\\\\.bm\",\"gov\\\\.bn\",\"gov\\\\.br\",\"gov\\\\.bs\",\"gov\\\\.bt\",\"gov\\\\.bw\",\"gov\\\\.by\",\"gov\\\\.bz\",\"gov\\\\.cd\",\"gov\\\\.cl\",\"gov\\\\.cm\",\"gov\\\\.cn\",\"gov\\\\.co\",\"gov\\\\.cx\",\"gov\\\\.cy\",\"gov\\\\.cz\",\"gov\\\\.de\",\"gov\\\\.dm\",\"gov\\\\.do\",\"gov\\\\.dz\",\"gov\\\\.ec\",\"gov\\\\.ee\",\"gov\\\\.eg\",\"gov\\\\.et\",\"gov\\\\.fj\",\"gov\\\\.gd\",\"gov\\\\.ge\",\"gov\\\\.gh\",\"gov\\\\.gi\",\"gov\\\\.gn\",\"gov\\\\.gr\",\"gov\\\\.gu\",\"gov\\\\.gy\",\"gov\\\\.hk\",\"gov\\\\.ie\",\"gov\\\\.il\",\"gov\\\\.in\",\"gov\\\\.io\",\"gov\\\\.iq\",\"gov\\\\.ir\",\"gov\\\\.it\",\"gov\\\\.jo\",\"gov\\\\.kg\",\"gov\\\\.kh\",\"gov\\\\.ki\",\"gov\\\\.km\",\"gov\\\\.kn\",\"gov\\\\.kp\",\"gov\\\\.kw\",\"gov\\\\.kz\",\"gov\\\\.la\",\"gov\\\\.lb\",\"gov\\\\.lc\",\"gov\\\\.lk\",\"gov\\\\.lr\",\"gov\\\\.ls\",\"gov\\\\.lt\",\"gov\\\\.lv\",\"gov\\\\.ly\",\"gov\\\\.ma\",\"gov\\\\.me\",\"gov\\\\.mg\",\"gov\\\\.mk\",\"gov\\\\.ml\",\"gov\\\\.mn\",\"gov\\\\.mo\",\"gov\\\\.mr\",\"gov\\\\.ms\",\"gov\\\\.mu\",\"gov\\\\.mv\",\"gov\\\\.mw\",\"gov\\\\.my\",\"gov\\\\.mz\",\"gov\\\\.na\",\"gov\\\\.ng\",\"gov\\\\.nl\",\"gov\\\\.nr\",\"gov\\\\.om\",\"gov\\\\.ph\",\"gov\\\\.pk\",\"gov\\\\.pl\",\"gov\\\\.pn\",\"gov\\\\.pr\",\"gov\\\\.ps\",\"gov\\\\.pt\",\"gov\\\\.pw\",\"gov\\\\.py\",\"gov\\\\.qa\",\"gov\\\\.rs\",\"gov\\\\.ru\",\"gov\\\\.rw\",\"gov\\\\.sa\",\"gov\\\\.sb\",\"gov\\\\.sc\",\"gov\\\\.scot\",\"gov\\\\.sd\",\"gov\\\\.sg\",\"gov\\\\.sh\",\"gov\\\\.sl\",\"gov\\\\.so\",\"gov\\\\.ss\",\"gov\\\\.sx\",\"gov\\\\.sy\",\"gov\\\\.tj\",\"gov\\\\.tl\",\"gov\\\\.tm\",\"gov\\\\.tn\",\"gov\\\\.to\",\"gov\\\\.tr\",\"gov\\\\.tt\",\"gov\\\\.tw\",\"gov\\\\.ua\",\"gov\\\\.ug\",\"gov\\\\.uk\",\"gov\\\\.vc\",\"gov\\\\.ve\",\"gov\\\\.vn\",\"gov\\\\.ws\",\"gov\\\\.ye\",\"gov\\\\.za\",\"gov\\\\.zm\",\"gov\\\\.zw\",\"government\\\\.aero\",\"govt\\\\.nz\",\"gr\\\\.com\",\"gr\\\\.it\",\"gr\\\\.jp\",\"grafana\\\\-dev\\\\.net\",\"grajewo\\\\.pl\",\"gran\\\\.no\",\"grane\\\\.no\",\"granvin\\\\.no\",\"graphic\\\\.design\",\"gratangen\\\\.no\",\"grayjayleagues\\\\.com\",\"greater\\\\.jp\",\"grebedoc\\\\.dev\",\"greta\\\\.fr\",\"greybull\\\\.site\",\"grimstad\\\\.no\",\"grok\\\\.me\",\"groks\\\\-the\\\\.info\",\"groks\\\\-this\\\\.info\",\"grondar\\\\.za\",\"grong\\\\.no\",\"grosseto\\\\.it\",\"groundhandling\\\\.aero\",\"group\\\\.aero\",\"grozny\\\\.ru\",\"grozny\\\\.su\",\"grp\\\\.lk\",\"gru\\\\.br\",\"grue\\\\.no\",\"gs\\\\.cn\",\"gsj\\\\.bz\",\"gsm\\\\.pl\",\"gu\\\\.cc\",\"gu\\\\.us\",\"guam\\\\.gu\",\"gub\\\\.uy\",\"gujarat\\\\.in\",\"gulen\\\\.no\",\"gunma\\\\.jp\",\"guovdageaidnu\\\\.no\",\"gv\\\\.ao\",\"gv\\\\.at\",\"gv\\\\.uy\",\"gv\\\\.vc\",\"gwangju\\\\.kr\",\"gx\\\\.cn\",\"gye\\\\.ec\",\"gyeongbuk\\\\.kr\",\"gyeonggi\\\\.kr\",\"gyeongnam\\\\.kr\",\"gz\\\\.cn\",\"g\\u00e1ivuotna\\\\.no\",\"g\\u00e1ls\\u00e1\\\\.no\",\"g\\u00e1\\u014bgaviika\\\\.no\",\"g\\u00fcnstigbestellen\\\\.de\",\"g\\u00fcnstigliefern\\\\.de\",\"h\\\\.bg\",\"h\\\\.se\",\"ha\\\\.cn\",\"ha\\\\.no\",\"habmer\\\\.no\",\"hacca\\\\.jp\",\"hackclub\\\\.app\",\"hadsel\\\\.no\",\"hagebostad\\\\.no\",\"hagiang\\\\.vn\",\"haiduong\\\\.vn\",\"haiphong\\\\.vn\",\"halden\\\\.no\",\"half\\\\.host\",\"halfmoon\\\\.jp\",\"halsa\\\\.no\",\"ham\\\\-radio\\\\-op\\\\.net\",\"hamar\\\\.no\",\"hamaroy\\\\.no\",\"hamar\\u00f8y\\\\.no\",\"hammarfeasta\\\\.no\",\"hammerfest\\\\.no\",\"hanam\\\\.vn\",\"handcrafted\\\\.jp\",\"hanggliding\\\\.aero\",\"hanoi\\\\.vn\",\"hapmir\\\\.no\",\"haram\\\\.no\",\"hareid\\\\.no\",\"harstad\\\\.no\",\"hashbang\\\\.sh\",\"hasura\\\\-app\\\\.io\",\"hasura\\\\.app\",\"hasvik\\\\.no\",\"hateblo\\\\.jp\",\"hatenablog\\\\.com\",\"hatenablog\\\\.jp\",\"hatenadiary\\\\.com\",\"hatenadiary\\\\.jp\",\"hatenadiary\\\\.org\",\"hatinh\\\\.vn\",\"hattfjelldal\\\\.no\",\"haugesund\\\\.no\",\"haugiang\\\\.vn\",\"hb\\\\.cn\",\"he\\\\.cn\",\"health\\\\-carereform\\\\.com\",\"health\\\\.nz\",\"health\\\\.vn\",\"heavy\\\\.jp\",\"heimdns\\\\.de\",\"heimdns\\\\.online\",\"heiyu\\\\.space\",\"helioho\\\\.st\",\"heliohost\\\\.us\",\"hemne\\\\.no\",\"hemnes\\\\.no\",\"hemsedal\\\\.no\",\"hepforge\\\\.org\",\"her\\\\.jp\",\"herad\\\\.no\",\"hercules\\\\-dev\\\\.com\",\"here\\\\-apps\\\\.io\",\"here\\\\-for\\\\-more\\\\.info\",\"here\\\\.now\",\"herokuapp\\\\.com\",\"heteml\\\\.net\",\"heyflow\\\\.page\",\"heyflow\\\\.site\",\"hf\\\\.space\",\"hi\\\\.cn\",\"hi\\\\.us\",\"hicam\\\\.net\",\"hidns\\\\.cc\",\"hidns\\\\.co\",\"hidns\\\\.vip\",\"hiho\\\\.jp\",\"hippy\\\\.jp\",\"hiroshima\\\\.jp\",\"hitra\\\\.no\",\"hjartdal\\\\.no\",\"hjelmeland\\\\.no\",\"hk\\\\.cn\",\"hk\\\\.com\",\"hk\\\\.org\",\"hl\\\\.cn\",\"hl\\\\.no\",\"hlx\\\\.live\",\"hlx\\\\.page\",\"hm\\\\.no\",\"hn\\\\.cn\",\"hoabinh\\\\.vn\",\"hobby\\\\-site\\\\.com\",\"hobby\\\\-site\\\\.org\",\"hobol\\\\.no\",\"hob\\u00f8l\\\\.no\",\"hof\\\\.no\",\"hokkaido\\\\.jp\",\"hokksund\\\\.no\",\"hol\\\\.no\",\"hole\\\\.no\",\"holmestrand\\\\.no\",\"holtalen\\\\.no\",\"holt\\u00e5len\\\\.no\",\"holy\\\\.jp\",\"home64\\\\.de\",\"home\\\\-webserver\\\\.de\",\"home\\\\.arpa\",\"homebuilt\\\\.aero\",\"homedns\\\\.org\",\"homeftp\\\\.net\",\"homeftp\\\\.org\",\"homeip\\\\.net\",\"homelinux\\\\.com\",\"homelinux\\\\.net\",\"homelinux\\\\.org\",\"homesecuritymac\\\\.com\",\"homesecuritypc\\\\.com\",\"homesklep\\\\.pl\",\"homeunix\\\\.com\",\"homeunix\\\\.net\",\"homeunix\\\\.org\",\"honefoss\\\\.no\",\"hoplix\\\\.shop\",\"hopto\\\\.me\",\"hopto\\\\.org\",\"hornindal\\\\.no\",\"horten\\\\.no\",\"hosp\\\\.uk\",\"hosted\\\\-by\\\\-files\\\\.com\",\"hostedpi\\\\.com\",\"hostilo\\\\.page\",\"hosting\\\\-cluster\\\\.nl\",\"hostney\\\\.app\",\"hostney\\\\.cloud\",\"hostyhosting\\\\.io\",\"hotel\\\\.hu\",\"hotel\\\\.lk\",\"hotel\\\\.tz\",\"hotelwithflight\\\\.com\",\"hoyanger\\\\.no\",\"hoylandet\\\\.no\",\"hra\\\\.health\",\"hrsn\\\\.dev\",\"hs\\\\.kr\",\"hstgr\\\\.cloud\",\"html2site\\\\.com\",\"httpbin\\\\.org\",\"hu\\\\.net\",\"hue\\\\.vn\",\"huissier\\\\-justice\\\\.fr\",\"hungry\\\\.jp\",\"hungyen\\\\.vn\",\"hurdal\\\\.no\",\"hurum\\\\.no\",\"hvaler\\\\.no\",\"hyllestad\\\\.no\",\"hyogo\\\\.jp\",\"hypernode\\\\.io\",\"h\\u00e1bmer\\\\.no\",\"h\\u00e1mm\\u00e1rfeasta\\\\.no\",\"h\\u00e1pmir\\\\.no\",\"h\\u00e4kkinen\\\\.fi\",\"h\\u00e5\\\\.no\",\"h\\u00e6gebostad\\\\.no\",\"h\\u00f8nefoss\\\\.no\",\"h\\u00f8yanger\\\\.no\",\"h\\u00f8ylandet\\\\.no\",\"i234\\\\.me\",\"i\\\\.bg\",\"i\\\\.ng\",\"i\\\\.ph\",\"i\\\\.se\",\"ia\\\\.bo\",\"ia\\\\.br\",\"ia\\\\.us\",\"ia\\\\.ve\",\"iamallama\\\\.com\",\"ibaraki\\\\.jp\",\"ibestad\\\\.no\",\"ibr\\\\.ec\",\"ibxos\\\\.it\",\"icp0\\\\.io\",\"icp1\\\\.io\",\"icurus\\\\.jp\",\"id\\\\.au\",\"id\\\\.bd\",\"id\\\\.cv\",\"id\\\\.fj\",\"id\\\\.ir\",\"id\\\\.lv\",\"id\\\\.ly\",\"id\\\\.us\",\"id\\\\.vn\",\"idf\\\\.il\",\"idrett\\\\.no\",\"idv\\\\.hk\",\"idv\\\\.tw\",\"if\\\\.ua\",\"iglesias\\\\-carbonia\\\\.it\",\"iglesiascarbonia\\\\.it\",\"iki\\\\.fi\",\"il\\\\.us\",\"ilawa\\\\.pl\",\"iliadboxos\\\\.it\",\"ilovecollege\\\\.info\",\"im\\\\.it\",\"imb\\\\.br\",\"imperia\\\\.it\",\"in\\\\-addr\\\\.arpa\",\"in\\\\-berlin\\\\.de\",\"in\\\\-brb\\\\.de\",\"in\\\\-butter\\\\.de\",\"in\\\\-dsl\\\\.de\",\"in\\\\-dsl\\\\.net\",\"in\\\\-dsl\\\\.org\",\"in\\\\-the\\\\-band\\\\.net\",\"in\\\\-vpn\\\\.de\",\"in\\\\-vpn\\\\.net\",\"in\\\\-vpn\\\\.org\",\"in\\\\.net\",\"in\\\\.ni\",\"in\\\\.rs\",\"in\\\\.th\",\"in\\\\.ua\",\"in\\\\.us\",\"inc\\\\.hk\",\"incheon\\\\.kr\",\"ind\\\\.br\",\"ind\\\\.gt\",\"ind\\\\.in\",\"ind\\\\.kw\",\"ind\\\\.tn\",\"independent\\\\-commission\\\\.uk\",\"independent\\\\-inquest\\\\.uk\",\"independent\\\\-inquiry\\\\.uk\",\"independent\\\\-panel\\\\.uk\",\"independent\\\\-review\\\\.uk\",\"inderoy\\\\.no\",\"inder\\u00f8y\\\\.no\",\"indevs\\\\.in\",\"indigena\\\\.bo\",\"industria\\\\.bo\",\"inf\\\\.br\",\"inf\\\\.cu\",\"inf\\\\.mk\",\"inf\\\\.ua\",\"info\\\\.az\",\"info\\\\.bb\",\"info\\\\.bd\",\"info\\\\.bj\",\"info\\\\.bo\",\"info\\\\.cx\",\"info\\\\.ec\",\"info\\\\.eg\",\"info\\\\.et\",\"info\\\\.fj\",\"info\\\\.gu\",\"info\\\\.ht\",\"info\\\\.hu\",\"info\\\\.in\",\"info\\\\.ke\",\"info\\\\.ki\",\"info\\\\.la\",\"info\\\\.ls\",\"info\\\\.ml\",\"info\\\\.mv\",\"info\\\\.nf\",\"info\\\\.ni\",\"info\\\\.nr\",\"info\\\\.pl\",\"info\\\\.pr\",\"info\\\\.ro\",\"info\\\\.sd\",\"info\\\\.tn\",\"info\\\\.tr\",\"info\\\\.tt\",\"info\\\\.tz\",\"info\\\\.ve\",\"info\\\\.vn\",\"info\\\\.zm\",\"infusion\\\\-ai\\\\.cloud\",\"ing\\\\.pa\",\"ingatlan\\\\.hu\",\"inst\\\\.ml\",\"insurance\\\\.aero\",\"int\\\\.apple\",\"int\\\\.ar\",\"int\\\\.az\",\"int\\\\.bo\",\"int\\\\.ci\",\"int\\\\.cv\",\"int\\\\.in\",\"int\\\\.la\",\"int\\\\.lk\",\"int\\\\.mv\",\"int\\\\.mw\",\"int\\\\.ni\",\"int\\\\.pt\",\"int\\\\.ru\",\"int\\\\.tj\",\"int\\\\.ve\",\"int\\\\.vn\",\"int\\\\.yt\",\"internet\\\\-dns\\\\.de\",\"internet\\\\.in\",\"intl\\\\.tn\",\"intouch\\\\.email\",\"io\\\\.in\",\"io\\\\.kr\",\"io\\\\.vn\",\"iobb\\\\.net\",\"iopsys\\\\.se\",\"ip6\\\\.arpa\",\"ip\\\\-ddns\\\\.com\",\"ip\\\\-dynamic\\\\.org\",\"ipifony\\\\.net\",\"iptime\\\\.org\",\"ipv64\\\\.de\",\"ipv64\\\\.net\",\"iqhs\\\\.pl\",\"ir\\\\.md\",\"iris\\\\.arpa\",\"is\\\\-a\\\\-anarchist\\\\.com\",\"is\\\\-a\\\\-blogger\\\\.com\",\"is\\\\-a\\\\-bookkeeper\\\\.com\",\"is\\\\-a\\\\-bruinsfan\\\\.org\",\"is\\\\-a\\\\-bulls\\\\-fan\\\\.com\",\"is\\\\-a\\\\-candidate\\\\.org\",\"is\\\\-a\\\\-caterer\\\\.com\",\"is\\\\-a\\\\-celticsfan\\\\.org\",\"is\\\\-a\\\\-chef\\\\.com\",\"is\\\\-a\\\\-chef\\\\.net\",\"is\\\\-a\\\\-chef\\\\.org\",\"is\\\\-a\\\\-conservative\\\\.com\",\"is\\\\-a\\\\-cpa\\\\.com\",\"is\\\\-a\\\\-cubicle\\\\-slave\\\\.com\",\"is\\\\-a\\\\-democrat\\\\.com\",\"is\\\\-a\\\\-designer\\\\.com\",\"is\\\\-a\\\\-doctor\\\\.com\",\"is\\\\-a\\\\-financialadvisor\\\\.com\",\"is\\\\-a\\\\-fullstack\\\\.dev\",\"is\\\\-a\\\\-geek\\\\.com\",\"is\\\\-a\\\\-geek\\\\.net\",\"is\\\\-a\\\\-geek\\\\.org\",\"is\\\\-a\\\\-good\\\\.dev\",\"is\\\\-a\\\\-green\\\\.com\",\"is\\\\-a\\\\-guru\\\\.com\",\"is\\\\-a\\\\-hard\\\\-worker\\\\.com\",\"is\\\\-a\\\\-hunter\\\\.com\",\"is\\\\-a\\\\-knight\\\\.org\",\"is\\\\-a\\\\-landscaper\\\\.com\",\"is\\\\-a\\\\-lawyer\\\\.com\",\"is\\\\-a\\\\-liberal\\\\.com\",\"is\\\\-a\\\\-libertarian\\\\.com\",\"is\\\\-a\\\\-linux\\\\-user\\\\.org\",\"is\\\\-a\\\\-llama\\\\.com\",\"is\\\\-a\\\\-musician\\\\.com\",\"is\\\\-a\\\\-nascarfan\\\\.com\",\"is\\\\-a\\\\-nurse\\\\.com\",\"is\\\\-a\\\\-painter\\\\.com\",\"is\\\\-a\\\\-patsfan\\\\.org\",\"is\\\\-a\\\\-personaltrainer\\\\.com\",\"is\\\\-a\\\\-photographer\\\\.com\",\"is\\\\-a\\\\-player\\\\.com\",\"is\\\\-a\\\\-republican\\\\.com\",\"is\\\\-a\\\\-rockstar\\\\.com\",\"is\\\\-a\\\\-socialist\\\\.com\",\"is\\\\-a\\\\-soxfan\\\\.org\",\"is\\\\-a\\\\-student\\\\.com\",\"is\\\\-a\\\\-teacher\\\\.com\",\"is\\\\-a\\\\-techie\\\\.com\",\"is\\\\-a\\\\-therapist\\\\.com\",\"is\\\\-a\\\\.dev\",\"is\\\\-a\\\\.si\",\"is\\\\-an\\\\-accountant\\\\.com\",\"is\\\\-an\\\\-actor\\\\.com\",\"is\\\\-an\\\\-actress\\\\.com\",\"is\\\\-an\\\\-anarchist\\\\.com\",\"is\\\\-an\\\\-artist\\\\.com\",\"is\\\\-an\\\\-engineer\\\\.com\",\"is\\\\-an\\\\-entertainer\\\\.com\",\"is\\\\-by\\\\.us\",\"is\\\\-certified\\\\.com\",\"is\\\\-cool\\\\.dev\",\"is\\\\-found\\\\.org\",\"is\\\\-gone\\\\.com\",\"is\\\\-into\\\\-anime\\\\.com\",\"is\\\\-into\\\\-cars\\\\.com\",\"is\\\\-into\\\\-cartoons\\\\.com\",\"is\\\\-into\\\\-games\\\\.com\",\"is\\\\-leet\\\\.com\",\"is\\\\-local\\\\.org\",\"is\\\\-lost\\\\.org\",\"is\\\\-not\\\\-a\\\\.dev\",\"is\\\\-not\\\\-certified\\\\.com\",\"is\\\\-saved\\\\.org\",\"is\\\\-slick\\\\.com\",\"is\\\\-uberleet\\\\.com\",\"is\\\\-very\\\\-bad\\\\.org\",\"is\\\\-very\\\\-evil\\\\.org\",\"is\\\\-very\\\\-good\\\\.org\",\"is\\\\-very\\\\-nice\\\\.org\",\"is\\\\-very\\\\-sweet\\\\.org\",\"is\\\\-with\\\\-theband\\\\.com\",\"is\\\\.it\",\"isa\\\\-geek\\\\.com\",\"isa\\\\-geek\\\\.net\",\"isa\\\\-geek\\\\.org\",\"isa\\\\-hockeynut\\\\.com\",\"isa\\\\.us\",\"isernia\\\\.it\",\"iserv\\\\.dev\",\"iserv\\\\.host\",\"iservschule\\\\.de\",\"ishikawa\\\\.jp\",\"isla\\\\.pr\",\"ispmanager\\\\.name\",\"issmarterthanyou\\\\.com\",\"isteingeek\\\\.de\",\"istmein\\\\.de\",\"it\\\\.ao\",\"it\\\\.bd\",\"it\\\\.com\",\"it\\\\.kr\",\"itcouldbewor\\\\.se\",\"itigo\\\\.jp\",\"its\\\\.me\",\"ivano\\\\-frankivsk\\\\.ua\",\"ivanovo\\\\.su\",\"iveland\\\\.no\",\"ivgu\\\\.no\",\"iwate\\\\.jp\",\"iwi\\\\.nz\",\"iz\\\\.hr\",\"j\\\\.bg\",\"jab\\\\.br\",\"jambyl\\\\.su\",\"jampa\\\\.br\",\"jan\\\\-mayen\\\\.no\",\"jaworzno\\\\.pl\",\"jcloud\\\\.kz\",\"jdevcloud\\\\.com\",\"jdf\\\\.br\",\"jeez\\\\.jp\",\"jeju\\\\.kr\",\"jelastic\\\\.team\",\"jele\\\\.cloud\",\"jele\\\\.club\",\"jele\\\\.host\",\"jele\\\\.io\",\"jele\\\\.site\",\"jelenia\\\\-gora\\\\.pl\",\"jellybean\\\\.jp\",\"jeonbuk\\\\.kr\",\"jeonnam\\\\.kr\",\"jessheim\\\\.no\",\"jevnaker\\\\.no\",\"jgora\\\\.pl\",\"jl\\\\.cn\",\"jogasz\\\\.hu\",\"joinmc\\\\.link\",\"joinville\\\\.br\",\"jolster\\\\.no\",\"jondal\\\\.no\",\"jor\\\\.br\",\"jorpeland\\\\.no\",\"jote\\\\.cloud\",\"jotelulu\\\\.cloud\",\"journal\\\\.aero\",\"journalist\\\\.aero\",\"jouwweb\\\\.site\",\"jozi\\\\.biz\",\"jp\\\\.net\",\"jpn\\\\.com\",\"jpn\\\\.org\",\"js\\\\.cn\",\"js\\\\.org\",\"ju\\\\.mp\",\"jur\\\\.pro\",\"jus\\\\.br\",\"jx\\\\.cn\",\"j\\u00f8lster\\\\.no\",\"j\\u00f8rpeland\\\\.no\",\"k12\\\\.ec\",\"k12\\\\.il\",\"k12\\\\.tr\",\"k12\\\\.vi\",\"k\\\\.bg\",\"k\\\\.se\",\"kaas\\\\.gg\",\"kafjord\\\\.no\",\"kagawa\\\\.jp\",\"kagoshima\\\\.jp\",\"kalisz\\\\.pl\",\"kalmykia\\\\.ru\",\"kalmykia\\\\.su\",\"kaluga\\\\.su\",\"kanagawa\\\\.jp\",\"kapsi\\\\.fi\",\"karacol\\\\.su\",\"karaganda\\\\.su\",\"karasjohka\\\\.no\",\"karasjok\\\\.no\",\"karelia\\\\.su\",\"karlsoy\\\\.no\",\"karls\\u00f8y\\\\.no\",\"karmoy\\\\.no\",\"karm\\u00f8y\\\\.no\",\"karpacz\\\\.pl\",\"kartuzy\\\\.pl\",\"kasserver\\\\.com\",\"kaszuby\\\\.pl\",\"katowice\\\\.pl\",\"kautokeino\\\\.no\",\"kawaiishop\\\\.jp\",\"kazimierz\\\\-dolny\\\\.pl\",\"kdns\\\\.fr\",\"keenetic\\\\.io\",\"keenetic\\\\.link\",\"keenetic\\\\.name\",\"keenetic\\\\.pro\",\"keliweb\\\\.cloud\",\"kep\\\\.tr\",\"kepno\\\\.pl\",\"ketrzyn\\\\.pl\",\"keymachine\\\\.de\",\"keyword\\\\-on\\\\.net\",\"kg\\\\.kr\",\"kgdrop\\\\.com\",\"kh\\\\.ua\",\"khakassia\\\\.su\",\"khanhhoa\\\\.vn\",\"kharkiv\\\\.ua\",\"kharkov\\\\.ua\",\"kherson\\\\.ua\",\"khmelnitskiy\\\\.ua\",\"khmelnytskyi\\\\.ua\",\"khplay\\\\.nl\",\"khsj\\\\.cn\",\"kicks\\\\-ass\\\\.net\",\"kicks\\\\-ass\\\\.org\",\"kiengiang\\\\.vn\",\"kiev\\\\.ua\",\"kikirara\\\\.jp\",\"kill\\\\.jp\",\"kilo\\\\.jp\",\"kiloapps\\\\.ai\",\"kiloapps\\\\.io\",\"kinghost\\\\.net\",\"kirara\\\\.st\",\"kirkenes\\\\.no\",\"kirovograd\\\\.ua\",\"kiwi\\\\.nz\",\"kk5\\\\.uk\",\"klabu\\\\.no\",\"kleap\\\\.io\",\"klepp\\\\.no\",\"kliv\\\\.site\",\"klodzko\\\\.pl\",\"kl\\u00e6bu\\\\.no\",\"km\\\\.ua\",\"knowsitall\\\\.info\",\"knx\\\\-server\\\\.net\",\"kobierzyce\\\\.pl\",\"kochi\\\\.jp\",\"kolobrzeg\\\\.pl\",\"komforb\\\\.se\",\"kommunalforbund\\\\.se\",\"kommune\\\\.no\",\"komvux\\\\.se\",\"kongsberg\\\\.no\",\"kongsvinger\\\\.no\",\"konin\\\\.pl\",\"konskowola\\\\.pl\",\"kontum\\\\.vn\",\"konyvelo\\\\.hu\",\"koobin\\\\.events\",\"kop\\\\.id\",\"kopervik\\\\.no\",\"kozow\\\\.com\",\"kr\\\\.it\",\"kr\\\\.ua\",\"kraanghke\\\\.no\",\"kragero\\\\.no\",\"krager\\u00f8\\\\.no\",\"krakow\\\\.pl\",\"krasnik\\\\.pl\",\"krasnodar\\\\.su\",\"krellian\\\\.net\",\"kristiansand\\\\.no\",\"kristiansund\\\\.no\",\"krodsherad\\\\.no\",\"krokstadelva\\\\.no\",\"kropyvnytskyi\\\\.ua\",\"krym\\\\.ua\",\"kr\\u00e5anghke\\\\.no\",\"kr\\u00f8dsherad\\\\.no\",\"ks\\\\.ua\",\"ks\\\\.us\",\"kuleuven\\\\.cloud\",\"kumamoto\\\\.jp\",\"kurgan\\\\.su\",\"kuron\\\\.jp\",\"kustanai\\\\.ru\",\"kustanai\\\\.su\",\"kutno\\\\.pl\",\"kv\\\\.ua\",\"kvafjord\\\\.no\",\"kvalsund\\\\.no\",\"kvam\\\\.no\",\"kvanangen\\\\.no\",\"kvinesdal\\\\.no\",\"kvinnherad\\\\.no\",\"kviteseid\\\\.no\",\"kvitsoy\\\\.no\",\"kvits\\u00f8y\\\\.no\",\"kv\\u00e6fjord\\\\.no\",\"kv\\u00e6nangen\\\\.no\",\"ky\\\\.us\",\"kyiv\\\\.ua\",\"kyoto\\\\.jp\",\"kz\\\\.ci\",\"k\\u00e1r\\u00e1\\u0161johka\\\\.no\",\"k\\u00e5fjord\\\\.no\",\"l\\\\-o\\\\-g\\\\-i\\\\-n\\\\.de\",\"l\\\\.bg\",\"l\\\\.cd\",\"l\\\\.se\",\"la1\\\\-plenit\\\\.com\",\"la\\\\-spezia\\\\.it\",\"la\\\\.us\",\"laakesvuemie\\\\.no\",\"ladesk\\\\.com\",\"lahppi\\\\.no\",\"laichau\\\\.vn\",\"lakas\\\\.hu\",\"lambforge\\\\.app\",\"lamdong\\\\.vn\",\"lanbib\\\\.se\",\"lancert\\\\.dev\",\"land\\\\-4\\\\-sale\\\\.us\",\"langevag\\\\.no\",\"langev\\u00e5g\\\\.no\",\"langson\\\\.vn\",\"laocai\\\\.vn\",\"lapy\\\\.pl\",\"laquila\\\\.it\",\"laravel\\\\.cloud\",\"lardal\\\\.no\",\"larvik\\\\.no\",\"laspezia\\\\.it\",\"lat\\\\.ec\",\"latina\\\\.it\",\"lavagis\\\\.no\",\"lavangen\\\\.no\",\"law\\\\.pro\",\"law\\\\.za\",\"layerbase\\\\.tech\",\"laz\\\\.it\",\"lazio\\\\.it\",\"lc\\\\.it\",\"lcube\\\\-server\\\\.de\",\"le\\\\.it\",\"leadpages\\\\.co\",\"leangaviika\\\\.no\",\"leasing\\\\.aero\",\"lea\\u014bgaviika\\\\.no\",\"lebesby\\\\.no\",\"lebork\\\\.pl\",\"lebtimnetz\\\\.de\",\"lecce\\\\.it\",\"lecco\\\\.it\",\"leczna\\\\.pl\",\"leg\\\\.br\",\"legnica\\\\.pl\",\"leikanger\\\\.no\",\"leilao\\\\.br\",\"leirfjord\\\\.no\",\"leirvik\\\\.no\",\"leitungsen\\\\.de\",\"leka\\\\.no\",\"leksvik\\\\.no\",\"lel\\\\.br\",\"lenug\\\\.su\",\"lenvik\\\\.no\",\"lerdal\\\\.no\",\"lesja\\\\.no\",\"levanger\\\\.no\",\"lezajsk\\\\.pl\",\"lg\\\\.jp\",\"lg\\\\.ua\",\"li\\\\.it\",\"liara\\\\.run\",\"lib\\\\.ee\",\"libp2p\\\\.direct\",\"lier\\\\.no\",\"lierne\\\\.no\",\"lifedb\\\\.host\",\"lig\\\\.it\",\"liguria\\\\.it\",\"likes\\\\-pie\\\\.com\",\"likescandy\\\\.com\",\"lillehammer\\\\.no\",\"lillesand\\\\.no\",\"lima\\\\-city\\\\.at\",\"lima\\\\-city\\\\.ch\",\"lima\\\\-city\\\\.de\",\"lima\\\\-city\\\\.rocks\",\"lima\\\\.zone\",\"limanowa\\\\.pl\",\"lindas\\\\.no\",\"lindesnes\\\\.no\",\"lind\\u00e5s\\\\.no\",\"linkyard\\\\-cloud\\\\.ch\",\"linkyard\\\\.cloud\",\"linkyhost\\\\.page\",\"littlestar\\\\.jp\",\"live\\\\-on\\\\.net\",\"live\\\\-website\\\\.com\",\"liveme\\\\.page\",\"livorno\\\\.it\",\"llc\\\\.ge\",\"ln\\\\.cn\",\"lo\\\\.it\",\"loabat\\\\.no\",\"loab\\u00e1t\\\\.no\",\"loc\\\\.cc\",\"localcert\\\\.net\",\"localhost\\\\.cc\",\"localplayer\\\\.dev\",\"localtonet\\\\.com\",\"lodi\\\\.it\",\"lodingen\\\\.no\",\"lodz\\\\.pl\",\"log\\\\.br\",\"loginline\\\\.app\",\"loginline\\\\.dev\",\"loginline\\\\.io\",\"loginline\\\\.services\",\"loginline\\\\.site\",\"loginto\\\\.me\",\"logistics\\\\.aero\",\"logoip\\\\.com\",\"logoip\\\\.de\",\"lohmus\\\\.me\",\"loisirs\\\\.bj\",\"loj\\\\.ec\",\"lolipop\\\\.io\",\"lolipopmc\\\\.jp\",\"lolitapunk\\\\.jp\",\"lom\\\\.it\",\"lom\\\\.no\",\"lombardia\\\\.it\",\"lombardy\\\\.it\",\"lomo\\\\.jp\",\"lomza\\\\.pl\",\"londrina\\\\.br\",\"longan\\\\.vn\",\"loppa\\\\.no\",\"lorenskog\\\\.no\",\"loseyourip\\\\.com\",\"loten\\\\.no\",\"louped\\\\.dev\",\"louped\\\\.page\",\"lovable\\\\.app\",\"lovable\\\\.run\",\"lovable\\\\.sh\",\"lovableproject\\\\.com\",\"lovepop\\\\.jp\",\"lovesick\\\\.jp\",\"lowicz\\\\.pl\",\"lp\\\\.dev\",\"lpages\\\\.co\",\"lpusercontent\\\\.com\",\"lt\\\\.it\",\"lt\\\\.ua\",\"ltd\\\\.cy\",\"ltd\\\\.gi\",\"ltd\\\\.hk\",\"ltd\\\\.lk\",\"ltd\\\\.ng\",\"ltd\\\\.ua\",\"ltd\\\\.uk\",\"lu\\\\.it\",\"lubartow\\\\.pl\",\"lubin\\\\.pl\",\"lublin\\\\.pl\",\"lucania\\\\.it\",\"lucca\\\\.it\",\"lugansk\\\\.ua\",\"luhansk\\\\.ua\",\"lukow\\\\.pl\",\"lumi\\\\.ing\",\"lund\\\\.no\",\"lunner\\\\.no\",\"luroy\\\\.no\",\"lur\\u00f8y\\\\.no\",\"luster\\\\.no\",\"lutsk\\\\.ua\",\"luyani\\\\.app\",\"luyani\\\\.net\",\"lv\\\\.ua\",\"lviv\\\\.ua\",\"lyngdal\\\\.no\",\"lyngen\\\\.no\",\"l\\u00e1hppi\\\\.no\",\"l\\u00e6rdal\\\\.no\",\"l\\u00f8dingen\\\\.no\",\"l\\u00f8renskog\\\\.no\",\"l\\u00f8ten\\\\.no\",\"m\\\\.bg\",\"m\\\\.se\",\"ma\\\\.us\",\"macapa\\\\.br\",\"maceio\\\\.br\",\"macerata\\\\.it\",\"madethis\\\\.site\",\"mafelo\\\\.net\",\"magazine\\\\.aero\",\"magicpatterns\\\\.app\",\"magicpatternsapp\\\\.com\",\"mail\\\\.pl\",\"mailerpage\\\\.io\",\"main\\\\.jp\",\"maintenance\\\\.aero\",\"malatvuopmi\\\\.no\",\"malbork\\\\.pl\",\"malopolska\\\\.pl\",\"malselv\\\\.no\",\"malvik\\\\.no\",\"manaus\\\\.br\",\"mandal\\\\.no\",\"mangyshlak\\\\.su\",\"mantova\\\\.it\",\"manus\\\\.space\",\"maori\\\\.nz\",\"mar\\\\.it\",\"marche\\\\.it\",\"marine\\\\.ru\",\"maringa\\\\.br\",\"marker\\\\.no\",\"marketplace\\\\.aero\",\"marnardal\\\\.no\",\"masfjorden\\\\.no\",\"masoy\\\\.no\",\"massa\\\\-carrara\\\\.it\",\"massacarrara\\\\.it\",\"mat\\\\.br\",\"matera\\\\.it\",\"matlab\\\\.cloud\",\"matrix\\\\.jp\",\"matta\\\\-varjjat\\\\.no\",\"mayfirst\\\\.info\",\"mazeusercontent\\\\.co\",\"mazowsze\\\\.pl\",\"mazury\\\\.pl\",\"mb\\\\.ca\",\"mb\\\\.it\",\"mc\\\\.it\",\"mcdir\\\\.me\",\"mcdir\\\\.ru\",\"mcpre\\\\.ru\",\"md\\\\.us\",\"me\\\\.bw\",\"me\\\\.eg\",\"me\\\\.in\",\"me\\\\.it\",\"me\\\\.ke\",\"me\\\\.kr\",\"me\\\\.scot\",\"me\\\\.so\",\"me\\\\.ss\",\"me\\\\.tz\",\"me\\\\.uk\",\"me\\\\.us\",\"med\\\\.br\",\"med\\\\.ec\",\"med\\\\.ee\",\"med\\\\.ht\",\"med\\\\.ly\",\"med\\\\.om\",\"med\\\\.pa\",\"med\\\\.pl\",\"med\\\\.pro\",\"med\\\\.sa\",\"med\\\\.sd\",\"medecin\\\\.fr\",\"medecin\\\\.km\",\"media\\\\.aero\",\"media\\\\.hu\",\"media\\\\.pl\",\"mediatech\\\\.by\",\"mediatech\\\\.dev\",\"medicina\\\\.bo\",\"medio\\\\-campidano\\\\.it\",\"mediocampidano\\\\.it\",\"medusajs\\\\.app\",\"medusajs\\\\.site\",\"meetsurge\\\\.page\",\"mein\\\\-iserv\\\\.de\",\"meinforum\\\\.net\",\"meland\\\\.no\",\"meldal\\\\.no\",\"melhus\\\\.no\",\"meloy\\\\.no\",\"mel\\u00f8y\\\\.no\",\"memset\\\\.net\",\"meraker\\\\.no\",\"merka\\\\.space\",\"merseine\\\\.nu\",\"mer\\u00e5ker\\\\.no\",\"messerli\\\\.app\",\"messina\\\\.it\",\"messwithdns\\\\.com\",\"meteorapp\\\\.com\",\"meticulous\\\\-preview\\\\.app\",\"mex\\\\.com\",\"mi\\\\.it\",\"mi\\\\.th\",\"mi\\\\.us\",\"miasta\\\\.pl\",\"microlight\\\\.aero\",\"midsund\\\\.no\",\"midtre\\\\-gauldal\\\\.no\",\"mie\\\\.jp\",\"mielec\\\\.pl\",\"mielno\\\\.pl\",\"mil\\\\.ac\",\"mil\\\\.ae\",\"mil\\\\.al\",\"mil\\\\.ar\",\"mil\\\\.az\",\"mil\\\\.ba\",\"mil\\\\.bd\",\"mil\\\\.bo\",\"mil\\\\.br\",\"mil\\\\.by\",\"mil\\\\.cl\",\"mil\\\\.cn\",\"mil\\\\.co\",\"mil\\\\.cy\",\"mil\\\\.do\",\"mil\\\\.ec\",\"mil\\\\.eg\",\"mil\\\\.fj\",\"mil\\\\.gh\",\"mil\\\\.gt\",\"mil\\\\.hn\",\"mil\\\\.id\",\"mil\\\\.in\",\"mil\\\\.io\",\"mil\\\\.iq\",\"mil\\\\.jo\",\"mil\\\\.kg\",\"mil\\\\.km\",\"mil\\\\.kr\",\"mil\\\\.kz\",\"mil\\\\.lv\",\"mil\\\\.mg\",\"mil\\\\.mv\",\"mil\\\\.my\",\"mil\\\\.mz\",\"mil\\\\.ng\",\"mil\\\\.ni\",\"mil\\\\.no\",\"mil\\\\.nz\",\"mil\\\\.pe\",\"mil\\\\.ph\",\"mil\\\\.pl\",\"mil\\\\.py\",\"mil\\\\.qa\",\"mil\\\\.ru\",\"mil\\\\.rw\",\"mil\\\\.sh\",\"mil\\\\.st\",\"mil\\\\.sy\",\"mil\\\\.tj\",\"mil\\\\.tm\",\"mil\\\\.to\",\"mil\\\\.tr\",\"mil\\\\.tt\",\"mil\\\\.tw\",\"mil\\\\.tz\",\"mil\\\\.ug\",\"mil\\\\.uy\",\"mil\\\\.vc\",\"mil\\\\.ve\",\"mil\\\\.ye\",\"mil\\\\.za\",\"mil\\\\.zm\",\"mil\\\\.zw\",\"milan\\\\.it\",\"milano\\\\.it\",\"mimoza\\\\.jp\",\"mincom\\\\.tn\",\"mine\\\\.nu\",\"miniserver\\\\.com\",\"minisite\\\\.ms\",\"miovisionusercontent\\\\.com\",\"miren\\\\.app\",\"miren\\\\.systems\",\"misconfused\\\\.org\",\"mittwald\\\\.info\",\"mittwaldserver\\\\.info\",\"miyagi\\\\.jp\",\"miyazaki\\\\.jp\",\"mjondalen\\\\.no\",\"mj\\u00f8ndalen\\\\.no\",\"mk\\\\.ua\",\"mkm\\\\.fan\",\"mktg\\\\.ec\",\"mlbfan\\\\.org\",\"mmafan\\\\.biz\",\"mmv\\\\.kr\",\"mn\\\\.it\",\"mn\\\\.us\",\"mo\\\\-i\\\\-rana\\\\.no\",\"mo\\\\-siemens\\\\.io\",\"mo\\\\.cn\",\"mo\\\\.it\",\"mo\\\\.us\",\"moareke\\\\.no\",\"mobi\\\\.gp\",\"mobi\\\\.ke\",\"mobi\\\\.ng\",\"mobi\\\\.tz\",\"mocha\\\\-sandbox\\\\.dev\",\"mocha\\\\.app\",\"mochausercontent\\\\.com\",\"mod\\\\.gi\",\"modalen\\\\.no\",\"modelence\\\\.app\",\"modelling\\\\.aero\",\"modelscape\\\\.com\",\"modena\\\\.it\",\"mods\\\\.jp\",\"modum\\\\.no\",\"modx\\\\.dev\",\"mol\\\\.it\",\"molde\\\\.no\",\"molise\\\\.it\",\"mon\\\\.ec\",\"mond\\\\.jp\",\"money\\\\.bj\",\"mongolian\\\\.jp\",\"monza\\\\-brianza\\\\.it\",\"monza\\\\-e\\\\-della\\\\-brianza\\\\.it\",\"monza\\\\.it\",\"monzabrianza\\\\.it\",\"monzaebrianza\\\\.it\",\"monzaedellabrianza\\\\.it\",\"moo\\\\.jp\",\"moonscale\\\\.net\",\"mordovia\\\\.ru\",\"mordovia\\\\.su\",\"morena\\\\.br\",\"mosjoen\\\\.no\",\"mosj\\u00f8en\\\\.no\",\"moskenes\\\\.no\",\"moss\\\\.no\",\"movimiento\\\\.bo\",\"mo\\u00e5reke\\\\.no\",\"mp\\\\.br\",\"mr\\\\.no\",\"mragowo\\\\.pl\",\"ms\\\\.fun\",\"ms\\\\.it\",\"ms\\\\.kr\",\"ms\\\\.show\",\"ms\\\\.us\",\"msk\\\\.ru\",\"msk\\\\.su\",\"mt\\\\.it\",\"mt\\\\.us\",\"muni\\\\.il\",\"muosat\\\\.no\",\"muos\\u00e1t\\\\.no\",\"murmansk\\\\.su\",\"mus\\\\.br\",\"museum\\\\.mv\",\"museum\\\\.no\",\"museum\\\\.om\",\"musica\\\\.ar\",\"musica\\\\.bo\",\"musician\\\\.io\",\"mutual\\\\.ar\",\"mwcloudnonprod\\\\.com\",\"my\\\\-firewall\\\\.org\",\"my\\\\-gateway\\\\.de\",\"my\\\\-router\\\\.de\",\"my\\\\.at\",\"my\\\\.be\",\"my\\\\.de\",\"my\\\\.id\",\"myactivedirectory\\\\.com\",\"myaddr\\\\.dev\",\"myaddr\\\\.io\",\"myaddr\\\\.tools\",\"myamaze\\\\.net\",\"myasustor\\\\.com\",\"mybox\\\\.company\",\"mybox\\\\.me\",\"mybox\\\\.page\",\"mycloudnas\\\\.com\",\"mydatto\\\\.com\",\"mydatto\\\\.net\",\"mydbserver\\\\.com\",\"myddns\\\\.rocks\",\"mydissent\\\\.net\",\"mydns\\\\.bz\",\"mydns\\\\.jp\",\"mydns\\\\.tw\",\"mydns\\\\.vc\",\"mydobiss\\\\.com\",\"mydoo\\\\.page\",\"myds\\\\.me\",\"myeffect\\\\.net\",\"myfast\\\\.host\",\"myfast\\\\.space\",\"myfirewall\\\\.org\",\"myforum\\\\.community\",\"myfritz\\\\.link\",\"myfritz\\\\.net\",\"myftp\\\\.biz\",\"myftp\\\\.org\",\"mygov\\\\.scot\",\"myhome\\\\-server\\\\.de\",\"myiphost\\\\.com\",\"myjino\\\\.ru\",\"mykolaiv\\\\.ua\",\"mymagic\\\\.page\",\"mymediapc\\\\.net\",\"mynascloud\\\\.com\",\"myoxypages\\\\.com\",\"mypep\\\\.link\",\"mypets\\\\.ws\",\"myphotos\\\\.cc\",\"mypi\\\\.co\",\"mypsx\\\\.net\",\"myqnapcloud\\\\.cn\",\"myqnapcloud\\\\.com\",\"myradweb\\\\.net\",\"myrdbx\\\\.io\",\"mysecuritycamera\\\\.com\",\"mysecuritycamera\\\\.net\",\"mysecuritycamera\\\\.org\",\"myshopblocks\\\\.com\",\"myshopify\\\\.com\",\"mysoftr\\\\.app\",\"myspreadshop\\\\.at\",\"myspreadshop\\\\.be\",\"myspreadshop\\\\.ca\",\"myspreadshop\\\\.ch\",\"myspreadshop\\\\.com\",\"myspreadshop\\\\.de\",\"myspreadshop\\\\.dk\",\"myspreadshop\\\\.es\",\"myspreadshop\\\\.fi\",\"myspreadshop\\\\.fr\",\"myspreadshop\\\\.ie\",\"myspreadshop\\\\.it\",\"myspreadshop\\\\.net\",\"myspreadshop\\\\.nl\",\"myspreadshop\\\\.no\",\"myspreadshop\\\\.pl\",\"myspreadshop\\\\.se\",\"mysynology\\\\.net\",\"mytabit\\\\.com\",\"mythex\\\\.app\",\"mytis\\\\.ru\",\"mytuleap\\\\.com\",\"myvnc\\\\.com\",\"mywire\\\\.org\",\"myxclade\\\\.com\",\"m\\u00e1latvuopmi\\\\.no\",\"m\\u00e1tta\\\\-v\\u00e1rjjat\\\\.no\",\"m\\u00e5lselv\\\\.no\",\"m\\u00e5s\\u00f8y\\\\.no\",\"m\\u0101ori\\\\.nz\",\"n\\\\.bg\",\"n\\\\.se\",\"na4u\\\\.ru\",\"na\\\\.it\",\"naamesjevuemie\\\\.no\",\"nagano\\\\.jp\",\"nagasaki\\\\.jp\",\"naklo\\\\.pl\",\"nalchik\\\\.ru\",\"nalchik\\\\.su\",\"namaste\\\\.jp\",\"namdalseid\\\\.no\",\"namdinh\\\\.vn\",\"name\\\\.az\",\"name\\\\.eg\",\"name\\\\.et\",\"name\\\\.fj\",\"name\\\\.hr\",\"name\\\\.mk\",\"name\\\\.mv\",\"name\\\\.my\",\"name\\\\.ng\",\"name\\\\.pm\",\"name\\\\.pr\",\"name\\\\.qa\",\"name\\\\.tj\",\"name\\\\.tr\",\"name\\\\.tt\",\"name\\\\.vn\",\"namsos\\\\.no\",\"namsskogan\\\\.no\",\"nannestad\\\\.no\",\"nanou\\\\.page\",\"naples\\\\.it\",\"napoli\\\\.it\",\"nara\\\\.jp\",\"naroy\\\\.no\",\"narviika\\\\.no\",\"narvik\\\\.no\",\"nat\\\\.cu\",\"nat\\\\.tn\",\"natal\\\\.br\",\"natural\\\\.bo\",\"naturbruksgymn\\\\.se\",\"naustdal\\\\.no\",\"navigation\\\\.aero\",\"navoi\\\\.su\",\"navuotna\\\\.no\",\"nb\\\\.ca\",\"nc\\\\.tr\",\"nc\\\\.us\",\"nd\\\\.us\",\"ndjp\\\\.net\",\"ne\\\\.jp\",\"ne\\\\.ke\",\"ne\\\\.kr\",\"ne\\\\.tz\",\"ne\\\\.ug\",\"ne\\\\.us\",\"neat\\\\-url\\\\.com\",\"nedre\\\\-eiker\\\\.no\",\"needle\\\\.run\",\"neolo\\\\.app\",\"nerdpol\\\\.ovh\",\"nesna\\\\.no\",\"nesodden\\\\.no\",\"nesoddtangen\\\\.no\",\"nesseby\\\\.no\",\"nesset\\\\.no\",\"net\\\\-freaks\\\\.com\",\"net\\\\.ac\",\"net\\\\.ae\",\"net\\\\.af\",\"net\\\\.ag\",\"net\\\\.ai\",\"net\\\\.al\",\"net\\\\.am\",\"net\\\\.ar\",\"net\\\\.au\",\"net\\\\.az\",\"net\\\\.ba\",\"net\\\\.bb\",\"net\\\\.bd\",\"net\\\\.bh\",\"net\\\\.bj\",\"net\\\\.bm\",\"net\\\\.bn\",\"net\\\\.bo\",\"net\\\\.br\",\"net\\\\.bs\",\"net\\\\.bt\",\"net\\\\.bw\",\"net\\\\.bz\",\"net\\\\.ci\",\"net\\\\.cm\",\"net\\\\.cn\",\"net\\\\.co\",\"net\\\\.cu\",\"net\\\\.cv\",\"net\\\\.cw\",\"net\\\\.cy\",\"net\\\\.dm\",\"net\\\\.do\",\"net\\\\.dz\",\"net\\\\.ec\",\"net\\\\.eg\",\"net\\\\.et\",\"net\\\\.fj\",\"net\\\\.fm\",\"net\\\\.ge\",\"net\\\\.gg\",\"net\\\\.gh\",\"net\\\\.gl\",\"net\\\\.gn\",\"net\\\\.gp\",\"net\\\\.gr\",\"net\\\\.gt\",\"net\\\\.gu\",\"net\\\\.gy\",\"net\\\\.hk\",\"net\\\\.hn\",\"net\\\\.ht\",\"net\\\\.id\",\"net\\\\.il\",\"net\\\\.im\",\"net\\\\.in\",\"net\\\\.io\",\"net\\\\.iq\",\"net\\\\.ir\",\"net\\\\.je\",\"net\\\\.jo\",\"net\\\\.kg\",\"net\\\\.kh\",\"net\\\\.ki\",\"net\\\\.kn\",\"net\\\\.kw\",\"net\\\\.ky\",\"net\\\\.kz\",\"net\\\\.la\",\"net\\\\.lb\",\"net\\\\.lc\",\"net\\\\.lk\",\"net\\\\.lr\",\"net\\\\.ls\",\"net\\\\.lv\",\"net\\\\.ly\",\"net\\\\.ma\",\"net\\\\.me\",\"net\\\\.mk\",\"net\\\\.ml\",\"net\\\\.mo\",\"net\\\\.ms\",\"net\\\\.mt\",\"net\\\\.mu\",\"net\\\\.mv\",\"net\\\\.mw\",\"net\\\\.mx\",\"net\\\\.my\",\"net\\\\.mz\",\"net\\\\.na\",\"net\\\\.nf\",\"net\\\\.ng\",\"net\\\\.ni\",\"net\\\\.nr\",\"net\\\\.nz\",\"net\\\\.om\",\"net\\\\.pa\",\"net\\\\.pe\",\"net\\\\.ph\",\"net\\\\.pk\",\"net\\\\.pl\",\"net\\\\.pn\",\"net\\\\.pr\",\"net\\\\.ps\",\"net\\\\.pt\",\"net\\\\.py\",\"net\\\\.qa\",\"net\\\\.ru\",\"net\\\\.rw\",\"net\\\\.sa\",\"net\\\\.sb\",\"net\\\\.sc\",\"net\\\\.sd\",\"net\\\\.sg\",\"net\\\\.sh\",\"net\\\\.sl\",\"net\\\\.so\",\"net\\\\.ss\",\"net\\\\.st\",\"net\\\\.sy\",\"net\\\\.th\",\"net\\\\.tj\",\"net\\\\.tm\",\"net\\\\.tn\",\"net\\\\.to\",\"net\\\\.tr\",\"net\\\\.tt\",\"net\\\\.tw\",\"net\\\\.ua\",\"net\\\\.uk\",\"net\\\\.uy\",\"net\\\\.uz\",\"net\\\\.vc\",\"net\\\\.ve\",\"net\\\\.vi\",\"net\\\\.vn\",\"net\\\\.vu\",\"net\\\\.ws\",\"net\\\\.ye\",\"net\\\\.za\",\"net\\\\.zm\",\"netgamers\\\\.jp\",\"netlib\\\\.re\",\"netlify\\\\.app\",\"news\\\\.hu\",\"nf\\\\.ca\",\"nflfan\\\\.org\",\"nfshost\\\\.com\",\"nghean\\\\.vn\",\"ngo\\\\.lk\",\"ngo\\\\.ng\",\"ngo\\\\.ph\",\"ngo\\\\.us\",\"ngo\\\\.za\",\"ngrok\\\\-free\\\\.app\",\"ngrok\\\\-free\\\\.dev\",\"ngrok\\\\.app\",\"ngrok\\\\.dev\",\"ngrok\\\\.io\",\"ngrok\\\\.pizza\",\"ngrok\\\\.pro\",\"nh\\\\.us\",\"nhlfan\\\\.net\",\"nhs\\\\.uk\",\"nic\\\\.in\",\"nic\\\\.tj\",\"nic\\\\.za\",\"nieruchomosci\\\\.pl\",\"niigata\\\\.jp\",\"nikita\\\\.jp\",\"nikolaev\\\\.ua\",\"nimsite\\\\.uk\",\"ninhbinh\\\\.vn\",\"ninhthuan\\\\.vn\",\"ninjaneer\\\\-sites\\\\.com\",\"nippy\\\\.site\",\"nis\\\\.za\",\"nissedal\\\\.no\",\"niteroi\\\\.br\",\"nittedal\\\\.no\",\"nj\\\\.us\",\"nl0\\\\.net\",\"nl\\\\.ca\",\"nl\\\\.no\",\"nm\\\\.cn\",\"nm\\\\.us\",\"no\\\\-ip\\\\.biz\",\"no\\\\-ip\\\\.ca\",\"no\\\\-ip\\\\.info\",\"no\\\\-ip\\\\.net\",\"no\\\\-ip\\\\.org\",\"no\\\\.it\",\"nobushi\\\\.jp\",\"nog\\\\.community\",\"noho\\\\.st\",\"nohost\\\\.me\",\"noip\\\\.me\",\"noip\\\\.us\",\"nom\\\\.ag\",\"nom\\\\.co\",\"nom\\\\.es\",\"nom\\\\.fr\",\"nom\\\\.io\",\"nom\\\\.km\",\"nom\\\\.mg\",\"nom\\\\.nc\",\"nom\\\\.ni\",\"nom\\\\.pa\",\"nom\\\\.pe\",\"nom\\\\.pl\",\"nom\\\\.ro\",\"nom\\\\.tm\",\"nom\\\\.ve\",\"nom\\\\.za\",\"nombre\\\\.bo\",\"nome\\\\.cv\",\"nome\\\\.pt\",\"noop\\\\.app\",\"noor\\\\.jp\",\"nord\\\\-aurdal\\\\.no\",\"nord\\\\-fron\\\\.no\",\"nord\\\\-odal\\\\.no\",\"norddal\\\\.no\",\"nordkapp\\\\.no\",\"nordre\\\\-land\\\\.no\",\"nordreisa\\\\.no\",\"nore\\\\-og\\\\-uvdal\\\\.no\",\"north\\\\-kazakhstan\\\\.su\",\"not\\\\.br\",\"notaires\\\\.fr\",\"notaires\\\\.km\",\"noticeable\\\\.news\",\"noticias\\\\.bo\",\"notion\\\\.site\",\"notodden\\\\.no\",\"notteroy\\\\.no\",\"nov\\\\.ru\",\"nov\\\\.su\",\"novara\\\\.it\",\"novecore\\\\.site\",\"now\\\\-dns\\\\.net\",\"now\\\\-dns\\\\.org\",\"now\\\\.sh\",\"nowaruda\\\\.pl\",\"ns\\\\.ca\",\"nsn\\\\.us\",\"nsupdate\\\\.info\",\"nsw\\\\.au\",\"nt\\\\.au\",\"nt\\\\.ca\",\"nt\\\\.no\",\"nt\\\\.ro\",\"ntr\\\\.br\",\"ntr\\\\.ec\",\"nu\\\\.ca\",\"nu\\\\.it\",\"nuoro\\\\.it\",\"nv\\\\.us\",\"nx\\\\.cn\",\"nx\\\\.gw\",\"ny\\\\.us\",\"nyanta\\\\.jp\",\"nyat\\\\.app\",\"nyc\\\\.mn\",\"nysa\\\\.pl\",\"nz\\\\.basketball\",\"n\\u00e1vuotna\\\\.no\",\"n\\u00e5\\u00e5mesjevuemie\\\\.no\",\"n\\u00e6r\\u00f8y\\\\.no\",\"n\\u00f8tter\\u00f8y\\\\.no\",\"o0o0\\\\.jp\",\"o\\\\.bg\",\"o\\\\.se\",\"obj\\\\.ag\",\"obninsk\\\\.su\",\"observablehq\\\\.cloud\",\"od\\\\.ua\",\"odda\\\\.no\",\"odesa\\\\.ua\",\"odessa\\\\.ua\",\"odo\\\\.br\",\"odont\\\\.ec\",\"of\\\\.by\",\"of\\\\.je\",\"of\\\\.no\",\"off\\\\.ai\",\"office\\\\-on\\\\-the\\\\.net\",\"official\\\\.academy\",\"official\\\\.ec\",\"og\\\\.ao\",\"og\\\\.it\",\"ogliastra\\\\.it\",\"oh\\\\.us\",\"oita\\\\.jp\",\"ok\\\\.us\",\"okayama\\\\.jp\",\"okinawa\\\\.jp\",\"oksnes\\\\.no\",\"ol\\\\.no\",\"olawa\\\\.pl\",\"olbia\\\\-tempio\\\\.it\",\"olbiatempio\\\\.it\",\"olecko\\\\.pl\",\"olkusz\\\\.pl\",\"olsztyn\\\\.pl\",\"omasvuotna\\\\.no\",\"omg\\\\.lol\",\"omgs\\\\.page\",\"omniwe\\\\.site\",\"on\\\\-aptible\\\\.com\",\"on\\\\-fleek\\\\.app\",\"on\\\\-forge\\\\.com\",\"on\\\\-the\\\\-web\\\\.tv\",\"on\\\\-vapor\\\\.com\",\"on\\\\-web\\\\.fr\",\"on\\\\.ca\",\"on\\\\.vn\",\"onakuru\\\\.app\",\"onamp\\\\.dev\",\"ondigitalocean\\\\.app\",\"one9x\\\\.app\",\"ong\\\\.br\",\"onhercules\\\\.app\",\"onhomemade\\\\.com\",\"onid\\\\.ca\",\"oninferno\\\\.net\",\"online\\\\-server\\\\.cloud\",\"online\\\\.ge\",\"online\\\\.th\",\"onmajoriso\\\\.com\",\"onporter\\\\.run\",\"onrender\\\\.com\",\"onstacks\\\\.site\",\"onthewifi\\\\.com\",\"ooguy\\\\.com\",\"oops\\\\.jp\",\"opencloud\\\\.me\",\"opencraft\\\\.hosting\",\"opensocial\\\\.site\",\"opentunnel\\\\.xyz\",\"operaunite\\\\.com\",\"opik\\\\.net\",\"opoczno\\\\.pl\",\"opole\\\\.pl\",\"oppdal\\\\.no\",\"oppegard\\\\.no\",\"oppeg\\u00e5rd\\\\.no\",\"or\\\\.at\",\"or\\\\.bi\",\"or\\\\.ci\",\"or\\\\.cr\",\"or\\\\.id\",\"or\\\\.it\",\"or\\\\.jp\",\"or\\\\.ke\",\"or\\\\.kr\",\"or\\\\.mu\",\"or\\\\.th\",\"or\\\\.tz\",\"or\\\\.ug\",\"or\\\\.us\",\"orangecloud\\\\.tn\",\"org\\\\.ac\",\"org\\\\.ae\",\"org\\\\.af\",\"org\\\\.ag\",\"org\\\\.ai\",\"org\\\\.al\",\"org\\\\.am\",\"org\\\\.ao\",\"org\\\\.ar\",\"org\\\\.au\",\"org\\\\.az\",\"org\\\\.ba\",\"org\\\\.bb\",\"org\\\\.bd\",\"org\\\\.bh\",\"org\\\\.bi\",\"org\\\\.bj\",\"org\\\\.bm\",\"org\\\\.bn\",\"org\\\\.bo\",\"org\\\\.br\",\"org\\\\.bs\",\"org\\\\.bt\",\"org\\\\.bw\",\"org\\\\.bz\",\"org\\\\.ci\",\"org\\\\.cn\",\"org\\\\.co\",\"org\\\\.cu\",\"org\\\\.cv\",\"org\\\\.cw\",\"org\\\\.cy\",\"org\\\\.dm\",\"org\\\\.do\",\"org\\\\.dz\",\"org\\\\.ec\",\"org\\\\.ee\",\"org\\\\.eg\",\"org\\\\.es\",\"org\\\\.et\",\"org\\\\.fj\",\"org\\\\.fm\",\"org\\\\.ge\",\"org\\\\.gg\",\"org\\\\.gh\",\"org\\\\.gi\",\"org\\\\.gl\",\"org\\\\.gn\",\"org\\\\.gp\",\"org\\\\.gr\",\"org\\\\.gt\",\"org\\\\.gu\",\"org\\\\.gy\",\"org\\\\.hk\",\"org\\\\.hn\",\"org\\\\.ht\",\"org\\\\.hu\",\"org\\\\.il\",\"org\\\\.im\",\"org\\\\.in\",\"org\\\\.io\",\"org\\\\.iq\",\"org\\\\.ir\",\"org\\\\.je\",\"org\\\\.jo\",\"org\\\\.kg\",\"org\\\\.kh\",\"org\\\\.ki\",\"org\\\\.km\",\"org\\\\.kn\",\"org\\\\.kp\",\"org\\\\.kw\",\"org\\\\.ky\",\"org\\\\.kz\",\"org\\\\.la\",\"org\\\\.lb\",\"org\\\\.lc\",\"org\\\\.lk\",\"org\\\\.lr\",\"org\\\\.ls\",\"org\\\\.lv\",\"org\\\\.ly\",\"org\\\\.ma\",\"org\\\\.me\",\"org\\\\.mg\",\"org\\\\.mk\",\"org\\\\.ml\",\"org\\\\.mn\",\"org\\\\.mo\",\"org\\\\.ms\",\"org\\\\.mt\",\"org\\\\.mu\",\"org\\\\.mv\",\"org\\\\.mw\",\"org\\\\.mx\",\"org\\\\.my\",\"org\\\\.mz\",\"org\\\\.na\",\"org\\\\.ng\",\"org\\\\.ni\",\"org\\\\.nr\",\"org\\\\.nz\",\"org\\\\.om\",\"org\\\\.pa\",\"org\\\\.pe\",\"org\\\\.pf\",\"org\\\\.ph\",\"org\\\\.pk\",\"org\\\\.pl\",\"org\\\\.pn\",\"org\\\\.pr\",\"org\\\\.ps\",\"org\\\\.pt\",\"org\\\\.py\",\"org\\\\.qa\",\"org\\\\.ro\",\"org\\\\.rs\",\"org\\\\.ru\",\"org\\\\.rw\",\"org\\\\.sa\",\"org\\\\.sb\",\"org\\\\.sc\",\"org\\\\.scot\",\"org\\\\.sd\",\"org\\\\.se\",\"org\\\\.sg\",\"org\\\\.sh\",\"org\\\\.sk\",\"org\\\\.sl\",\"org\\\\.sn\",\"org\\\\.so\",\"org\\\\.ss\",\"org\\\\.st\",\"org\\\\.sv\",\"org\\\\.sy\",\"org\\\\.sz\",\"org\\\\.tj\",\"org\\\\.tm\",\"org\\\\.tn\",\"org\\\\.to\",\"org\\\\.tr\",\"org\\\\.tt\",\"org\\\\.tw\",\"org\\\\.ua\",\"org\\\\.ug\",\"org\\\\.uk\",\"org\\\\.uy\",\"org\\\\.uz\",\"org\\\\.vc\",\"org\\\\.ve\",\"org\\\\.vi\",\"org\\\\.vn\",\"org\\\\.vu\",\"org\\\\.ws\",\"org\\\\.ye\",\"org\\\\.yt\",\"org\\\\.za\",\"org\\\\.zm\",\"org\\\\.zw\",\"oristano\\\\.it\",\"orkanger\\\\.no\",\"orkdal\\\\.no\",\"orland\\\\.no\",\"orsites\\\\.com\",\"orskog\\\\.no\",\"orsta\\\\.no\",\"orx\\\\.biz\",\"osaka\\\\.jp\",\"osasco\\\\.br\",\"osen\\\\.no\",\"oslo\\\\.no\",\"osoyro\\\\.no\",\"osteroy\\\\.no\",\"oster\\u00f8y\\\\.no\",\"ostre\\\\-toten\\\\.no\",\"ostroda\\\\.pl\",\"ostroleka\\\\.pl\",\"ostrowiec\\\\.pl\",\"ostrowwlkp\\\\.pl\",\"os\\u00f8yro\\\\.no\",\"ot\\\\.it\",\"ote\\\\.bj\",\"other\\\\.nf\",\"outsystemscloud\\\\.com\",\"overhalla\\\\.no\",\"ovre\\\\-eiker\\\\.no\",\"own\\\\.pm\",\"ownip\\\\.net\",\"ownprovider\\\\.com\",\"ox\\\\.rs\",\"oxa\\\\.cloud\",\"oy\\\\.lc\",\"oyer\\\\.no\",\"oygarden\\\\.no\",\"oystre\\\\-slidre\\\\.no\",\"oz\\\\.au\",\"p\\\\.bg\",\"p\\\\.se\",\"pa\\\\.it\",\"pa\\\\.us\",\"pabianice\\\\.pl\",\"padova\\\\.it\",\"padua\\\\.it\",\"pagelemon\\\\.dev\",\"pages\\\\.dev\",\"pages\\\\.gay\",\"pagespeedmobilizer\\\\.com\",\"palermo\\\\.it\",\"palmas\\\\.br\",\"panel\\\\.dev\",\"panel\\\\.gg\",\"pantheonsite\\\\.io\",\"parachuting\\\\.aero\",\"paragliding\\\\.aero\",\"parallel\\\\.jp\",\"parasite\\\\.jp\",\"parliament\\\\.nz\",\"parma\\\\.it\",\"parti\\\\.se\",\"passenger\\\\-association\\\\.aero\",\"path\\\\.build\",\"patria\\\\.bo\",\"pavia\\\\.it\",\"payload\\\\.dev\",\"paynow\\\\.cx\",\"pb\\\\.ao\",\"pc\\\\.it\",\"pc\\\\.pl\",\"pd\\\\.it\",\"pdaspace\\\\.cz\",\"pdns\\\\.page\",\"pe\\\\.ca\",\"pe\\\\.it\",\"pe\\\\.kr\",\"pecori\\\\.jp\",\"peewee\\\\.jp\",\"penne\\\\.jp\",\"penza\\\\.su\",\"pepper\\\\.jp\",\"per\\\\.jo\",\"per\\\\.la\",\"per\\\\.nf\",\"perma\\\\.jp\",\"perso\\\\.ht\",\"perso\\\\.tn\",\"perugia\\\\.it\",\"pesaro\\\\-urbino\\\\.it\",\"pesarourbino\\\\.it\",\"pescara\\\\.it\",\"pg\\\\.in\",\"pg\\\\.it\",\"pgafan\\\\.net\",\"pgfog\\\\.com\",\"pgw\\\\.jp\",\"pharmacien\\\\.fr\",\"pharmaciens\\\\.km\",\"phd\\\\.jo\",\"phronsandbox\\\\.com\",\"phronusercontent\\\\.com\",\"phutho\\\\.vn\",\"phuyen\\\\.vn\",\"pi\\\\.it\",\"piacenza\\\\.it\",\"piebox\\\\.site\",\"piedmont\\\\.it\",\"piemonte\\\\.it\",\"pigboat\\\\.jp\",\"pila\\\\.pl\",\"pilot\\\\.aero\",\"pimienta\\\\.org\",\"pinoko\\\\.jp\",\"pisa\\\\.it\",\"pistoia\\\\.it\",\"pisz\\\\.pl\",\"pivohosting\\\\.com\",\"pixolino\\\\.com\",\"pl\\\\.ua\",\"platter\\\\-app\\\\.dev\",\"playcode\\\\.site\",\"playit\\\\.plus\",\"playstation\\\\-cloud\\\\.com\",\"plc\\\\.ly\",\"plc\\\\.ng\",\"plc\\\\.uk\",\"plesk\\\\.page\",\"pleskns\\\\.com\",\"pley\\\\.games\",\"plo\\\\.ps\",\"plock\\\\.pl\",\"plurabase\\\\.app\",\"plurinacional\\\\.bo\",\"pmn\\\\.it\",\"pn\\\\.it\",\"po\\\\.it\",\"poa\\\\.br\",\"podhale\\\\.pl\",\"podlasie\\\\.pl\",\"podzone\\\\.net\",\"podzone\\\\.org\",\"poehali\\\\.ws\",\"point2this\\\\.com\",\"pointto\\\\.us\",\"poivron\\\\.org\",\"pokrovsk\\\\.su\",\"pol\\\\.dz\",\"pol\\\\.ht\",\"pol\\\\.tr\",\"police\\\\.uk\",\"politica\\\\.bo\",\"polkowice\\\\.pl\",\"poltava\\\\.ua\",\"polyspace\\\\.com\",\"pomorskie\\\\.pl\",\"pomorze\\\\.pl\",\"poniatowa\\\\.pl\",\"ponpes\\\\.id\",\"pordenone\\\\.it\",\"porsanger\\\\.no\",\"porsangu\\\\.no\",\"porsgrunn\\\\.no\",\"pors\\u00e1\\u014bgu\\\\.no\",\"port\\\\.fr\",\"post\\\\.in\",\"postman\\\\-echo\\\\.com\",\"potager\\\\.org\",\"potenza\\\\.it\",\"powiat\\\\.pl\",\"poznan\\\\.pl\",\"pp\\\\.az\",\"pp\\\\.ru\",\"pp\\\\.se\",\"pp\\\\.ua\",\"ppg\\\\.br\",\"pplx\\\\.app\",\"pr\\\\.it\",\"pr\\\\.ml\",\"pr\\\\.us\",\"prato\\\\.it\",\"prd\\\\.fr\",\"prd\\\\.km\",\"prd\\\\.mg\",\"prequalifyme\\\\.today\",\"press\\\\.aero\",\"press\\\\.cy\",\"press\\\\.ma\",\"press\\\\.se\",\"presse\\\\.km\",\"presse\\\\.ml\",\"preview\\\\.site\",\"previewship\\\\.net\",\"prg1\\\\-zerops\\\\.zone\",\"pri\\\\.ee\",\"pride\\\\.moe\",\"primetel\\\\.cloud\",\"principe\\\\.st\",\"priv\\\\.at\",\"priv\\\\.hu\",\"priv\\\\.me\",\"priv\\\\.no\",\"priv\\\\.pl\",\"privatizehealthinsurance\\\\.net\",\"pro\\\\.az\",\"pro\\\\.br\",\"pro\\\\.cy\",\"pro\\\\.ec\",\"pro\\\\.fj\",\"pro\\\\.ht\",\"pro\\\\.in\",\"pro\\\\.mv\",\"pro\\\\.om\",\"pro\\\\.pr\",\"pro\\\\.tt\",\"pro\\\\.vn\",\"prochowice\\\\.pl\",\"prod\\\\.page\",\"production\\\\.aero\",\"prof\\\\.ec\",\"prof\\\\.pr\",\"profesional\\\\.bo\",\"project\\\\.space\",\"pruszkow\\\\.pl\",\"prvcy\\\\.page\",\"prvw\\\\.eu\",\"przeworsk\\\\.pl\",\"psc\\\\.br\",\"psi\\\\.br\",\"psic\\\\.ec\",\"psiq\\\\.ec\",\"pstmn\\\\.io\",\"pt\\\\.it\",\"pu\\\\.it\",\"pub\\\\.ec\",\"pub\\\\.sa\",\"publ\\\\.cv\",\"publ\\\\.pt\",\"public\\\\-inquiry\\\\.uk\",\"pubtls\\\\.org\",\"pueblo\\\\.bo\",\"pug\\\\.it\",\"puglia\\\\.it\",\"pulawy\\\\.pl\",\"punyu\\\\.jp\",\"pupu\\\\.jp\",\"pussycat\\\\.jp\",\"puter\\\\.app\",\"puter\\\\.site\",\"puter\\\\.work\",\"pv\\\\.it\",\"pvf\\\\.cc\",\"pvh\\\\.br\",\"pvt\\\\.ge\",\"pya\\\\.jp\",\"pyatigorsk\\\\.ru\",\"pymaia\\\\.app\",\"pymnt\\\\.uk\",\"pythonanywhere\\\\.com\",\"pz\\\\.it\",\"q\\\\.bg\",\"qa2\\\\.com\",\"qbuser\\\\.com\",\"qc\\\\.ca\",\"qcx\\\\.io\",\"qh\\\\.cn\",\"qld\\\\.au\",\"qoto\\\\.io\",\"qsl\\\\.br\",\"qualifioapp\\\\.com\",\"quangbinh\\\\.vn\",\"quangnam\\\\.vn\",\"quangngai\\\\.vn\",\"quangninh\\\\.vn\",\"quangtri\\\\.vn\",\"quicksytes\\\\.com\",\"quizzes\\\\.cx\",\"qzz\\\\.io\",\"r2\\\\.dev\",\"r\\\\.bg\",\"r\\\\.se\",\"ra\\\\.it\",\"rackmaze\\\\.com\",\"rackmaze\\\\.net\",\"rade\\\\.no\",\"radio\\\\.am\",\"radio\\\\.br\",\"radio\\\\.fm\",\"radom\\\\.pl\",\"radoy\\\\.no\",\"rad\\u00f8y\\\\.no\",\"ragusa\\\\.it\",\"rahkkeravju\\\\.no\",\"raholt\\\\.no\",\"raindrop\\\\.jp\",\"raisa\\\\.no\",\"rakkestad\\\\.no\",\"ralingen\\\\.no\",\"rana\\\\.no\",\"randaberg\\\\.no\",\"rar\\\\.ve\",\"ras\\\\.ru\",\"rauma\\\\.no\",\"ravendb\\\\.cloud\",\"ravendb\\\\.community\",\"ravendb\\\\.run\",\"ravenna\\\\.it\",\"rawa\\\\-maz\\\\.pl\",\"rc\\\\.it\",\"rdy\\\\.jp\",\"re\\\\.it\",\"re\\\\.kr\",\"re\\\\.no\",\"read\\\\-books\\\\.org\",\"readmyblog\\\\.org\",\"readthedocs\\\\-hosted\\\\.com\",\"readthedocs\\\\.io\",\"readymade\\\\.jp\",\"realestate\\\\.pl\",\"realm\\\\.cz\",\"rec\\\\.br\",\"rec\\\\.nf\",\"rec\\\\.ro\",\"rec\\\\.ve\",\"recht\\\\.pro\",\"recife\\\\.br\",\"recreation\\\\.aero\",\"red\\\\.sv\",\"redirectme\\\\.net\",\"reg\\\\.dk\",\"reggio\\\\-calabria\\\\.it\",\"reggio\\\\-emilia\\\\.it\",\"reggiocalabria\\\\.it\",\"reggioemilia\\\\.it\",\"reklam\\\\.hu\",\"rel\\\\.ht\",\"rel\\\\.pl\",\"reliantlabs\\\\.dev\",\"reliantpreview\\\\.dev\",\"relumesite\\\\.ai\",\"remotewd\\\\.com\",\"rendalen\\\\.no\",\"rennebu\\\\.no\",\"rennesoy\\\\.no\",\"rennes\\u00f8y\\\\.no\",\"rep\\\\.br\",\"rep\\\\.kp\",\"repbody\\\\.aero\",\"repl\\\\.co\",\"repl\\\\.run\",\"replit\\\\.app\",\"res\\\\.aero\",\"res\\\\.in\",\"research\\\\.aero\",\"researched\\\\.cx\",\"reservd\\\\.com\",\"reserve\\\\-online\\\\.net\",\"resindevice\\\\.io\",\"resolve\\\\.bar\",\"restaurant\\\\.bj\",\"resto\\\\.bj\",\"retool\\\\.app\",\"revista\\\\.bo\",\"rg\\\\.it\",\"rgr\\\\.jp\",\"rhcloud\\\\.com\",\"ri\\\\.it\",\"ri\\\\.us\",\"ribeirao\\\\.br\",\"rice\\\\-labs\\\\.com\",\"rieti\\\\.it\",\"rigaway\\\\.app\",\"riik\\\\.ee\",\"rimini\\\\.it\",\"rindal\\\\.no\",\"ringebu\\\\.no\",\"ringerike\\\\.no\",\"ringsaker\\\\.no\",\"rio\\\\.br\",\"rio\\\\.ec\",\"riobranco\\\\.br\",\"riopreto\\\\.br\",\"risor\\\\.no\",\"rissa\\\\.no\",\"ris\\u00f8r\\\\.no\",\"rivne\\\\.ua\",\"rl\\\\.no\",\"rm\\\\.it\",\"rn\\\\.it\",\"ro\\\\.it\",\"roan\\\\.no\",\"rocketpreview\\\\.app\",\"rocky\\\\.page\",\"rodoy\\\\.no\",\"rollag\\\\.no\",\"roma\\\\.it\",\"rome\\\\.it\",\"romsa\\\\.no\",\"romskog\\\\.no\",\"roros\\\\.no\",\"rost\\\\.no\",\"rotorcraft\\\\.aero\",\"routingthecloud\\\\.com\",\"routingthecloud\\\\.net\",\"routingthecloud\\\\.org\",\"rovigo\\\\.it\",\"rovno\\\\.ua\",\"roxa\\\\.org\",\"royal\\\\-commission\\\\.uk\",\"royken\\\\.no\",\"royrvik\\\\.no\",\"rrpp\\\\.ec\",\"rs\\\\.ba\",\"rt\\\\.ht\",\"ru\\\\.com\",\"ru\\\\.net\",\"rub\\\\.de\",\"ruhr\\\\-uni\\\\-bochum\\\\.de\",\"rulez\\\\.jp\",\"runable\\\\.site\",\"runable\\\\.tech\",\"runcontainers\\\\.dev\",\"runkeg\\\\.dev\",\"ruovat\\\\.no\",\"rv\\\\.ua\",\"rwx\\\\.run\",\"rybnik\\\\.pl\",\"rygge\\\\.no\",\"rzeszow\\\\.pl\",\"r\\u00e1hkker\\u00e1vju\\\\.no\",\"r\\u00e1isa\\\\.no\",\"r\\u00e5de\\\\.no\",\"r\\u00e5holt\\\\.no\",\"r\\u00e6lingen\\\\.no\",\"r\\u00f8d\\u00f8y\\\\.no\",\"r\\u00f8mskog\\\\.no\",\"r\\u00f8ros\\\\.no\",\"r\\u00f8st\\\\.no\",\"r\\u00f8yken\\\\.no\",\"r\\u00f8yrvik\\\\.no\",\"s\\\\.bg\",\"s\\\\.se\",\"sa\\\\.au\",\"sa\\\\.com\",\"sa\\\\.cr\",\"sa\\\\.it\",\"sadist\\\\.jp\",\"safety\\\\.aero\",\"saga\\\\.jp\",\"sail\\\\.box\",\"saitama\\\\.jp\",\"sakura\\\\.tv\",\"sakuratan\\\\.com\",\"sakuraweb\\\\.com\",\"sal\\\\.ec\",\"salangen\\\\.no\",\"salat\\\\.no\",\"salerno\\\\.it\",\"saloon\\\\.jp\",\"saltdal\\\\.no\",\"salud\\\\.bo\",\"salvador\\\\.br\",\"same\\\\-app\\\\.com\",\"same\\\\-preview\\\\.com\",\"samnanger\\\\.no\",\"sampa\\\\.br\",\"sandcats\\\\.io\",\"sandefjord\\\\.no\",\"sandnes\\\\.no\",\"sandnessjoen\\\\.no\",\"sandnessj\\u00f8en\\\\.no\",\"sandoy\\\\.no\",\"sand\\u00f8y\\\\.no\",\"sanity\\\\.run\",\"sanity\\\\.studio\",\"sanok\\\\.pl\",\"santamaria\\\\.br\",\"santoandre\\\\.br\",\"saobernardo\\\\.br\",\"saogonca\\\\.br\",\"saotome\\\\.st\",\"sar\\\\.it\",\"sardegna\\\\.it\",\"sardinia\\\\.it\",\"sarpsborg\\\\.no\",\"sassari\\\\.it\",\"sauda\\\\.no\",\"sauherad\\\\.no\",\"sav\\\\.case\",\"saves\\\\-the\\\\-whales\\\\.com\",\"savona\\\\.it\",\"sb\\\\.ua\",\"sblo\\\\.jp\",\"sc\\\\.cn\",\"sc\\\\.ke\",\"sc\\\\.kr\",\"sc\\\\.ls\",\"sc\\\\.tz\",\"sc\\\\.ug\",\"sc\\\\.us\",\"sch\\\\.ac\",\"sch\\\\.ae\",\"sch\\\\.bd\",\"sch\\\\.id\",\"sch\\\\.ir\",\"sch\\\\.jo\",\"sch\\\\.lk\",\"sch\\\\.ly\",\"sch\\\\.ng\",\"sch\\\\.qa\",\"sch\\\\.sa\",\"sch\\\\.ss\",\"sch\\\\.tf\",\"sch\\\\.wf\",\"sch\\\\.zm\",\"schokokeks\\\\.net\",\"school\\\\.ge\",\"school\\\\.in\",\"school\\\\.nz\",\"school\\\\.za\",\"schoolbus\\\\.jp\",\"schuldock\\\\.de\",\"schulplattform\\\\.de\",\"schulserver\\\\.de\",\"sci\\\\.eg\",\"scientist\\\\.aero\",\"scrapper\\\\-site\\\\.net\",\"scrapping\\\\.cc\",\"scw\\\\.site\",\"sd\\\\.cn\",\"sd\\\\.us\",\"sdscloud\\\\.pl\",\"se\\\\.net\",\"sebastopol\\\\.ua\",\"sec\\\\.ps\",\"secret\\\\.jp\",\"securitytactics\\\\.com\",\"seg\\\\.ar\",\"seg\\\\.br\",\"seidat\\\\.net\",\"sejny\\\\.pl\",\"sel\\\\.no\",\"selbu\\\\.no\",\"selfip\\\\.biz\",\"selfip\\\\.com\",\"selfip\\\\.info\",\"selfip\\\\.net\",\"selfip\\\\.org\",\"selje\\\\.no\",\"seljord\\\\.no\",\"sellfy\\\\.store\",\"sells\\\\-for\\\\-less\\\\.com\",\"sells\\\\-for\\\\-u\\\\.com\",\"sells\\\\-it\\\\.net\",\"sellsyourhome\\\\.org\",\"senasa\\\\.ar\",\"senseering\\\\.net\",\"seoul\\\\.kr\",\"servebbs\\\\.com\",\"servebbs\\\\.net\",\"servebbs\\\\.org\",\"servebeer\\\\.com\",\"serveblog\\\\.net\",\"servebolt\\\\.cloud\",\"servecounterstrike\\\\.com\",\"serveexchange\\\\.com\",\"serveftp\\\\.com\",\"serveftp\\\\.net\",\"serveftp\\\\.org\",\"servegame\\\\.com\",\"servegame\\\\.org\",\"servehalflife\\\\.com\",\"servehttp\\\\.com\",\"servehumour\\\\.com\",\"serveirc\\\\.com\",\"serveminecraft\\\\.net\",\"servemp3\\\\.com\",\"servep2p\\\\.com\",\"servepics\\\\.com\",\"servequake\\\\.com\",\"server\\\\-on\\\\.net\",\"servername\\\\.us\",\"servesarcasm\\\\.com\",\"service\\\\.one\",\"services\\\\.aero\",\"sevastopol\\\\.ua\",\"sex\\\\.hu\",\"sex\\\\.pl\",\"sf\\\\.no\",\"sh\\\\.cn\",\"shacknet\\\\.nu\",\"sheezy\\\\.games\",\"shiga\\\\.jp\",\"shimane\\\\.jp\",\"ship\\\\.place\",\"shipo\\\\.dev\",\"shipstatic\\\\.com\",\"shiptoday\\\\.app\",\"shiptoday\\\\.build\",\"shizuoka\\\\.jp\",\"shop\\\\.bw\",\"shop\\\\.ht\",\"shop\\\\.hu\",\"shop\\\\.pl\",\"shop\\\\.ro\",\"shop\\\\.th\",\"shoparena\\\\.pl\",\"shopitsite\\\\.com\",\"shopselect\\\\.net\",\"shopware\\\\.shop\",\"shopware\\\\.store\",\"show\\\\.aero\",\"si\\\\.it\",\"sic\\\\.it\",\"sicilia\\\\.it\",\"sicily\\\\.it\",\"siellak\\\\.no\",\"siena\\\\.it\",\"sieradz\\\\.pl\",\"sigdal\\\\.no\",\"siiites\\\\.com\",\"siljan\\\\.no\",\"simple\\\\-url\\\\.com\",\"simplesite\\\\.com\",\"simplesite\\\\.gr\",\"simplesite\\\\.pl\",\"simularbox\\\\.app\",\"siracusa\\\\.it\",\"sirdal\\\\.no\",\"siteleaf\\\\.net\",\"sjc\\\\.br\",\"sk\\\\.ca\",\"skanit\\\\.no\",\"skanland\\\\.no\",\"skaun\\\\.no\",\"skedsmo\\\\.no\",\"skedsmokorset\\\\.no\",\"ski\\\\.no\",\"skien\\\\.no\",\"skierniewice\\\\.pl\",\"skierva\\\\.no\",\"skierv\\u00e1\\\\.no\",\"skiptvet\\\\.no\",\"skjak\\\\.no\",\"skjervoy\\\\.no\",\"skjerv\\u00f8y\\\\.no\",\"skj\\u00e5k\\\\.no\",\"sklep\\\\.pl\",\"skoczow\\\\.pl\",\"skodje\\\\.no\",\"skr\\\\.jp\",\"skydiving\\\\.aero\",\"skyscribe\\\\.site\",\"sk\\u00e1nit\\\\.no\",\"sk\\u00e5nland\\\\.no\",\"slask\\\\.pl\",\"slattum\\\\.no\",\"sld\\\\.do\",\"sld\\\\.pa\",\"slg\\\\.br\",\"sliplane\\\\.app\",\"slupsk\\\\.pl\",\"slz\\\\.br\",\"sm\\\\.run\",\"sm\\\\.ua\",\"small\\\\-web\\\\.org\",\"smithbox\\\\.dev\",\"smola\\\\.no\",\"smushcdn\\\\.com\",\"sm\\u00f8la\\\\.no\",\"sn\\\\.cn\",\"snaase\\\\.no\",\"snasa\\\\.no\",\"snillfjord\\\\.no\",\"snoasa\\\\.no\",\"sn\\u00e5ase\\\\.no\",\"sn\\u00e5sa\\\\.no\",\"so\\\\.it\",\"soc\\\\.dz\",\"soc\\\\.lk\",\"sochi\\\\.su\",\"social\\\\.br\",\"soctrang\\\\.vn\",\"softr\\\\.app\",\"software\\\\.aero\",\"sogndal\\\\.no\",\"sogne\\\\.no\",\"sokndal\\\\.no\",\"sol\\\\.site\",\"sola\\\\.no\",\"solidres\\\\.page\",\"solund\\\\.no\",\"somna\\\\.no\",\"sondre\\\\-land\\\\.no\",\"sondrio\\\\.it\",\"songdalen\\\\.no\",\"sonla\\\\.vn\",\"sopot\\\\.pl\",\"sor\\\\-aurdal\\\\.no\",\"sor\\\\-fron\\\\.no\",\"sor\\\\-odal\\\\.no\",\"sor\\\\-varanger\\\\.no\",\"sorfold\\\\.no\",\"sorocaba\\\\.br\",\"sorreisa\\\\.no\",\"sortland\\\\.no\",\"sorum\\\\.no\",\"sos\\\\.pl\",\"sosnowiec\\\\.pl\",\"soundcast\\\\.me\",\"sourcecraft\\\\.site\",\"sp\\\\.it\",\"space\\\\-to\\\\-rent\\\\.com\",\"space\\\\.fast\",\"spawnbase\\\\.app\",\"spb\\\\.ru\",\"spb\\\\.su\",\"spdns\\\\.de\",\"spdns\\\\.eu\",\"spdns\\\\.org\",\"spheron\\\\.live\",\"spjelkavik\\\\.no\",\"sport\\\\.eg\",\"sport\\\\.hu\",\"sprites\\\\.app\",\"spryt\\\\.net\",\"spydeberg\\\\.no\",\"square7\\\\.ch\",\"square7\\\\.de\",\"square7\\\\.net\",\"square\\\\.site\",\"squares\\\\.net\",\"sr\\\\.it\",\"srht\\\\.site\",\"srv\\\\.br\",\"srv\\\\.us\",\"srvdns\\\\.de\",\"sryze\\\\.cc\",\"ss\\\\.it\",\"st\\\\.no\",\"staba\\\\.jp\",\"stackhero\\\\-network\\\\.com\",\"stackit\\\\.gg\",\"stackit\\\\.rocks\",\"stackit\\\\.run\",\"stackit\\\\.zone\",\"stalowa\\\\-wola\\\\.pl\",\"stange\\\\.no\",\"starachowice\\\\.pl\",\"stargard\\\\.pl\",\"stat\\\\.no\",\"stathelle\\\\.no\",\"static\\\\-access\\\\.net\",\"statichost\\\\.page\",\"staticrun\\\\.app\",\"statikcms\\\\.app\",\"stavanger\\\\.no\",\"stavern\\\\.no\",\"steigen\\\\.no\",\"steinkjer\\\\.no\",\"stjordal\\\\.no\",\"stjordalshalsen\\\\.no\",\"stj\\u00f8rdal\\\\.no\",\"stj\\u00f8rdalshalsen\\\\.no\",\"stokke\\\\.no\",\"stor\\\\-elvdal\\\\.no\",\"stord\\\\.no\",\"stordal\\\\.no\",\"store\\\\.bb\",\"store\\\\.cv\",\"store\\\\.dk\",\"store\\\\.nf\",\"store\\\\.ro\",\"store\\\\.st\",\"store\\\\.ve\",\"storebase\\\\.store\",\"storfjord\\\\.no\",\"strand\\\\.no\",\"stranda\\\\.no\",\"strapiapp\\\\.com\",\"streak\\\\-link\\\\.com\",\"streaklinks\\\\.com\",\"streakusercontent\\\\.com\",\"streamlit\\\\.app\",\"streamlitapp\\\\.com\",\"stripper\\\\.jp\",\"stryn\\\\.no\",\"student\\\\.aero\",\"stuff\\\\-4\\\\-sale\\\\.org\",\"stuff\\\\-4\\\\-sale\\\\.us\",\"stufftoread\\\\.com\",\"su\\\\.it\",\"sub\\\\.jp\",\"subsc\\\\-pay\\\\.com\",\"subsc\\\\-pay\\\\.net\",\"subscribepage\\\\.io\",\"sud\\\\-sardegna\\\\.it\",\"suddn\\\\.page\",\"sudsardegna\\\\.it\",\"suedtirol\\\\.it\",\"sula\\\\.no\",\"suldal\\\\.no\",\"suli\\\\.hu\",\"sumy\\\\.ua\",\"sund\\\\.no\",\"sunndal\\\\.no\",\"sunnyday\\\\.jp\",\"suohkan\\\\.no\",\"supabase\\\\.co\",\"supabase\\\\.in\",\"supabase\\\\.net\",\"supersale\\\\.jp\",\"support\\\\.site\",\"surge\\\\.sh\",\"surnadal\\\\.no\",\"surveys\\\\.so\",\"suwalki\\\\.pl\",\"sv\\\\.it\",\"svalbard\\\\.no\",\"sveio\\\\.no\",\"svelvik\\\\.no\",\"svn\\\\-repos\\\\.de\",\"sweetpepper\\\\.org\",\"swidnica\\\\.pl\",\"swidnik\\\\.pl\",\"swiebodzin\\\\.pl\",\"swinoujscie\\\\.pl\",\"sx\\\\.cn\",\"sykkylven\\\\.no\",\"syncloud\\\\.it\",\"synology\\\\.me\",\"sytes\\\\.net\",\"szczecin\\\\.pl\",\"szczytno\\\\.pl\",\"szex\\\\.hu\",\"szkola\\\\.pl\",\"s\\u00e1lat\\\\.no\",\"s\\u00e1l\\u00e1t\\\\.no\",\"s\\u00f8gne\\\\.no\",\"s\\u00f8mna\\\\.no\",\"s\\u00f8ndre\\\\-land\\\\.no\",\"s\\u00f8r\\\\-aurdal\\\\.no\",\"s\\u00f8r\\\\-fron\\\\.no\",\"s\\u00f8r\\\\-odal\\\\.no\",\"s\\u00f8r\\\\-varanger\\\\.no\",\"s\\u00f8rfold\\\\.no\",\"s\\u00f8rreisa\\\\.no\",\"s\\u00f8rum\\\\.no\",\"s\\u00fcdtirol\\\\.it\",\"t\\\\.bg\",\"t\\\\.se\",\"ta\\\\.it\",\"taa\\\\.it\",\"taifun\\\\-dns\\\\.de\",\"tana\\\\.no\",\"tananger\\\\.no\",\"tank\\\\.jp\",\"taranto\\\\.it\",\"targi\\\\.pl\",\"tarnobrzeg\\\\.pl\",\"tas\\\\.au\",\"tashkent\\\\.su\",\"taveusercontent\\\\.com\",\"taxi\\\\.aero\",\"taxi\\\\.br\",\"tayninh\\\\.vn\",\"tc\\\\.br\",\"tche\\\\.br\",\"tcp4\\\\.me\",\"te\\\\.it\",\"te\\\\.ua\",\"teaches\\\\-yoga\\\\.com\",\"tec\\\\.br\",\"tec\\\\.ve\",\"tech\\\\.ec\",\"tech\\\\.orange\",\"tecnologia\\\\.bo\",\"tel\\\\.tr\",\"telebit\\\\.app\",\"telebit\\\\.io\",\"teleport\\\\.sh\",\"temp\\\\-dns\\\\.com\",\"tempio\\\\-olbia\\\\.it\",\"tempioolbia\\\\.it\",\"tempurl\\\\.host\",\"teo\\\\.br\",\"teramo\\\\.it\",\"termez\\\\.su\",\"terni\\\\.it\",\"ternopil\\\\.ua\",\"terramind\\\\.io\",\"test\\\\-iserv\\\\.de\",\"test\\\\.tj\",\"tests\\\\.cx\",\"tgory\\\\.pl\",\"thaibinh\\\\.vn\",\"thainguyen\\\\.vn\",\"thanhhoa\\\\.vn\",\"thanhphohochiminh\\\\.vn\",\"the\\\\.br\",\"thefusebase\\\\.app\",\"theshop\\\\.jp\",\"theworkpc\\\\.com\",\"thick\\\\.jp\",\"thingdustdata\\\\.com\",\"threadedstack\\\\.dev\",\"thruhere\\\\.net\",\"thuathienhue\\\\.vn\",\"tickets\\\\.io\",\"tiengiang\\\\.vn\",\"time\\\\.no\",\"tingvoll\\\\.no\",\"tinn\\\\.no\",\"tj\\\\.cn\",\"tjeldsund\\\\.no\",\"tjielte\\\\.no\",\"tjome\\\\.no\",\"tj\\u00f8me\\\\.no\",\"tksat\\\\.bo\",\"tlon\\\\.network\",\"tm\\\\.cy\",\"tm\\\\.dz\",\"tm\\\\.fr\",\"tm\\\\.hu\",\"tm\\\\.km\",\"tm\\\\.mc\",\"tm\\\\.no\",\"tm\\\\.pl\",\"tm\\\\.ro\",\"tm\\\\.se\",\"tm\\\\.za\",\"tmp\\\\.br\",\"tmp\\\\.now\",\"tn\\\\.it\",\"tn\\\\.us\",\"tnas\\\\.online\",\"tnx\\\\.ge\",\"to\\\\.it\",\"tochigi\\\\.jp\",\"togliatti\\\\.su\",\"tokke\\\\.no\",\"tokushima\\\\.jp\",\"tokyo\\\\.jp\",\"tolga\\\\.no\",\"tonkotsu\\\\.jp\",\"tonsberg\\\\.no\",\"toolforge\\\\.org\",\"torino\\\\.it\",\"torproject\\\\.net\",\"torsken\\\\.no\",\"torun\\\\.pl\",\"tos\\\\.it\",\"toscana\\\\.it\",\"tottori\\\\.jp\",\"tourism\\\\.bj\",\"tourism\\\\.pl\",\"tourism\\\\.tn\",\"townnews\\\\-staging\\\\.com\",\"toyama\\\\.jp\",\"tozsde\\\\.hu\",\"tp\\\\.it\",\"tr\\\\.it\",\"tr\\\\.no\",\"tra\\\\.kp\",\"trader\\\\.aero\",\"trading\\\\.aero\",\"traeumtgerade\\\\.de\",\"trafficmanager\\\\.net\",\"trafficplex\\\\.cloud\",\"trainer\\\\.aero\",\"trana\\\\.no\",\"tranby\\\\.no\",\"trani\\\\-andria\\\\-barletta\\\\.it\",\"trani\\\\-barletta\\\\-andria\\\\.it\",\"traniandriabarletta\\\\.it\",\"tranibarlettaandria\\\\.it\",\"tranoy\\\\.no\",\"translate\\\\.goog\",\"transporte\\\\.bo\",\"tran\\u00f8y\\\\.no\",\"trapani\\\\.it\",\"travel\\\\.in\",\"travel\\\\.pl\",\"travinh\\\\.vn\",\"trd\\\\.br\",\"trentin\\\\-sud\\\\-tirol\\\\.it\",\"trentin\\\\-sudtirol\\\\.it\",\"trentin\\\\-sued\\\\-tirol\\\\.it\",\"trentin\\\\-suedtirol\\\\.it\",\"trentin\\\\-s\\u00fcd\\\\-tirol\\\\.it\",\"trentin\\\\-s\\u00fcdtirol\\\\.it\",\"trentino\\\\-a\\\\-adige\\\\.it\",\"trentino\\\\-aadige\\\\.it\",\"trentino\\\\-alto\\\\-adige\\\\.it\",\"trentino\\\\-altoadige\\\\.it\",\"trentino\\\\-s\\\\-tirol\\\\.it\",\"trentino\\\\-stirol\\\\.it\",\"trentino\\\\-sud\\\\-tirol\\\\.it\",\"trentino\\\\-sudtirol\\\\.it\",\"trentino\\\\-sued\\\\-tirol\\\\.it\",\"trentino\\\\-suedtirol\\\\.it\",\"trentino\\\\-s\\u00fcd\\\\-tirol\\\\.it\",\"trentino\\\\-s\\u00fcdtirol\\\\.it\",\"trentino\\\\.it\",\"trentinoa\\\\-adige\\\\.it\",\"trentinoaadige\\\\.it\",\"trentinoalto\\\\-adige\\\\.it\",\"trentinoaltoadige\\\\.it\",\"trentinos\\\\-tirol\\\\.it\",\"trentinostirol\\\\.it\",\"trentinosud\\\\-tirol\\\\.it\",\"trentinosued\\\\-tirol\\\\.it\",\"trentinosuedtirol\\\\.it\",\"trentinos\\u00fcd\\\\-tirol\\\\.it\",\"trentinos\\u00fcdtirol\\\\.it\",\"trentinsud\\\\-tirol\\\\.it\",\"trentinsudtirol\\\\.it\",\"trentinsued\\\\-tirol\\\\.it\",\"trentinsuedtirol\\\\.it\",\"trentins\\u00fcd\\\\-tirol\\\\.it\",\"trentins\\u00fcdtirol\\\\.it\",\"trento\\\\.it\",\"treviso\\\\.it\",\"trieste\\\\.it\",\"troandin\\\\.no\",\"trogstad\\\\.no\",\"troitsk\\\\.su\",\"tromsa\\\\.no\",\"tromso\\\\.no\",\"troms\\u00f8\\\\.no\",\"trondheim\\\\.no\",\"try\\\\-snowplow\\\\.com\",\"trycloudflare\\\\.com\",\"trysil\\\\.no\",\"tr\\u00e6na\\\\.no\",\"tr\\u00f8gstad\\\\.no\",\"ts\\\\.it\",\"ts\\\\.net\",\"tselinograd\\\\.su\",\"tsk\\\\.tr\",\"tt\\\\.im\",\"tul\\\\.ec\",\"tula\\\\.su\",\"tuleap\\\\-partners\\\\.com\",\"tunk\\\\.org\",\"tunnelmole\\\\.net\",\"tur\\\\.ar\",\"tur\\\\.br\",\"tur\\\\.ec\",\"turek\\\\.pl\",\"turin\\\\.it\",\"turystyka\\\\.pl\",\"tuscany\\\\.it\",\"tuva\\\\.su\",\"tuxfamily\\\\.org\",\"tuyenquang\\\\.vn\",\"tv\\\\.bb\",\"tv\\\\.bd\",\"tv\\\\.bo\",\"tv\\\\.br\",\"tv\\\\.eg\",\"tv\\\\.im\",\"tv\\\\.in\",\"tv\\\\.it\",\"tv\\\\.jo\",\"tv\\\\.sd\",\"tv\\\\.tr\",\"tv\\\\.tz\",\"tvedestrand\\\\.no\",\"tw\\\\.cn\",\"twmail\\\\.cc\",\"twmail\\\\.net\",\"twmail\\\\.org\",\"tx\\\\.us\",\"tychy\\\\.pl\",\"tydal\\\\.no\",\"tynset\\\\.no\",\"typedream\\\\.app\",\"typo3server\\\\.info\",\"tysfjord\\\\.no\",\"tysnes\\\\.no\",\"tysvar\\\\.no\",\"tysv\\u00e6r\\\\.no\",\"tz\\\\.kg\",\"t\\u00f8nsberg\\\\.no\",\"u\\\\.bg\",\"u\\\\.se\",\"ub\\\\.in\",\"uber\\\\.space\",\"ud\\\\.it\",\"udi\\\\.br\",\"udine\\\\.it\",\"uenorge\\\\.no\",\"ufcfan\\\\.org\",\"uh\\\\-oh\\\\.jp\",\"uio\\\\.ec\",\"uk\\\\.app\",\"uk\\\\.cc\",\"uk\\\\.com\",\"uk\\\\.in\",\"uk\\\\.net\",\"ullensaker\\\\.no\",\"ullensvang\\\\.no\",\"ulsan\\\\.kr\",\"ulstein\\\\.no\",\"ulvik\\\\.no\",\"umb\\\\.it\",\"umbria\\\\.it\",\"umso\\\\.co\",\"uncld\\\\.dev\",\"under\\\\.jp\",\"undo\\\\.jp\",\"uni5\\\\.net\",\"unicloud\\\\.pl\",\"union\\\\.aero\",\"unison\\\\-services\\\\.cloud\",\"univ\\\\.bj\",\"univ\\\\.sn\",\"unjarga\\\\.no\",\"unj\\u00e1rga\\\\.no\",\"unrent\\\\.page\",\"unusualperson\\\\.com\",\"up\\\\.in\",\"upper\\\\.jp\",\"upsunapp\\\\.com\",\"urbino\\\\-pesaro\\\\.it\",\"urbinopesaro\\\\.it\",\"uri\\\\.arpa\",\"url\\\\.tw\",\"urn\\\\.arpa\",\"urown\\\\.cloud\",\"us1\\\\-plenit\\\\.com\",\"us\\\\.cc\",\"us\\\\.ci\",\"us\\\\.com\",\"us\\\\.in\",\"us\\\\.kg\",\"us\\\\.org\",\"us\\\\.ug\",\"usercontent\\\\.jp\",\"usercontent\\\\.me\",\"usgovcloudapp\\\\.net\",\"usgovtrafficmanager\\\\.net\",\"ustka\\\\.pl\",\"ut\\\\.us\",\"utazas\\\\.hu\",\"utsira\\\\.no\",\"utwente\\\\.io\",\"uwu\\\\.ai\",\"uz\\\\.ua\",\"uzhgorod\\\\.ua\",\"uzhhorod\\\\.ua\",\"v0\\\\.build\",\"v6\\\\.army\",\"v6\\\\.navy\",\"v6\\\\.rocks\",\"v\\\\-info\\\\.info\",\"v\\\\.bg\",\"v\\\\.ua\",\"va\\\\.it\",\"va\\\\.no\",\"va\\\\.us\",\"vaapste\\\\.no\",\"vadso\\\\.no\",\"vads\\u00f8\\\\.no\",\"vaga\\\\.no\",\"vagan\\\\.no\",\"vagsoy\\\\.no\",\"vaksdal\\\\.no\",\"val\\\\-d\\\\-aosta\\\\.it\",\"val\\\\-daosta\\\\.it\",\"val\\\\.run\",\"vald\\\\-aosta\\\\.it\",\"valle\\\\-aosta\\\\.it\",\"valle\\\\-d\\\\-aosta\\\\.it\",\"valle\\\\-daosta\\\\.it\",\"valle\\\\.no\",\"valleaosta\\\\.it\",\"valled\\\\-aosta\\\\.it\",\"valledaosta\\\\.it\",\"vallee\\\\-aoste\\\\.it\",\"vallee\\\\-d\\\\-aoste\\\\.it\",\"valleeaoste\\\\.it\",\"valleedaoste\\\\.it\",\"vall\\u00e9e\\\\-aoste\\\\.it\",\"vall\\u00e9e\\\\-d\\\\-aoste\\\\.it\",\"vall\\u00e9eaoste\\\\.it\",\"vall\\u00e9edaoste\\\\.it\",\"vang\\\\.no\",\"vanylven\\\\.no\",\"vao\\\\.it\",\"vapor\\\\.cloud\",\"vaporcloud\\\\.io\",\"var\\\\.re\",\"vardo\\\\.no\",\"vard\\u00f8\\\\.no\",\"varese\\\\.it\",\"varggat\\\\.no\",\"varoy\\\\.no\",\"vb\\\\.it\",\"vc\\\\.it\",\"vda\\\\.it\",\"ve\\\\.it\",\"vefsn\\\\.no\",\"vega\\\\.no\",\"vegarshei\\\\.no\",\"veg\\u00e5rshei\\\\.no\",\"velvet\\\\.jp\",\"ven\\\\.it\",\"veneto\\\\.it\",\"venezia\\\\.it\",\"venice\\\\.it\",\"vennesla\\\\.no\",\"verbania\\\\.it\",\"verbano\\\\-cusio\\\\-ossola\\\\.it\",\"vercel\\\\.app\",\"vercel\\\\.dev\",\"vercel\\\\.run\",\"vercelli\\\\.it\",\"verdal\\\\.no\",\"verona\\\\.it\",\"verran\\\\.no\",\"verse\\\\.jp\",\"versus\\\\.jp\",\"vesence\\\\.app\",\"vestby\\\\.no\",\"vestnes\\\\.no\",\"vestre\\\\-slidre\\\\.no\",\"vestre\\\\-toten\\\\.no\",\"vestvagoy\\\\.no\",\"vestv\\u00e5g\\u00f8y\\\\.no\",\"vet\\\\.br\",\"vet\\\\.ec\",\"veterinaire\\\\.fr\",\"veterinaire\\\\.km\",\"vevelstad\\\\.no\",\"vf\\\\.no\",\"vgs\\\\.no\",\"vi\\\\.it\",\"vi\\\\.us\",\"vibehost\\\\.space\",\"vibekit\\\\.page\",\"vibo\\\\-valentia\\\\.it\",\"vibovalentia\\\\.it\",\"vic\\\\.au\",\"vicenza\\\\.it\",\"vicp\\\\.fun\",\"video\\\\.hu\",\"view\\\\.fast\",\"vik\\\\.no\",\"vikna\\\\.no\",\"vindafjord\\\\.no\",\"vinhlong\\\\.vn\",\"vinhphuc\\\\.vn\",\"vinnica\\\\.ua\",\"vinnytsia\\\\.ua\",\"virtual\\\\-user\\\\.de\",\"virtualserver\\\\.io\",\"virtualuser\\\\.de\",\"visordeploy\\\\.com\",\"vistablog\\\\.ir\",\"viterbo\\\\.it\",\"vivenushop\\\\.com\",\"vivenushop\\\\.dev\",\"vivian\\\\.jp\",\"vix\\\\.br\",\"vki\\\\.kr\",\"vladikavkaz\\\\.ru\",\"vladikavkaz\\\\.su\",\"vladimir\\\\.ru\",\"vladimir\\\\.su\",\"vlog\\\\.br\",\"vn\\\\.ua\",\"voagat\\\\.no\",\"voati\\\\.host\",\"volda\\\\.no\",\"vologda\\\\.su\",\"volyn\\\\.ua\",\"voorloper\\\\.cloud\",\"voss\\\\.no\",\"vossevangen\\\\.no\",\"vp4\\\\.me\",\"vpndns\\\\.net\",\"vpnplus\\\\.to\",\"vps\\\\-host\\\\.net\",\"vr\\\\.it\",\"vs\\\\.it\",\"vt\\\\.it\",\"vt\\\\.us\",\"vusercontent\\\\.net\",\"vv\\\\.it\",\"v\\u00e1rgg\\u00e1t\\\\.no\",\"v\\u00e5gan\\\\.no\",\"v\\u00e5gs\\u00f8y\\\\.no\",\"v\\u00e5g\\u00e5\\\\.no\",\"v\\u00e6r\\u00f8y\\\\.no\",\"w\\\\-corp\\\\-staticblitz\\\\.com\",\"w\\\\-credentialless\\\\-staticblitz\\\\.com\",\"w\\\\-staticblitz\\\\.com\",\"w\\\\.bg\",\"w\\\\.se\",\"wa\\\\.au\",\"wa\\\\.us\",\"wakayama\\\\.jp\",\"wal\\\\.app\",\"walbrzych\\\\.pl\",\"warmia\\\\.pl\",\"warszawa\\\\.pl\",\"wasmer\\\\.app\",\"watson\\\\.jp\",\"waw\\\\.pl\",\"we\\\\.bs\",\"web\\\\.app\",\"web\\\\.bo\",\"web\\\\.do\",\"web\\\\.gu\",\"web\\\\.id\",\"web\\\\.in\",\"web\\\\.lk\",\"web\\\\.nf\",\"web\\\\.ni\",\"web\\\\.pk\",\"web\\\\.tj\",\"web\\\\.tr\",\"web\\\\.ve\",\"web\\\\.za\",\"webadorsite\\\\.com\",\"webflow\\\\.io\",\"webflowtest\\\\.io\",\"webhop\\\\.biz\",\"webhop\\\\.info\",\"webhop\\\\.me\",\"webhop\\\\.net\",\"webhop\\\\.org\",\"webhosting\\\\.be\",\"weblike\\\\.jp\",\"webredirect\\\\.org\",\"website\\\\.one\",\"websitebuilder\\\\.online\",\"websozai\\\\.jp\",\"webspace\\\\-host\\\\.com\",\"webspace\\\\.rocks\",\"webspaceconfig\\\\.de\",\"webthings\\\\.io\",\"wegrow\\\\.pl\",\"whitesnow\\\\.jp\",\"wi\\\\.us\",\"wielun\\\\.pl\",\"wiki\\\\.bo\",\"wiki\\\\.br\",\"windsurf\\\\.app\",\"windsurf\\\\.build\",\"wirechunk\\\\.site\",\"wiredbladehosting\\\\.com\",\"withamp\\\\.app\",\"withgoogle\\\\.com\",\"withyoutube\\\\.com\",\"wix\\\\.run\",\"wixsite\\\\.com\",\"wixstudio\\\\.com\",\"wixstudio\\\\.io\",\"wjg\\\\.jp\",\"wlocl\\\\.pl\",\"wloclawek\\\\.pl\",\"wmcloud\\\\.org\",\"wmflabs\\\\.org\",\"wnext\\\\.app\",\"wodzislaw\\\\.pl\",\"wolkie\\\\.dev\",\"wolomin\\\\.pl\",\"woltlab\\\\-demo\\\\.com\",\"wordsmithmcpcontent\\\\.com\",\"workers\\\\.dev\",\"workinggroup\\\\.aero\",\"workisboring\\\\.com\",\"works\\\\.aero\",\"worse\\\\-than\\\\.tv\",\"wp2\\\\.host\",\"wpdevcloud\\\\.com\",\"wpenginepowered\\\\.com\",\"wphostedmail\\\\.com\",\"wpmucdn\\\\.com\",\"wpmudev\\\\.host\",\"wpsquared\\\\.site\",\"writesthisblog\\\\.com\",\"wroc\\\\.pl\",\"wroclaw\\\\.pl\",\"wv\\\\.us\",\"www\\\\.ro\",\"wwxx\\\\.uk\",\"wy\\\\.us\",\"wz\\\\.io\",\"wz\\\\.org\",\"x0\\\\.com\",\"x0\\\\.to\",\"x443\\\\.pw\",\"x\\\\.bg\",\"x\\\\.se\",\"xii\\\\.jp\",\"xj\\\\.cn\",\"xmit\\\\.dev\",\"xport\\\\.free\",\"xport\\\\.host\",\"xport\\\\.sh\",\"xs4all\\\\.space\",\"xtooldevice\\\\.com\",\"xwx\\\\.me\",\"xx\\\\.kg\",\"xxx\\\\.ec\",\"xyz\\\\.br\",\"xyz\\\\.ci\",\"xz\\\\.cn\",\"y\\\\.bg\",\"y\\\\.se\",\"yalta\\\\.ua\",\"yamagata\\\\.jp\",\"yamaguchi\\\\.jp\",\"yamanashi\\\\.jp\",\"yandexcloud\\\\.net\",\"yenbai\\\\.vn\",\"yicp\\\\.fun\",\"yk\\\\.ca\",\"yn\\\\.cn\",\"ynh\\\\.fr\",\"yolasite\\\\.com\",\"you2\\\\.pl\",\"z\\\\.bg\",\"z\\\\.se\",\"za\\\\.bz\",\"za\\\\.com\",\"za\\\\.net\",\"za\\\\.org\",\"zabc\\\\.net\",\"zachpomor\\\\.pl\",\"zagan\\\\.pl\",\"zakarpattia\\\\.ua\",\"zakopane\\\\.pl\",\"zap\\\\.cloud\",\"zaporizhzhe\\\\.ua\",\"zaporizhzhia\\\\.ua\",\"zapto\\\\.org\",\"zarow\\\\.pl\",\"zeabur\\\\.app\",\"zgierz\\\\.pl\",\"zgora\\\\.pl\",\"zgorzelec\\\\.pl\",\"zhitomir\\\\.ua\",\"zhytomyr\\\\.ua\",\"zicp\\\\.fun\",\"zite\\\\.so\",\"zj\\\\.cn\",\"zlg\\\\.br\",\"zombie\\\\.jp\",\"zone\\\\.id\",\"zp\\\\.ua\",\"zt\\\\.ua\",\"zz\\\\.ac\",\"zzo\\\\.kr\",\"\\u00e1k\\u014boluokta\\\\.no\",\"\\u00e1laheadju\\\\.no\",\"\\u00e1lt\\u00e1\\\\.no\",\"\\u00e5fjord\\\\.no\",\"\\u00e5krehamn\\\\.no\",\"\\u00e5l\\\\.no\",\"\\u00e5lesund\\\\.no\",\"\\u00e5lg\\u00e5rd\\\\.no\",\"\\u00e5mli\\\\.no\",\"\\u00e5mot\\\\.no\",\"\\u00e5rdal\\\\.no\",\"\\u00e5s\\\\.no\",\"\\u00e5seral\\\\.no\",\"\\u00e5snes\\\\.no\",\"\\u00f8ksnes\\\\.no\",\"\\u00f8rland\\\\.no\",\"\\u00f8rskog\\\\.no\",\"\\u00f8rsta\\\\.no\",\"\\u00f8stre\\\\-toten\\\\.no\",\"\\u00f8vre\\\\-eiker\\\\.no\",\"\\u00f8yer\\\\.no\",\"\\u00f8ygarden\\\\.no\",\"\\u00f8ystre\\\\-slidre\\\\.no\",\"\\u010d\\u00e1hcesuolo\\\\.no\",\"\\u0430\\u043a\\\\.\\u0441\\u0440\\u0431\",\"\\u0431\\u0438\\u0437\\\\.\\u0440\\u0443\\u0441\",\"\\u043a\\u043e\\u043c\\\\.\\u0440\\u0443\\u0441\",\"\\u043a\\u0440\\u044b\\u043c\\\\.\\u0440\\u0443\\u0441\",\"\\u043c\\u0438\\u0440\\\\.\\u0440\\u0443\\u0441\",\"\\u043c\\u0441\\u043a\\\\.\\u0440\\u0443\\u0441\",\"\\u043e\\u0431\\u0440\\\\.\\u0441\\u0440\\u0431\",\"\\u043e\\u0434\\\\.\\u0441\\u0440\\u0431\",\"\\u043e\\u0440\\u0433\\\\.\\u0440\\u0443\\u0441\",\"\\u043e\\u0440\\u0433\\\\.\\u0441\\u0440\\u0431\",\"\\u043f\\u0440\\\\.\\u0441\\u0440\\u0431\",\"\\u0441\\u0430\\u043c\\u0430\\u0440\\u0430\\\\.\\u0440\\u0443\\u0441\",\"\\u0441\\u043e\\u0447\\u0438\\\\.\\u0440\\u0443\\u0441\",\"\\u0441\\u043f\\u0431\\\\.\\u0440\\u0443\\u0441\",\"\\u0443\\u043f\\u0440\\\\.\\u0441\\u0440\\u0431\",\"\\u044f\\\\.\\u0440\\u0443\\u0441\",\"\\u05d0\\u05e7\\u05d3\\u05de\\u05d9\\u05d4\\\\.\\u05d9\\u05e9\\u05e8\\u05d0\\u05dc\",\"\\u05d9\\u05e9\\u05d5\\u05d1\\\\.\\u05d9\\u05e9\\u05e8\\u05d0\\u05dc\",\"\\u05de\\u05de\\u05e9\\u05dc\\\\.\\u05d9\\u05e9\\u05e8\\u05d0\\u05dc\",\"\\u05e6\\u05d4\\u05dc\\\\.\\u05d9\\u05e9\\u05e8\\u05d0\\u05dc\",\"\\u0627\\u064a\\u0631\\u0627\\u0646\\\\.ir\",\"\\u0627\\u06cc\\u0631\\u0627\\u0646\\\\.ir\",\"\\u0e17\\u0e2b\\u0e32\\u0e23\\\\.\\u0e44\\u0e17\\u0e22\",\"\\u0e18\\u0e38\\u0e23\\u0e01\\u0e34\\u0e08\\\\.\\u0e44\\u0e17\\u0e22\",\"\\u0e23\\u0e31\\u0e10\\u0e1a\\u0e32\\u0e25\\\\.\\u0e44\\u0e17\\u0e22\",\"\\u0e28\\u0e36\\u0e01\\u0e29\\u0e32\\\\.\\u0e44\\u0e17\\u0e22\",\"\\u0e2d\\u0e07\\u0e04\\u0e4c\\u0e01\\u0e23\\\\.\\u0e44\\u0e17\\u0e22\",\"\\u0e40\\u0e19\\u0e47\\u0e15\\\\.\\u0e44\\u0e17\\u0e22\",\"\\u1b29\\u1b2e\\u1b36\\\\.id\",\"\\u4e09\\u91cd\\\\.jp\",\"\\u4e2a\\u4eba\\\\.hk\",\"\\u4eac\\u90fd\\\\.jp\",\"\\u4f50\\u8cc0\\\\.jp\",\"\\u500b\\u4eba\\\\.hk\",\"\\u500b\\u4eba\\\\.\\u9999\\u6e2f\",\"\\u516c\\u53f8\\\\.cn\",\"\\u516c\\u53f8\\\\.hk\",\"\\u516c\\u53f8\\\\.\\u9999\\u6e2f\",\"\\u5175\\u5eab\\\\.jp\",\"\\u5317\\u6d77\\u9053\\\\.jp\",\"\\u5343\\u8449\\\\.jp\",\"\\u548c\\u6b4c\\u5c71\\\\.jp\",\"\\u57fc\\u7389\\\\.jp\",\"\\u5927\\u5206\\\\.jp\",\"\\u5927\\u962a\\\\.jp\",\"\\u5948\\u826f\\\\.jp\",\"\\u5bae\\u57ce\\\\.jp\",\"\\u5bae\\u5d0e\\\\.jp\",\"\\u5bcc\\u5c71\\\\.jp\",\"\\u5c71\\u53e3\\\\.jp\",\"\\u5c71\\u5f62\\\\.jp\",\"\\u5c71\\u68a8\\\\.jp\",\"\\u5c90\\u961c\\\\.jp\",\"\\u5ca1\\u5c71\\\\.jp\",\"\\u5ca9\\u624b\\\\.jp\",\"\\u5cf6\\u6839\\\\.jp\",\"\\u5e83\\u5cf6\\\\.jp\",\"\\u5fb3\\u5cf6\\\\.jp\",\"\\u611b\\u5a9b\\\\.jp\",\"\\u611b\\u77e5\\\\.jp\",\"\\u653f\\u5e9c\\\\.hk\",\"\\u653f\\u5e9c\\\\.\\u9999\\u6e2f\",\"\\u654e\\u80b2\\\\.hk\",\"\\u6559\\u80b2\\\\.hk\",\"\\u6559\\u80b2\\\\.\\u9999\\u6e2f\",\"\\u65b0\\u6f5f\\\\.jp\",\"\\u6771\\u4eac\\\\.jp\",\"\\u6803\\u6728\\\\.jp\",\"\\u6c96\\u7e04\\\\.jp\",\"\\u6ecb\\u8cc0\\\\.jp\",\"\\u718a\\u672c\\\\.jp\",\"\\u77f3\\u5ddd\\\\.jp\",\"\\u795e\\u5948\\u5ddd\\\\.jp\",\"\\u798f\\u4e95\\\\.jp\",\"\\u798f\\u5ca1\\\\.jp\",\"\\u798f\\u5cf6\\\\.jp\",\"\\u79cb\\u7530\\\\.jp\",\"\\u7b87\\u4eba\\\\.hk\",\"\\u7d44\\u7e54\\\\.hk\",\"\\u7d44\\u7e54\\\\.\\u9999\\u6e2f\",\"\\u7d44\\u7ec7\\\\.hk\",\"\\u7db2\\u7d61\\\\.cn\",\"\\u7db2\\u7d61\\\\.hk\",\"\\u7db2\\u7d61\\\\.\\u9999\\u6e2f\",\"\\u7db2\\u7edc\\\\.hk\",\"\\u7ec4\\u7e54\\\\.hk\",\"\\u7ec4\\u7ec7\\\\.hk\",\"\\u7f51\\u7d61\\\\.hk\",\"\\u7f51\\u7edc\\\\.cn\",\"\\u7f51\\u7edc\\\\.hk\",\"\\u7fa4\\u99ac\\\\.jp\",\"\\u8328\\u57ce\\\\.jp\",\"\\u9577\\u5d0e\\\\.jp\",\"\\u9577\\u91ce\\\\.jp\",\"\\u9752\\u68ee\\\\.jp\",\"\\u9759\\u5ca1\\\\.jp\",\"\\u9999\\u5ddd\\\\.jp\",\"\\u9ad8\\u77e5\\\\.jp\",\"\\u9ce5\\u53d6\\\\.jp\",\"\\u9e7f\\u5150\\u5cf6\\\\.jp\",\"aaa\",\"aarp\",\"abb\",\"abbott\",\"abbvie\",\"abc\",\"able\",\"abogado\",\"abudhabi\",\"ac\",\"academy\",\"accenture\",\"accountant\",\"accountants\",\"aco\",\"actor\",\"ad\",\"ads\",\"adult\",\"ae\",\"aeg\",\"aero\",\"aetna\",\"af\",\"afl\",\"africa\",\"ag\",\"agakhan\",\"agency\",\"ai\",\"aig\",\"airbus\",\"airforce\",\"airtel\",\"akdn\",\"al\",\"alibaba\",\"alipay\",\"allfinanz\",\"allstate\",\"ally\",\"alsace\",\"alstom\",\"am\",\"amazon\",\"americanexpress\",\"americanfamily\",\"amex\",\"amfam\",\"amica\",\"amsterdam\",\"analytics\",\"android\",\"anquan\",\"anz\",\"ao\",\"aol\",\"apartments\",\"app\",\"apple\",\"aq\",\"aquarelle\",\"ar\",\"arab\",\"aramco\",\"archi\",\"army\",\"arpa\",\"art\",\"arte\",\"as\",\"asda\",\"asia\",\"associates\",\"at\",\"athleta\",\"attorney\",\"au\",\"auction\",\"audi\",\"audible\",\"audio\",\"auspost\",\"author\",\"auto\",\"autos\",\"aw\",\"aws\",\"ax\",\"axa\",\"az\",\"azure\",\"ba\",\"baby\",\"baidu\",\"banamex\",\"band\",\"bank\",\"bar\",\"barcelona\",\"barclaycard\",\"barclays\",\"barefoot\",\"bargains\",\"baseball\",\"basketball\",\"bauhaus\",\"bayern\",\"bb\",\"bbc\",\"bbt\",\"bbva\",\"bcg\",\"bcn\",\"bd\",\"be\",\"beats\",\"beauty\",\"beer\",\"berlin\",\"best\",\"bestbuy\",\"bet\",\"bf\",\"bg\",\"bh\",\"bharti\",\"bi\",\"bible\",\"bid\",\"bike\",\"bing\",\"bingo\",\"bio\",\"biz\",\"bj\",\"black\",\"blackfriday\",\"blockbuster\",\"blog\",\"bloomberg\",\"blue\",\"bm\",\"bms\",\"bmw\",\"bn\",\"bnpparibas\",\"bo\",\"boats\",\"boehringer\",\"bofa\",\"bom\",\"bond\",\"boo\",\"book\",\"booking\",\"bosch\",\"bostik\",\"boston\",\"bot\",\"boutique\",\"box\",\"br\",\"bradesco\",\"bridgestone\",\"broadway\",\"broker\",\"brother\",\"brussels\",\"bs\",\"bt\",\"build\",\"builders\",\"business\",\"buy\",\"buzz\",\"bv\",\"bw\",\"by\",\"bz\",\"bzh\",\"ca\",\"cab\",\"cafe\",\"cal\",\"call\",\"calvinklein\",\"cam\",\"camera\",\"camp\",\"canon\",\"capetown\",\"capital\",\"capitalone\",\"car\",\"caravan\",\"cards\",\"care\",\"career\",\"careers\",\"cars\",\"casa\",\"case\",\"cash\",\"casino\",\"cat\",\"catering\",\"catholic\",\"cba\",\"cbn\",\"cbre\",\"cc\",\"cd\",\"center\",\"ceo\",\"cern\",\"cf\",\"cfa\",\"cfd\",\"cg\",\"ch\",\"chanel\",\"channel\",\"charity\",\"chase\",\"chat\",\"cheap\",\"chintai\",\"christmas\",\"chrome\",\"church\",\"ci\",\"cipriani\",\"circle\",\"cisco\",\"citadel\",\"citi\",\"citic\",\"city\",\"cl\",\"claims\",\"cleaning\",\"click\",\"clinic\",\"clinique\",\"clothing\",\"cloud\",\"club\",\"clubmed\",\"cm\",\"cn\",\"co\",\"coach\",\"codes\",\"coffee\",\"college\",\"cologne\",\"com\",\"commbank\",\"community\",\"company\",\"compare\",\"computer\",\"comsec\",\"condos\",\"construction\",\"consulting\",\"contact\",\"contractors\",\"cooking\",\"cool\",\"coop\",\"corsica\",\"country\",\"coupon\",\"coupons\",\"courses\",\"cpa\",\"cr\",\"credit\",\"creditcard\",\"creditunion\",\"cricket\",\"crown\",\"crs\",\"cruise\",\"cruises\",\"cu\",\"cuisinella\",\"cv\",\"cw\",\"cx\",\"cy\",\"cymru\",\"cyou\",\"cz\",\"dad\",\"dance\",\"data\",\"date\",\"dating\",\"datsun\",\"day\",\"dclk\",\"dds\",\"de\",\"deal\",\"dealer\",\"deals\",\"degree\",\"delivery\",\"dell\",\"deloitte\",\"delta\",\"democrat\",\"dental\",\"dentist\",\"desi\",\"design\",\"dev\",\"dhl\",\"diamonds\",\"diet\",\"digital\",\"direct\",\"directory\",\"discount\",\"discover\",\"dish\",\"diy\",\"dj\",\"dk\",\"dm\",\"dnp\",\"do\",\"docs\",\"doctor\",\"dog\",\"domains\",\"dot\",\"download\",\"drive\",\"dtv\",\"dubai\",\"dupont\",\"durban\",\"dvag\",\"dvr\",\"dz\",\"earth\",\"eat\",\"ec\",\"eco\",\"edeka\",\"edu\",\"education\",\"ee\",\"eg\",\"email\",\"emerck\",\"energy\",\"engineer\",\"engineering\",\"enterprises\",\"epson\",\"equipment\",\"ericsson\",\"erni\",\"es\",\"esq\",\"estate\",\"et\",\"eu\",\"eurovision\",\"eus\",\"events\",\"exchange\",\"expert\",\"exposed\",\"express\",\"extraspace\",\"fage\",\"fail\",\"fairwinds\",\"faith\",\"family\",\"fan\",\"fans\",\"farm\",\"farmers\",\"fashion\",\"fast\",\"fedex\",\"feedback\",\"ferrari\",\"ferrero\",\"fi\",\"fidelity\",\"fido\",\"film\",\"final\",\"finance\",\"financial\",\"fire\",\"firestone\",\"firmdale\",\"fish\",\"fishing\",\"fit\",\"fitness\",\"fj\",\"flickr\",\"flights\",\"flir\",\"florist\",\"flowers\",\"fly\",\"fm\",\"fo\",\"foo\",\"food\",\"football\",\"ford\",\"forex\",\"forsale\",\"forum\",\"foundation\",\"fox\",\"fr\",\"free\",\"fresenius\",\"frl\",\"frogans\",\"frontier\",\"ftr\",\"fujitsu\",\"fun\",\"fund\",\"furniture\",\"futbol\",\"fyi\",\"ga\",\"gal\",\"gallery\",\"gallo\",\"gallup\",\"game\",\"games\",\"gap\",\"garden\",\"gay\",\"gb\",\"gbiz\",\"gd\",\"gdn\",\"ge\",\"gea\",\"gent\",\"genting\",\"george\",\"gf\",\"gg\",\"ggee\",\"gh\",\"gi\",\"gift\",\"gifts\",\"gives\",\"giving\",\"gl\",\"glass\",\"gle\",\"global\",\"globo\",\"gm\",\"gmail\",\"gmbh\",\"gmo\",\"gmx\",\"gn\",\"godaddy\",\"gold\",\"goldpoint\",\"golf\",\"goodyear\",\"goog\",\"google\",\"gop\",\"got\",\"gov\",\"gp\",\"gq\",\"gr\",\"grainger\",\"graphics\",\"gratis\",\"green\",\"gripe\",\"grocery\",\"group\",\"gs\",\"gt\",\"gu\",\"gucci\",\"guge\",\"guide\",\"guitars\",\"guru\",\"gw\",\"gy\",\"hair\",\"hamburg\",\"hangout\",\"haus\",\"hbo\",\"hdfc\",\"hdfcbank\",\"health\",\"healthcare\",\"help\",\"here\",\"hermes\",\"hiphop\",\"hisamitsu\",\"hitachi\",\"hiv\",\"hk\",\"hkt\",\"hm\",\"hn\",\"hockey\",\"holdings\",\"holiday\",\"homedepot\",\"homegoods\",\"homes\",\"homesense\",\"honda\",\"horse\",\"hospital\",\"host\",\"hosting\",\"hot\",\"hotel\",\"hotels\",\"hotmail\",\"house\",\"how\",\"hr\",\"hsbc\",\"ht\",\"hu\",\"hughes\",\"hyatt\",\"hyundai\",\"ibm\",\"icbc\",\"ice\",\"icu\",\"id\",\"ie\",\"ieee\",\"ifm\",\"ikano\",\"il\",\"im\",\"imamat\",\"imdb\",\"immo\",\"immobilien\",\"in\",\"inc\",\"industries\",\"infiniti\",\"info\",\"ing\",\"ink\",\"institute\",\"insurance\",\"insure\",\"int\",\"international\",\"intuit\",\"investments\",\"io\",\"ipiranga\",\"iq\",\"ir\",\"irish\",\"is\",\"ismaili\",\"ist\",\"istanbul\",\"it\",\"itau\",\"itv\",\"jaguar\",\"java\",\"jcb\",\"je\",\"jeep\",\"jetzt\",\"jewelry\",\"jio\",\"jll\",\"jmp\",\"jnj\",\"jo\",\"jobs\",\"joburg\",\"jot\",\"joy\",\"jp\",\"jpmorgan\",\"jprs\",\"juegos\",\"kaufen\",\"kddi\",\"ke\",\"kerryhotels\",\"kerryproperties\",\"kfh\",\"kg\",\"kh\",\"ki\",\"kia\",\"kids\",\"kim\",\"kindle\",\"kitchen\",\"kiwi\",\"km\",\"kn\",\"koeln\",\"komatsu\",\"kosher\",\"kp\",\"kpmg\",\"kpn\",\"kr\",\"krd\",\"kred\",\"kuokgroup\",\"kw\",\"ky\",\"kyoto\",\"kz\",\"la\",\"lacaixa\",\"lamborghini\",\"lamer\",\"land\",\"landrover\",\"lanxess\",\"lasalle\",\"lat\",\"latino\",\"latrobe\",\"law\",\"lawyer\",\"lb\",\"lc\",\"lds\",\"lease\",\"leclerc\",\"lefrak\",\"legal\",\"lego\",\"lexus\",\"lgbt\",\"li\",\"lidl\",\"life\",\"lifeinsurance\",\"lifestyle\",\"lighting\",\"like\",\"lilly\",\"limited\",\"limo\",\"lincoln\",\"link\",\"live\",\"living\",\"lk\",\"llc\",\"llp\",\"loan\",\"loans\",\"locker\",\"locus\",\"lol\",\"london\",\"lotte\",\"lotto\",\"love\",\"lpl\",\"lplfinancial\",\"lr\",\"ls\",\"lt\",\"ltd\",\"ltda\",\"lu\",\"lundbeck\",\"luxe\",\"luxury\",\"lv\",\"ly\",\"ma\",\"madrid\",\"maif\",\"maison\",\"makeup\",\"man\",\"management\",\"mango\",\"map\",\"market\",\"marketing\",\"markets\",\"marriott\",\"marshalls\",\"mattel\",\"mba\",\"mc\",\"mckinsey\",\"md\",\"me\",\"med\",\"media\",\"meet\",\"melbourne\",\"meme\",\"memorial\",\"men\",\"menu\",\"merck\",\"merckmsd\",\"mg\",\"mh\",\"miami\",\"microsoft\",\"mil\",\"mini\",\"mint\",\"mit\",\"mitsubishi\",\"mk\",\"ml\",\"mlb\",\"mls\",\"mma\",\"mn\",\"mo\",\"mobi\",\"mobile\",\"moda\",\"moe\",\"moi\",\"mom\",\"monash\",\"money\",\"monster\",\"mormon\",\"mortgage\",\"moscow\",\"moto\",\"motorcycles\",\"mov\",\"movie\",\"mp\",\"mq\",\"mr\",\"ms\",\"msd\",\"mt\",\"mtn\",\"mtr\",\"mu\",\"museum\",\"music\",\"mv\",\"mw\",\"mx\",\"my\",\"mz\",\"na\",\"nab\",\"nagoya\",\"name\",\"navy\",\"nba\",\"nc\",\"ne\",\"nec\",\"net\",\"netbank\",\"netflix\",\"network\",\"neustar\",\"new\",\"news\",\"next\",\"nextdirect\",\"nexus\",\"nf\",\"nfl\",\"ng\",\"ngo\",\"nhk\",\"ni\",\"nico\",\"nike\",\"nikon\",\"ninja\",\"nissan\",\"nissay\",\"nl\",\"no\",\"nokia\",\"norton\",\"now\",\"nowruz\",\"nowtv\",\"nr\",\"nra\",\"nrw\",\"ntt\",\"nu\",\"nyc\",\"nz\",\"obi\",\"observer\",\"office\",\"okinawa\",\"olayan\",\"olayangroup\",\"ollo\",\"om\",\"omega\",\"one\",\"ong\",\"onion\",\"onl\",\"online\",\"ooo\",\"open\",\"oracle\",\"orange\",\"org\",\"organic\",\"origins\",\"osaka\",\"otsuka\",\"ott\",\"ovh\",\"pa\",\"page\",\"panasonic\",\"paris\",\"pars\",\"partners\",\"parts\",\"party\",\"pay\",\"pccw\",\"pe\",\"pet\",\"pf\",\"pfizer\",\"ph\",\"pharmacy\",\"phd\",\"philips\",\"phone\",\"photo\",\"photography\",\"photos\",\"physio\",\"pics\",\"pictet\",\"pictures\",\"pid\",\"pin\",\"ping\",\"pink\",\"pioneer\",\"pizza\",\"pk\",\"pl\",\"place\",\"play\",\"playstation\",\"plumbing\",\"plus\",\"pm\",\"pn\",\"pnc\",\"pohl\",\"poker\",\"politie\",\"porn\",\"post\",\"pr\",\"praxi\",\"press\",\"prime\",\"pro\",\"prod\",\"productions\",\"prof\",\"progressive\",\"promo\",\"properties\",\"property\",\"protection\",\"pru\",\"prudential\",\"ps\",\"pt\",\"pub\",\"pw\",\"pwc\",\"py\",\"qa\",\"qpon\",\"quebec\",\"quest\",\"racing\",\"radio\",\"re\",\"read\",\"realestate\",\"realtor\",\"realty\",\"recipes\",\"red\",\"redumbrella\",\"rehab\",\"reise\",\"reisen\",\"reit\",\"reliance\",\"ren\",\"rent\",\"rentals\",\"repair\",\"report\",\"republican\",\"rest\",\"restaurant\",\"review\",\"reviews\",\"rexroth\",\"rich\",\"richardli\",\"ricoh\",\"ril\",\"rio\",\"rip\",\"ro\",\"rocks\",\"rodeo\",\"rogers\",\"room\",\"rs\",\"rsvp\",\"ru\",\"rugby\",\"ruhr\",\"run\",\"rw\",\"rwe\",\"ryukyu\",\"sa\",\"saarland\",\"safe\",\"safety\",\"sakura\",\"sale\",\"salon\",\"samsclub\",\"samsung\",\"sandvik\",\"sandvikcoromant\",\"sanofi\",\"sap\",\"sarl\",\"sas\",\"save\",\"saxo\",\"sb\",\"sbi\",\"sbs\",\"sc\",\"scb\",\"schaeffler\",\"schmidt\",\"scholarships\",\"school\",\"schule\",\"schwarz\",\"science\",\"scot\",\"sd\",\"se\",\"search\",\"seat\",\"secure\",\"security\",\"seek\",\"select\",\"sener\",\"services\",\"seven\",\"sew\",\"sex\",\"sexy\",\"sfr\",\"sg\",\"sh\",\"shangrila\",\"sharp\",\"shell\",\"shia\",\"shiksha\",\"shoes\",\"shop\",\"shopping\",\"shouji\",\"show\",\"si\",\"silk\",\"sina\",\"singles\",\"site\",\"sj\",\"sk\",\"ski\",\"skin\",\"sky\",\"skype\",\"sl\",\"sling\",\"sm\",\"smart\",\"smile\",\"sn\",\"sncf\",\"so\",\"soccer\",\"social\",\"softbank\",\"software\",\"sohu\",\"solar\",\"solutions\",\"song\",\"sony\",\"soy\",\"spa\",\"space\",\"sport\",\"spot\",\"sr\",\"srl\",\"ss\",\"st\",\"stada\",\"staples\",\"star\",\"statebank\",\"statefarm\",\"stc\",\"stcgroup\",\"stockholm\",\"storage\",\"store\",\"stream\",\"studio\",\"study\",\"style\",\"su\",\"sucks\",\"supplies\",\"supply\",\"support\",\"surf\",\"surgery\",\"suzuki\",\"sv\",\"swatch\",\"swiss\",\"sx\",\"sy\",\"sydney\",\"systems\",\"sz\",\"tab\",\"taipei\",\"talk\",\"taobao\",\"target\",\"tatamotors\",\"tatar\",\"tattoo\",\"tax\",\"taxi\",\"tc\",\"tci\",\"td\",\"tdk\",\"team\",\"tech\",\"technology\",\"tel\",\"temasek\",\"tennis\",\"teva\",\"tf\",\"tg\",\"th\",\"thd\",\"theater\",\"theatre\",\"tiaa\",\"tickets\",\"tienda\",\"tips\",\"tires\",\"tirol\",\"tj\",\"tjmaxx\",\"tjx\",\"tk\",\"tkmaxx\",\"tl\",\"tm\",\"tmall\",\"tn\",\"to\",\"today\",\"tokyo\",\"tools\",\"top\",\"toray\",\"toshiba\",\"total\",\"tours\",\"town\",\"toyota\",\"toys\",\"tr\",\"trade\",\"trading\",\"training\",\"travel\",\"travelers\",\"travelersinsurance\",\"trust\",\"trv\",\"tt\",\"tube\",\"tui\",\"tunes\",\"tushu\",\"tv\",\"tvs\",\"tw\",\"tz\",\"ua\",\"ubank\",\"ubs\",\"ug\",\"uk\",\"unicom\",\"university\",\"uno\",\"uol\",\"ups\",\"us\",\"uy\",\"uz\",\"va\",\"vacations\",\"vana\",\"vanguard\",\"vc\",\"ve\",\"vegas\",\"ventures\",\"verisign\",\"verm\\u00f6gensberater\",\"verm\\u00f6gensberatung\",\"versicherung\",\"vet\",\"vg\",\"vi\",\"viajes\",\"video\",\"vig\",\"viking\",\"villas\",\"vin\",\"vip\",\"virgin\",\"visa\",\"vision\",\"viva\",\"vivo\",\"vlaanderen\",\"vn\",\"vodka\",\"volvo\",\"vote\",\"voting\",\"voto\",\"voyage\",\"vu\",\"wales\",\"walmart\",\"walter\",\"wang\",\"wanggou\",\"watch\",\"watches\",\"weather\",\"weatherchannel\",\"web\",\"webcam\",\"weber\",\"website\",\"wed\",\"wedding\",\"weibo\",\"weir\",\"wf\",\"whoswho\",\"wien\",\"wiki\",\"williamhill\",\"win\",\"windows\",\"wine\",\"winners\",\"wme\",\"woodside\",\"work\",\"works\",\"world\",\"wow\",\"ws\",\"wtc\",\"wtf\",\"xbox\",\"xerox\",\"xin\",\"xxx\",\"xyz\",\"yachts\",\"yahoo\",\"yamaxun\",\"yandex\",\"ye\",\"yodobashi\",\"yoga\",\"yokohama\",\"you\",\"youtube\",\"yt\",\"yun\",\"zappos\",\"zara\",\"zero\",\"zip\",\"zm\",\"zone\",\"zuerich\",\"zw\",\"\\u03b5\\u03bb\",\"\\u03b5\\u03c5\",\"\\u0431\\u0433\",\"\\u0431\\u0435\\u043b\",\"\\u0434\\u0435\\u0442\\u0438\",\"\\u0435\\u044e\",\"\\u043a\\u0430\\u0442\\u043e\\u043b\\u0438\\u043a\",\"\\u043a\\u043e\\u043c\",\"\\u043c\\u043a\\u0434\",\"\\u043c\\u043e\\u043d\",\"\\u043c\\u043e\\u0441\\u043a\\u0432\\u0430\",\"\\u043e\\u043d\\u043b\\u0430\\u0439\\u043d\",\"\\u043e\\u0440\\u0433\",\"\\u0440\\u0443\\u0441\",\"\\u0440\\u0444\",\"\\u0441\\u0430\\u0439\\u0442\",\"\\u0441\\u0440\\u0431\",\"\\u0443\\u043a\\u0440\",\"\\u049b\\u0430\\u0437\",\"\\u0570\\u0561\\u0575\",\"\\u05d9\\u05e9\\u05e8\\u05d0\\u05dc\",\"\\u05e7\\u05d5\\u05dd\",\"\\u0627\\u0628\\u0648\\u0638\\u0628\\u064a\",\"\\u0627\\u0631\\u0627\\u0645\\u0643\\u0648\",\"\\u0627\\u0644\\u0627\\u0631\\u062f\\u0646\",\"\\u0627\\u0644\\u0628\\u062d\\u0631\\u064a\\u0646\",\"\\u0627\\u0644\\u062c\\u0632\\u0627\\u0626\\u0631\",\"\\u0627\\u0644\\u0633\\u0639\\u0648\\u062f\\u064a\\u0629\",\"\\u0627\\u0644\\u0633\\u0639\\u0648\\u062f\\u064a\\u0647\",\"\\u0627\\u0644\\u0633\\u0639\\u0648\\u062f\\u06cc\\u0629\",\"\\u0627\\u0644\\u0633\\u0639\\u0648\\u062f\\u06cc\\u06c3\",\"\\u0627\\u0644\\u0639\\u0644\\u064a\\u0627\\u0646\",\"\\u0627\\u0644\\u0645\\u063a\\u0631\\u0628\",\"\\u0627\\u0644\\u064a\\u0645\\u0646\",\"\\u0627\\u0645\\u0627\\u0631\\u0627\\u062a\",\"\\u0627\\u064a\\u0631\\u0627\\u0646\",\"\\u0627\\u06cc\\u0631\\u0627\\u0646\",\"\\u0628\\u0627\\u0631\\u062a\",\"\\u0628\\u0627\\u0632\\u0627\\u0631\",\"\\u0628\\u064a\\u062a\\u0643\",\"\\u0628\\u06be\\u0627\\u0631\\u062a\",\"\\u062a\\u0648\\u0646\\u0633\",\"\\u0633\\u0648\\u062f\\u0627\\u0646\",\"\\u0633\\u0648\\u0631\\u064a\\u0627\",\"\\u0633\\u0648\\u0631\\u064a\\u0629\",\"\\u0634\\u0628\\u0643\\u0629\",\"\\u0639\\u0631\\u0627\\u0642\",\"\\u0639\\u0631\\u0628\",\"\\u0639\\u0645\\u0627\\u0646\",\"\\u0641\\u0644\\u0633\\u0637\\u064a\\u0646\",\"\\u0642\\u0637\\u0631\",\"\\u0643\\u0627\\u062b\\u0648\\u0644\\u064a\\u0643\",\"\\u0643\\u0648\\u0645\",\"\\u0645\\u0635\\u0631\",\"\\u0645\\u0644\\u064a\\u0633\\u064a\\u0627\",\"\\u0645\\u0648\\u0631\\u064a\\u062a\\u0627\\u0646\\u064a\\u0627\",\"\\u0645\\u0648\\u0642\\u0639\",\"\\u0647\\u0645\\u0631\\u0627\\u0647\",\"\\u067e\\u0627\\u0643\\u0633\\u062a\\u0627\\u0646\",\"\\u067e\\u0627\\u06a9\\u0633\\u062a\\u0627\\u0646\",\"\\u0680\\u0627\\u0631\\u062a\",\"\\u0915\\u0949\\u092e\",\"\\u0928\\u0947\\u091f\",\"\\u092d\\u093e\\u0930\\u0924\",\"\\u092d\\u093e\\u0930\\u0924\\u092e\\u094d\",\"\\u092d\\u093e\\u0930\\u094b\\u0924\",\"\\u0938\\u0902\\u0917\\u0920\\u0928\",\"\\u09ac\\u09be\\u0982\\u09b2\\u09be\",\"\\u09ad\\u09be\\u09b0\\u09a4\",\"\\u09ad\\u09be\\u09f0\\u09a4\",\"\\u0a2d\\u0a3e\\u0a30\\u0a24\",\"\\u0aad\\u0abe\\u0ab0\\u0aa4\",\"\\u0b2d\\u0b3e\\u0b30\\u0b24\",\"\\u0b87\\u0ba8\\u0bcd\\u0ba4\\u0bbf\\u0baf\\u0bbe\",\"\\u0b87\\u0bb2\\u0b99\\u0bcd\\u0b95\\u0bc8\",\"\\u0b9a\\u0bbf\\u0b99\\u0bcd\\u0b95\\u0baa\\u0bcd\\u0baa\\u0bc2\\u0bb0\\u0bcd\",\"\\u0c2d\\u0c3e\\u0c30\\u0c24\\u0c4d\",\"\\u0cad\\u0cbe\\u0cb0\\u0ca4\",\"\\u0d2d\\u0d3e\\u0d30\\u0d24\\u0d02\",\"\\u0dbd\\u0d82\\u0d9a\\u0dcf\",\"\\u0e04\\u0e2d\\u0e21\",\"\\u0e44\\u0e17\\u0e22\",\"\\u0ea5\\u0eb2\\u0ea7\",\"\\u10d2\\u10d4\",\"\\u307f\\u3093\\u306a\",\"\\u30a2\\u30de\\u30be\\u30f3\",\"\\u30af\\u30e9\\u30a6\\u30c9\",\"\\u30b0\\u30fc\\u30b0\\u30eb\",\"\\u30b3\\u30e0\",\"\\u30b9\\u30c8\\u30a2\",\"\\u30bb\\u30fc\\u30eb\",\"\\u30d5\\u30a1\\u30c3\\u30b7\\u30e7\\u30f3\",\"\\u30dd\\u30a4\\u30f3\\u30c8\",\"\\u4e16\\u754c\",\"\\u4e2d\\u4fe1\",\"\\u4e2d\\u56fd\",\"\\u4e2d\\u570b\",\"\\u4e2d\\u6587\\u7f51\",\"\\u4e9a\\u9a6c\\u900a\",\"\\u4f01\\u4e1a\",\"\\u4f5b\\u5c71\",\"\\u4fe1\\u606f\",\"\\u5065\\u5eb7\",\"\\u516b\\u5366\",\"\\u516c\\u53f8\",\"\\u516c\\u76ca\",\"\\u53f0\\u6e7e\",\"\\u53f0\\u7063\",\"\\u5546\\u57ce\",\"\\u5546\\u5e97\",\"\\u5546\\u6807\",\"\\u5609\\u91cc\",\"\\u5609\\u91cc\\u5927\\u9152\\u5e97\",\"\\u5728\\u7ebf\",\"\\u5927\\u62ff\",\"\\u5929\\u4e3b\\u6559\",\"\\u5a31\\u4e50\",\"\\u5bb6\\u96fb\",\"\\u5e7f\\u4e1c\",\"\\u5fae\\u535a\",\"\\u6148\\u5584\",\"\\u6211\\u7231\\u4f60\",\"\\u624b\\u673a\",\"\\u62db\\u8058\",\"\\u653f\\u52a1\",\"\\u653f\\u5e9c\",\"\\u65b0\\u52a0\\u5761\",\"\\u65b0\\u95fb\",\"\\u65f6\\u5c1a\",\"\\u66f8\\u7c4d\",\"\\u673a\\u6784\",\"\\u6de1\\u9a6c\\u9521\",\"\\u6e38\\u620f\",\"\\u6fb3\\u9580\",\"\\u6fb3\\u95e8\",\"\\u70b9\\u770b\",\"\\u79fb\\u52a8\",\"\\u7ec4\\u7ec7\\u673a\\u6784\",\"\\u7f51\\u5740\",\"\\u7f51\\u5e97\",\"\\u7f51\\u7ad9\",\"\\u7f51\\u7edc\",\"\\u8054\\u901a\",\"\\u81fa\\u7063\",\"\\u8c37\\u6b4c\",\"\\u8d2d\\u7269\",\"\\u901a\\u8ca9\",\"\\u96c6\\u56e2\",\"\\u96fb\\u8a0a\\u76c8\\u79d1\",\"\\u98de\\u5229\\u6d66\",\"\\u98df\\u54c1\",\"\\u9910\\u5385\",\"\\u9999\\u683c\\u91cc\\u62c9\",\"\\u9999\\u6e2f\",\"\\ub2f7\\ub137\",\"\\ub2f7\\ucef4\",\"\\uc0bc\\uc131\",\"\\ud55c\\uad6d\"]','no');
INSERT INTO `wp_wfls_settings` VALUES ('public-suffix-list-etag','W/\"75423703f2285de79fe5ed20e600c896\"','no');
INSERT INTO `wp_wfls_settings` VALUES ('recaptcha-secret','','yes');
INSERT INTO `wp_wfls_settings` VALUES ('recaptcha-site-key','','yes');
INSERT INTO `wp_wfls_settings` VALUES ('recaptcha-test-mode','','yes');
INSERT INTO `wp_wfls_settings` VALUES ('recaptcha-threshold','0.5','yes');
INSERT INTO `wp_wfls_settings` VALUES ('remember-device','','yes');
INSERT INTO `wp_wfls_settings` VALUES ('remember-device-duration','2592000','yes');
INSERT INTO `wp_wfls_settings` VALUES ('require-2fa-grace-period-enabled','','yes');
INSERT INTO `wp_wfls_settings` VALUES ('require-2fa.administrator','','yes');
INSERT INTO `wp_wfls_settings` VALUES ('schema-version','4','yes');
INSERT INTO `wp_wfls_settings` VALUES ('shared-hash-secret','7b8dcb0e538251f56dcd1a423ebad5f7af71d3b326162c8d9b24f74cc8db3888','yes');
INSERT INTO `wp_wfls_settings` VALUES ('shared-symmetric-secret','ad79d5e6cd1af873f363f048e20b5ff2e2848ef888dccc382ba1841650251ce5','yes');
INSERT INTO `wp_wfls_settings` VALUES ('stack-ui-columns','1','yes');
INSERT INTO `wp_wfls_settings` VALUES ('use-ntp','1','yes');
INSERT INTO `wp_wfls_settings` VALUES ('user-count-query-state','','yes');
INSERT INTO `wp_wfls_settings` VALUES ('whitelisted','','yes');
INSERT INTO `wp_wfls_settings` VALUES ('xmlrpc-enabled','1','yes');
/*!40000 ALTER TABLE `wp_wfls_settings` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `wp_wfsecurityevents`
--

LOCK TABLES `wp_wfsecurityevents` WRITE;
/*!40000 ALTER TABLE `wp_wfsecurityevents` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_wfsecurityevents` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `wp_wfwaffailures`
--

LOCK TABLES `wp_wfwaffailures` WRITE;
/*!40000 ALTER TABLE `wp_wfwaffailures` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_wfwaffailures` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `wp_woocommerce_api_keys`
--

LOCK TABLES `wp_woocommerce_api_keys` WRITE;
/*!40000 ALTER TABLE `wp_woocommerce_api_keys` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_woocommerce_api_keys` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `wp_woocommerce_attribute_taxonomies`
--

LOCK TABLES `wp_woocommerce_attribute_taxonomies` WRITE;
/*!40000 ALTER TABLE `wp_woocommerce_attribute_taxonomies` DISABLE KEYS */;
INSERT INTO `wp_woocommerce_attribute_taxonomies` VALUES (1,'size','Size','select','menu_order',0);
INSERT INTO `wp_woocommerce_attribute_taxonomies` VALUES (2,'pack','Pack','select','menu_order',0);
/*!40000 ALTER TABLE `wp_woocommerce_attribute_taxonomies` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `wp_woocommerce_downloadable_product_permissions`
--

LOCK TABLES `wp_woocommerce_downloadable_product_permissions` WRITE;
/*!40000 ALTER TABLE `wp_woocommerce_downloadable_product_permissions` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_woocommerce_downloadable_product_permissions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `wp_woocommerce_log`
--

LOCK TABLES `wp_woocommerce_log` WRITE;
/*!40000 ALTER TABLE `wp_woocommerce_log` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_woocommerce_log` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `wp_woocommerce_order_itemmeta`
--

LOCK TABLES `wp_woocommerce_order_itemmeta` WRITE;
/*!40000 ALTER TABLE `wp_woocommerce_order_itemmeta` DISABLE KEYS */;
INSERT INTO `wp_woocommerce_order_itemmeta` VALUES (1,1,'_product_id','51');
INSERT INTO `wp_woocommerce_order_itemmeta` VALUES (2,1,'_variation_id','53');
INSERT INTO `wp_woocommerce_order_itemmeta` VALUES (3,1,'_qty','2');
INSERT INTO `wp_woocommerce_order_itemmeta` VALUES (4,1,'_tax_class','');
INSERT INTO `wp_woocommerce_order_itemmeta` VALUES (5,1,'_line_subtotal','2398');
INSERT INTO `wp_woocommerce_order_itemmeta` VALUES (6,1,'_line_subtotal_tax','0');
INSERT INTO `wp_woocommerce_order_itemmeta` VALUES (7,1,'_line_total','2157');
INSERT INTO `wp_woocommerce_order_itemmeta` VALUES (8,1,'_line_tax','0');
INSERT INTO `wp_woocommerce_order_itemmeta` VALUES (9,1,'_line_tax_data','a:2:{s:5:\"total\";a:0:{}s:8:\"subtotal\";a:0:{}}');
INSERT INTO `wp_woocommerce_order_itemmeta` VALUES (10,1,'pa_size','1-litre');
INSERT INTO `wp_woocommerce_order_itemmeta` VALUES (11,2,'_product_id','50');
INSERT INTO `wp_woocommerce_order_itemmeta` VALUES (12,2,'_variation_id','0');
INSERT INTO `wp_woocommerce_order_itemmeta` VALUES (13,2,'_qty','1');
INSERT INTO `wp_woocommerce_order_itemmeta` VALUES (14,2,'_tax_class','');
INSERT INTO `wp_woocommerce_order_itemmeta` VALUES (15,2,'_line_subtotal','749');
INSERT INTO `wp_woocommerce_order_itemmeta` VALUES (16,2,'_line_subtotal_tax','0');
INSERT INTO `wp_woocommerce_order_itemmeta` VALUES (17,2,'_line_total','675');
INSERT INTO `wp_woocommerce_order_itemmeta` VALUES (18,2,'_line_tax','0');
INSERT INTO `wp_woocommerce_order_itemmeta` VALUES (19,2,'_line_tax_data','a:2:{s:5:\"total\";a:0:{}s:8:\"subtotal\";a:0:{}}');
INSERT INTO `wp_woocommerce_order_itemmeta` VALUES (20,3,'method_id','flat_rate');
INSERT INTO `wp_woocommerce_order_itemmeta` VALUES (21,3,'instance_id','4');
INSERT INTO `wp_woocommerce_order_itemmeta` VALUES (22,3,'cost','200');
INSERT INTO `wp_woocommerce_order_itemmeta` VALUES (23,3,'total_tax','0');
INSERT INTO `wp_woocommerce_order_itemmeta` VALUES (24,3,'taxes','a:1:{s:5:\"total\";a:0:{}}');
INSERT INTO `wp_woocommerce_order_itemmeta` VALUES (25,3,'Items','Car Shampoo – Exterior - 1 Litre &times; 2, Glass Cleanser &times; 1');
INSERT INTO `wp_woocommerce_order_itemmeta` VALUES (26,4,'discount_amount','315');
INSERT INTO `wp_woocommerce_order_itemmeta` VALUES (27,4,'discount_amount_tax','0');
INSERT INTO `wp_woocommerce_order_itemmeta` VALUES (28,4,'coupon_info','[13,\"welcome10\",\"percent\",10]');
INSERT INTO `wp_woocommerce_order_itemmeta` VALUES (29,1,'_reduced_stock','2');
INSERT INTO `wp_woocommerce_order_itemmeta` VALUES (30,2,'_reduced_stock','1');
/*!40000 ALTER TABLE `wp_woocommerce_order_itemmeta` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `wp_woocommerce_order_items`
--

LOCK TABLES `wp_woocommerce_order_items` WRITE;
/*!40000 ALTER TABLE `wp_woocommerce_order_items` DISABLE KEYS */;
INSERT INTO `wp_woocommerce_order_items` VALUES (1,'Car Shampoo – Exterior - 1 Litre','line_item',104);
INSERT INTO `wp_woocommerce_order_items` VALUES (2,'Glass Cleanser','line_item',104);
INSERT INTO `wp_woocommerce_order_items` VALUES (3,'Lahore Delivery (1-3 working days)','shipping',104);
INSERT INTO `wp_woocommerce_order_items` VALUES (4,'welcome10','coupon',104);
/*!40000 ALTER TABLE `wp_woocommerce_order_items` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `wp_woocommerce_payment_tokenmeta`
--

LOCK TABLES `wp_woocommerce_payment_tokenmeta` WRITE;
/*!40000 ALTER TABLE `wp_woocommerce_payment_tokenmeta` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_woocommerce_payment_tokenmeta` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `wp_woocommerce_payment_tokens`
--

LOCK TABLES `wp_woocommerce_payment_tokens` WRITE;
/*!40000 ALTER TABLE `wp_woocommerce_payment_tokens` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_woocommerce_payment_tokens` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `wp_woocommerce_shipping_zone_locations`
--

LOCK TABLES `wp_woocommerce_shipping_zone_locations` WRITE;
/*!40000 ALTER TABLE `wp_woocommerce_shipping_zone_locations` DISABLE KEYS */;
INSERT INTO `wp_woocommerce_shipping_zone_locations` VALUES (1,2,'PK','country');
/*!40000 ALTER TABLE `wp_woocommerce_shipping_zone_locations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `wp_woocommerce_shipping_zone_methods`
--

LOCK TABLES `wp_woocommerce_shipping_zone_methods` WRITE;
/*!40000 ALTER TABLE `wp_woocommerce_shipping_zone_methods` DISABLE KEYS */;
INSERT INTO `wp_woocommerce_shipping_zone_methods` VALUES (2,4,'flat_rate',1,1);
INSERT INTO `wp_woocommerce_shipping_zone_methods` VALUES (2,5,'flat_rate',2,1);
INSERT INTO `wp_woocommerce_shipping_zone_methods` VALUES (2,6,'free_shipping',3,1);
/*!40000 ALTER TABLE `wp_woocommerce_shipping_zone_methods` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `wp_woocommerce_shipping_zones`
--

LOCK TABLES `wp_woocommerce_shipping_zones` WRITE;
/*!40000 ALTER TABLE `wp_woocommerce_shipping_zones` DISABLE KEYS */;
INSERT INTO `wp_woocommerce_shipping_zones` VALUES (2,'Pakistan',0);
/*!40000 ALTER TABLE `wp_woocommerce_shipping_zones` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `wp_woocommerce_tax_rate_locations`
--

LOCK TABLES `wp_woocommerce_tax_rate_locations` WRITE;
/*!40000 ALTER TABLE `wp_woocommerce_tax_rate_locations` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_woocommerce_tax_rate_locations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `wp_woocommerce_tax_rates`
--

LOCK TABLES `wp_woocommerce_tax_rates` WRITE;
/*!40000 ALTER TABLE `wp_woocommerce_tax_rates` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_woocommerce_tax_rates` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping routines for database 'shinedrive'
--
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed
