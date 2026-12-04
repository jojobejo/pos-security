-- Manual import; no --force. Backup first. DDL implicitly commits.
USE `u676129830_karismaerp`;
DELIMITER $$
CREATE PROCEDURE digdocs_20261203_rollback()
BEGIN
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='hrdga_docsdig_documents' AND TABLE_TYPE='BASE TABLE')<>1 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Expected archive table missing; inspect partial migration'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='rb_digdocs_20261203_documents')<>0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Rollback archive name occupied'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='hrdga_docsdig_access' AND TABLE_TYPE='BASE TABLE')<>1 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Expected archive table missing; inspect partial migration'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='rb_digdocs_20261203_access')<>0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Rollback archive name occupied'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='hrdga_docsdig_audit' AND TABLE_TYPE='BASE TABLE')<>1 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Expected archive table missing; inspect partial migration'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='rb_digdocs_20261203_audit')<>0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Rollback archive name occupied'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='hrdga_docsdig_reminder_reads' AND TABLE_TYPE='BASE TABLE')<>1 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Expected archive table missing; inspect partial migration'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='rb_digdocs_20261203_reminder_reads')<>0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Rollback archive name occupied'; END IF;
RENAME TABLE
`hrdga_docsdig_documents` TO `rb_digdocs_20261203_documents`,
`hrdga_docsdig_access` TO `rb_digdocs_20261203_access`,
`hrdga_docsdig_audit` TO `rb_digdocs_20261203_audit`,
`hrdga_docsdig_reminder_reads` TO `rb_digdocs_20261203_reminder_reads`;

END$$
CALL digdocs_20261203_rollback()$$
DROP PROCEDURE digdocs_20261203_rollback$$
DELIMITER ;
