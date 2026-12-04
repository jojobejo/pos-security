-- Manual import; no --force. Backup first. DDL implicitly commits.
USE `u676129830_karismaerp`;
-- Exact existing accounts only; no password or role changes. Review before execution.
START TRANSACTION;
INSERT INTO hrdga_docsdig_access (username,user_id)
SELECT u.username,u.id FROM hrdga_user u
WHERE BINARY u.username IN ('admin','HRD2','GA1') AND u.password<>''
AND (SELECT COUNT(*) FROM hrdga_user x WHERE BINARY x.username=BINARY u.username)=1
AND NOT EXISTS (SELECT 1 FROM hrdga_docsdig_access a WHERE a.user_id=u.id OR BINARY a.username=BINARY u.username);
COMMIT;
SELECT u.id,u.username,CASE WHEN a.user_id=u.id THEN 'GRANTED' ELSE 'NOT_GRANTED' END AS archive_access
FROM hrdga_user u LEFT JOIN hrdga_docsdig_access a ON a.user_id=u.id AND BINARY a.username=BINARY u.username
WHERE BINARY u.username IN ('admin','HRD2','GA1');
