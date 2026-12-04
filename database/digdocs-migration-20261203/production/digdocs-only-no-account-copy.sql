-- DIGITAL DOCUMENTATION ONLY. Target production, no account copy/reset.
-- Do NOT use digdocs-production-install.sql for a digital-only deployment.
-- Backup before import. Source account/operational data is read-only.
USE `u676129830_karismaerp`;
DELIMITER $$
CREATE PROCEDURE digdocs_20261203_only_install()
BEGIN
DECLARE account_table VARCHAR(64);
DECLARE EXIT HANDLER FOR SQLEXCEPTION BEGIN ROLLBACK; RESIGNAL; END;
-- Prefer the existing account table used by this application.
IF EXISTS(SELECT 1 FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='hrdga_user' AND TABLE_TYPE='BASE TABLE') THEN
    SET account_table='hrdga_user';
ELSEIF EXISTS(SELECT 1 FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='hrdga_users' AND TABLE_TYPE='BASE TABLE') THEN
    SET account_table='hrdga_users';
ELSEIF EXISTS(SELECT 1 FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='tb_user' AND TABLE_TYPE='BASE TABLE') THEN
    SET account_table='tb_user';
ELSE
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='No existing POS account table found; no accounts will be created';
END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME=account_table AND ENGINE='InnoDB')<>1 THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Existing account table must use InnoDB; no conversion performed';
END IF;
IF (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME=account_table AND COLUMN_NAME='id' AND DATA_TYPE='int' AND COLUMN_TYPE NOT LIKE '%unsigned%' AND COLUMN_KEY='PRI')<>1 THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Existing account id must be signed INT primary key';
END IF;
IF (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME=account_table AND COLUMN_NAME IN ('username','password','akses_lv','departemen','nama_user','kode_user'))<>6 THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Existing POS account fields are incompatible; no account changes performed';
END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='hrdga_docsdig_documents')<>0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Archive tables already exist; inspect before importing'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='hrdga_docsdig_access')<>0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Archive tables already exist; inspect before importing'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='hrdga_docsdig_audit')<>0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Archive tables already exist; inspect before importing'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='hrdga_docsdig_reminder_reads')<>0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Archive tables already exist; inspect before importing'; END IF;

-- Check an existing compatibility view before making any changes.
IF EXISTS(SELECT 1 FROM information_schema.VIEWS WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='hrdga_user') THEN
    SET @digdocs_mismatch=0;
    SET @digdocs_ddl=CONCAT('SELECT COUNT(*) INTO @digdocs_mismatch FROM hrdga_user v LEFT JOIN `',account_table,'` a ON a.id=v.id AND BINARY a.username=BINARY v.username AND BINARY a.password=BINARY v.password WHERE a.id IS NULL');
    PREPARE digdocs_stmt FROM @digdocs_ddl; EXECUTE digdocs_stmt; DEALLOCATE PREPARE digdocs_stmt;
    IF @digdocs_mismatch<>0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Existing account view differs; reconcile manually without data changes'; END IF;
END IF;
-- Only a read/write alias is created if absent: no account rows are copied.
IF NOT EXISTS(SELECT 1 FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='hrdga_user') THEN
    SET @digdocs_ddl=CONCAT('CREATE ALGORITHM=MERGE SQL SECURITY INVOKER VIEW hrdga_user AS SELECT * FROM `',account_table,'`');
    PREPARE digdocs_stmt FROM @digdocs_ddl; EXECUTE digdocs_stmt; DEALLOCATE PREPARE digdocs_stmt;
END IF;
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
SET @digdocs_ddl=REPLACE('CREATE TABLE `hrdga_docsdig_access` (
  `username` varchar(16) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  `user_id` int(11) NOT NULL,
  PRIMARY KEY (`username`),
  UNIQUE KEY `user_id` (`user_id`),
  CONSTRAINT `hrdga_docsdig_access_user` FOREIGN KEY (`user_id`) REFERENCES `__ACCOUNT__` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci','__ACCOUNT__',account_table);
PREPARE digdocs_stmt FROM @digdocs_ddl; EXECUTE digdocs_stmt; DEALLOCATE PREPARE digdocs_stmt;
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
SET @digdocs_ddl=REPLACE('CREATE TABLE `hrdga_docsdig_reminder_reads` (
  `document_id` int(10) unsigned NOT NULL,
  `user_id` int(11) NOT NULL,
  `occurrence` char(64) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  PRIMARY KEY (`document_id`,`user_id`),
  KEY `hrdga_docsdig_read_user` (`user_id`),
  CONSTRAINT `hrdga_docsdig_read_document` FOREIGN KEY (`document_id`) REFERENCES `hrdga_docsdig_documents` (`id`) ON DELETE CASCADE,
  CONSTRAINT `hrdga_docsdig_read_user` FOREIGN KEY (`user_id`) REFERENCES `__ACCOUNT__` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci','__ACCOUNT__',account_table);
PREPARE digdocs_stmt FROM @digdocs_ddl; EXECUTE digdocs_stmt; DEALLOCATE PREPARE digdocs_stmt;

START TRANSACTION;
-- Write grants only to the new DIGITAL ARCHIVE access table.
INSERT INTO hrdga_docsdig_access(username,user_id)
SELECT u.username,u.id FROM hrdga_user u
WHERE BINARY u.username IN ('admin','HRD2','GA1') AND u.password<>''
AND (SELECT COUNT(*) FROM hrdga_user x WHERE BINARY x.username=BINARY u.username)=1;
COMMIT;
SELECT account_table AS existing_account_table, 'No account or operational data copied/changed' AS scope;
SELECT desired.username,a.user_id,
CASE WHEN a.user_id IS NOT NULL THEN 'GRANTED' ELSE 'NOT_GRANTED: account missing/duplicate/empty password' END AS archive_access
FROM (SELECT 'admin' AS username UNION ALL SELECT 'HRD2' UNION ALL SELECT 'GA1') desired
LEFT JOIN hrdga_docsdig_access a ON BINARY a.username=BINARY desired.username;
END$$
CALL digdocs_20261203_only_install()$$
DROP PROCEDURE digdocs_20261203_only_install$$
DELIMITER ;
