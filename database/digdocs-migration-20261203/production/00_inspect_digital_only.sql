-- Read-only inspection before deciding whether migration is needed.
USE `u676129830_karismaerp`;
SELECT TABLE_NAME,TABLE_TYPE,ENGINE FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME IN ('tb_user','tb_users','hrdga_user','hrdga_users','hrdga_docsdig_documents','hrdga_docsdig_access','hrdga_docsdig_audit','hrdga_docsdig_reminder_reads');
