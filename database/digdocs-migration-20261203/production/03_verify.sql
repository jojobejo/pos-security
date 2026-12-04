-- Manual import; no --force. Backup first. DDL implicitly commits.
USE `u676129830_karismaerp`;
SELECT TABLE_NAME,TABLE_TYPE,ENGINE FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME LIKE 'hrdga_docsdig%';
SELECT 'hrdga_docsdig_documents' AS table_name,COUNT(*) AS rows_count FROM `hrdga_docsdig_documents`;
SHOW CREATE TABLE `hrdga_docsdig_documents`;
SELECT 'hrdga_docsdig_access' AS table_name,COUNT(*) AS rows_count FROM `hrdga_docsdig_access`;
SHOW CREATE TABLE `hrdga_docsdig_access`;
SELECT 'hrdga_docsdig_audit' AS table_name,COUNT(*) AS rows_count FROM `hrdga_docsdig_audit`;
SHOW CREATE TABLE `hrdga_docsdig_audit`;
SELECT 'hrdga_docsdig_reminder_reads' AS table_name,COUNT(*) AS rows_count FROM `hrdga_docsdig_reminder_reads`;
SHOW CREATE TABLE `hrdga_docsdig_reminder_reads`;
SELECT a.username,a.user_id,u.username AS actual_account FROM hrdga_docsdig_access a LEFT JOIN hrdga_user u ON u.id=a.user_id;
