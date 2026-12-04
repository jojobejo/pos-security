-- ARSIP DOKUMEN DIGITAL: account copy + view + schema + grants in one import.
-- Target ONLY u676129830_karismaerp. Backup before importing.
-- Copies tb_user into NEW hrdga_users; preserves tb_user AND tb_users.
-- Stops if any destination table/view already exists. Password hashes are copied unchanged.
-- DDL is not transactional. Import entire file; do not continue manually after an error.
-- Manual import; no --force. Backup first. DDL implicitly commits.
USE `u676129830_karismaerp`;
DELIMITER $$
CREATE PROCEDURE digdocs_20261203_install()
BEGIN
DECLARE EXIT HANDLER FOR SQLEXCEPTION BEGIN ROLLBACK; RESIGNAL; END;
-- All prerequisite/conflict checks run BEFORE the first database change.
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='tb_user' AND TABLE_TYPE='BASE TABLE' AND ENGINE='InnoDB')<>1 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Source tb_user must exist as InnoDB base table'; END IF;
IF (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='tb_user' AND COLUMN_NAME='id' AND DATA_TYPE='int' AND COLUMN_TYPE NOT LIKE '%unsigned%' AND COLUMN_KEY='PRI')<>1 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Source tb_user.id must be signed INT primary key'; END IF;
IF (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='tb_user' AND COLUMN_NAME IN ('username','password','akses_lv','departemen','nama_user','kode_user'))<>6 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Source tb_user is missing application account fields'; END IF;
IF (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='tb_user' AND EXTRA LIKE '%GENERATED%')<>0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Generated account columns require manual copy mapping'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME IN ('hrdga_users','hrdga_user'))<>0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Destination account table/view exists; do not overwrite'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='hrdga_docsdig_documents')<>0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Archive table already exists; verify schema instead of overwrite'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='hrdga_docsdig_access')<>0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Archive table already exists; verify schema instead of overwrite'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='hrdga_docsdig_audit')<>0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Archive table already exists; verify schema instead of overwrite'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='hrdga_docsdig_reminder_reads')<>0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Archive table already exists; verify schema instead of overwrite'; END IF;
CREATE TABLE `hrdga_users` LIKE `tb_user`;
START TRANSACTION WITH CONSISTENT SNAPSHOT;
INSERT INTO `hrdga_users` SELECT * FROM `tb_user`;
COMMIT;
CREATE ALGORITHM=MERGE SQL SECURITY INVOKER VIEW `hrdga_user`
AS SELECT * FROM `hrdga_users`;
CREATE TABLE `hrdga_docsdig_documents` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `title` varchar(200) NOT NULL,
  `category` varchar(100) NOT NULL,
  `document_number` varchar(100) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `issued_on` date DEFAULT NULL,
  `expires_on` date DEFAULT NULL,
  `recurrence` enum('none','daily','weekly','monthly','yearly') NOT NULL DEFAULT 'none',
  `reminder_days` smallint(5) unsigned NOT NULL DEFAULT 30,
  `reminder_frequency` enum('daily','weekly','monthly') NOT NULL DEFAULT 'daily',
  `original_name` varchar(255) NOT NULL,
  `storage_name` char(64) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  `mime_type` varchar(100) NOT NULL,
  `version` int(10) unsigned NOT NULL DEFAULT 1,
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `storage_name` (`storage_name`),
  KEY `hrdga_docsdig_category` (`category`),
  KEY `hrdga_docsdig_expiry` (`expires_on`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
CREATE TABLE `hrdga_docsdig_access` (
  `username` varchar(16) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  `user_id` int(11) NOT NULL,
  PRIMARY KEY (`username`),
  UNIQUE KEY `user_id` (`user_id`),
  CONSTRAINT `hrdga_docsdig_access_user` FOREIGN KEY (`user_id`) REFERENCES `hrdga_users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
CREATE TABLE `hrdga_docsdig_audit` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `document_id` int(10) unsigned NOT NULL,
  `actor_id` int(11) NOT NULL,
  `action` varchar(24) NOT NULL,
  `previous_expiry` date DEFAULT NULL,
  `new_expiry` date DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `hrdga_docsdig_audit_document` (`document_id`,`action`,`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
CREATE TABLE `hrdga_docsdig_reminder_reads` (
  `document_id` int(10) unsigned NOT NULL,
  `user_id` int(11) NOT NULL,
  `occurrence` char(64) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  PRIMARY KEY (`document_id`,`user_id`),
  KEY `hrdga_docsdig_read_user` (`user_id`),
  CONSTRAINT `hrdga_docsdig_read_document` FOREIGN KEY (`document_id`) REFERENCES `hrdga_docsdig_documents` (`id`) ON DELETE CASCADE,
  CONSTRAINT `hrdga_docsdig_read_user` FOREIGN KEY (`user_id`) REFERENCES `hrdga_users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Manual import; no --force. Backup first. DDL implicitly commits.
-- Exact existing accounts only; no password or role changes. Review before execution.
START TRANSACTION;
INSERT INTO hrdga_docsdig_access (username,user_id)
SELECT u.username,u.id FROM hrdga_user u
WHERE BINARY u.username IN ('admin','HRD2','GA1') AND u.password<>''
AND (SELECT COUNT(*) FROM hrdga_user x WHERE BINARY x.username=BINARY u.username)=1
AND NOT EXISTS (SELECT 1 FROM hrdga_docsdig_access a WHERE a.user_id=u.id OR BINARY a.username=BINARY u.username);
COMMIT;
SELECT (SELECT COUNT(*) FROM tb_user) AS source_accounts,
       (SELECT COUNT(*) FROM hrdga_users) AS copied_accounts,
       (SELECT COUNT(*) FROM hrdga_user) AS compatibility_view_accounts;
SELECT u.id,u.username,CASE WHEN a.user_id=u.id THEN 'GRANTED' ELSE 'NOT_GRANTED' END AS archive_access
FROM hrdga_user u LEFT JOIN hrdga_docsdig_access a ON a.user_id=u.id AND BINARY a.username=BINARY u.username
WHERE BINARY u.username IN ('admin','HRD2','GA1');

END$$
CALL digdocs_20261203_install()$$
DROP PROCEDURE digdocs_20261203_install$$
DELIMITER ;
