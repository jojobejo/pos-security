-- READ-ONLY AUDIT. No USE/DATABASE() dependency; every target schema is explicit.
-- No account tables are audit candidates. No DROP/ALTER/INSERT/UPDATE/DELETE is executed.
-- Empty results NEVER prove that application code/cron does not use a table.
SELECT 'u676129830_karismaerp' AS audited_schema,DATABASE() AS connection_default_schema,
 CURRENT_USER() AS metadata_reader,VERSION() AS server_version,UTC_TIMESTAMP() AS audit_utc;
-- This result must show SCHEMA_VISIBLE. Otherwise stop: missing privileges/schema.
SELECT 'SCHEMA_VISIBILITY' AS check_name,
 CASE WHEN COUNT(*)=1 THEN 'SCHEMA_VISIBLE' ELSE 'NOT_VISIBLE_OR_MISSING: STOP' END AS result
 FROM information_schema.SCHEMATA WHERE SCHEMA_NAME='u676129830_karismaerp';
-- 1. Old/replacement existence. Row counts below are estimates only.
SELECT p.old_name,p.new_name,
CASE WHEN s.TABLE_NAME IS NULL THEN 'OLD_NOT_VISIBLE_OR_MISSING' ELSE 'OLD_EXISTS' END AS old_status,
CASE WHEN t.TABLE_NAME IS NULL THEN 'REPLACEMENT_NOT_VISIBLE_OR_MISSING' ELSE 'REPLACEMENT_EXISTS' END AS replacement_status,
s.TABLE_TYPE AS old_type,s.ENGINE AS old_engine,s.TABLE_ROWS AS approximate_old_rows,t.TABLE_ROWS AS approximate_new_rows
FROM (
SELECT 'tb_checklist_kendaraan' AS old_name,'hrdga_checklist_kendaraan' AS new_name
UNION ALL
SELECT 'tb_checklist_kendaraan_detail' AS old_name,'hrdga_checklist_kendaraan_detail' AS new_name
UNION ALL
SELECT 'tb_checkup_mekanik' AS old_name,'hrdga_checkup_mekanik' AS new_name
UNION ALL
SELECT 'tb_checkup_mekanik_detail' AS old_name,'hrdga_checkup_mekanik_detail' AS new_name
UNION ALL
SELECT 'tb_checkup_mekanik_kategori' AS old_name,'hrdga_checkup_mekanik_kategori' AS new_name
UNION ALL
SELECT 'tb_checkup_mekanik_kategori_detail' AS old_name,'hrdga_checkup_mekanik_kategori_detail' AS new_name
UNION ALL
SELECT 'tb_checkup_mekanik_kategori_foto' AS old_name,'hrdga_checkup_mekanik_kategori_foto' AS new_name
UNION ALL
SELECT 'tb_det_tracking_driver' AS old_name,'hrdga_det_tracking_driver' AS new_name
UNION ALL
SELECT 'tb_expedisi' AS old_name,'hrdga_expedisi' AS new_name
UNION ALL
SELECT 'tb_expedisi_penerimaan_riwayat' AS old_name,'hrdga_expedisi_penerimaan_riwayat' AS new_name
UNION ALL
SELECT 'tb_gbrupload_cheklist' AS old_name,'hrdga_gbrupload_cheklist' AS new_name
UNION ALL
SELECT 'tb_issue' AS old_name,'hrdga_issue' AS new_name
UNION ALL
SELECT 'tb_karyawan_keluarmasuk' AS old_name,'hrdga_karyawan_keluarmasuk' AS new_name
UNION ALL
SELECT 'tb_lap_distribusi' AS old_name,'hrdga_lap_distribusi' AS new_name
UNION ALL
SELECT 'tb_op_driver' AS old_name,'hrdga_op_driver' AS new_name
UNION ALL
SELECT 'tb_op_helper' AS old_name,'hrdga_op_helper' AS new_name
UNION ALL
SELECT 'tb_op_plat' AS old_name,'hrdga_op_plat' AS new_name
UNION ALL
SELECT 'tb_order_tracking_driver' AS old_name,'hrdga_order_tracking_driver' AS new_name
UNION ALL
SELECT 'tb_service_truk' AS old_name,'hrdga_service_truk' AS new_name
UNION ALL
SELECT 'tb_tamu' AS old_name,'hrdga_tamu' AS new_name
UNION ALL
SELECT 'tb_tamu_lby' AS old_name,'hrdga_tamu_lby' AS new_name
UNION ALL
SELECT 'tb_terima_paket' AS old_name,'hrdga_terima_paket' AS new_name
UNION ALL
SELECT 'tb_tmp_lap_distribusi' AS old_name,'hrdga_tmp_lap_distribusi' AS new_name
) p LEFT JOIN information_schema.TABLES s ON s.TABLE_SCHEMA='u676129830_karismaerp' AND s.TABLE_NAME=p.old_name
LEFT JOIN information_schema.TABLES t ON t.TABLE_SCHEMA='u676129830_karismaerp' AND t.TABLE_NAME=p.new_name ORDER BY p.old_name;
-- 2. Incoming foreign keys, including all accessible schemas.
SELECT p.old_name,k.TABLE_SCHEMA AS consumer_schema,k.TABLE_NAME AS consumer_table,k.CONSTRAINT_NAME,k.COLUMN_NAME,k.REFERENCED_TABLE_SCHEMA,k.REFERENCED_TABLE_NAME,k.REFERENCED_COLUMN_NAME
FROM (
SELECT 'tb_checklist_kendaraan' AS old_name,'hrdga_checklist_kendaraan' AS new_name
UNION ALL
SELECT 'tb_checklist_kendaraan_detail' AS old_name,'hrdga_checklist_kendaraan_detail' AS new_name
UNION ALL
SELECT 'tb_checkup_mekanik' AS old_name,'hrdga_checkup_mekanik' AS new_name
UNION ALL
SELECT 'tb_checkup_mekanik_detail' AS old_name,'hrdga_checkup_mekanik_detail' AS new_name
UNION ALL
SELECT 'tb_checkup_mekanik_kategori' AS old_name,'hrdga_checkup_mekanik_kategori' AS new_name
UNION ALL
SELECT 'tb_checkup_mekanik_kategori_detail' AS old_name,'hrdga_checkup_mekanik_kategori_detail' AS new_name
UNION ALL
SELECT 'tb_checkup_mekanik_kategori_foto' AS old_name,'hrdga_checkup_mekanik_kategori_foto' AS new_name
UNION ALL
SELECT 'tb_det_tracking_driver' AS old_name,'hrdga_det_tracking_driver' AS new_name
UNION ALL
SELECT 'tb_expedisi' AS old_name,'hrdga_expedisi' AS new_name
UNION ALL
SELECT 'tb_expedisi_penerimaan_riwayat' AS old_name,'hrdga_expedisi_penerimaan_riwayat' AS new_name
UNION ALL
SELECT 'tb_gbrupload_cheklist' AS old_name,'hrdga_gbrupload_cheklist' AS new_name
UNION ALL
SELECT 'tb_issue' AS old_name,'hrdga_issue' AS new_name
UNION ALL
SELECT 'tb_karyawan_keluarmasuk' AS old_name,'hrdga_karyawan_keluarmasuk' AS new_name
UNION ALL
SELECT 'tb_lap_distribusi' AS old_name,'hrdga_lap_distribusi' AS new_name
UNION ALL
SELECT 'tb_op_driver' AS old_name,'hrdga_op_driver' AS new_name
UNION ALL
SELECT 'tb_op_helper' AS old_name,'hrdga_op_helper' AS new_name
UNION ALL
SELECT 'tb_op_plat' AS old_name,'hrdga_op_plat' AS new_name
UNION ALL
SELECT 'tb_order_tracking_driver' AS old_name,'hrdga_order_tracking_driver' AS new_name
UNION ALL
SELECT 'tb_service_truk' AS old_name,'hrdga_service_truk' AS new_name
UNION ALL
SELECT 'tb_tamu' AS old_name,'hrdga_tamu' AS new_name
UNION ALL
SELECT 'tb_tamu_lby' AS old_name,'hrdga_tamu_lby' AS new_name
UNION ALL
SELECT 'tb_terima_paket' AS old_name,'hrdga_terima_paket' AS new_name
UNION ALL
SELECT 'tb_tmp_lap_distribusi' AS old_name,'hrdga_tmp_lap_distribusi' AS new_name
) p JOIN information_schema.KEY_COLUMN_USAGE k ON k.REFERENCED_TABLE_SCHEMA='u676129830_karismaerp' AND k.REFERENCED_TABLE_NAME=p.old_name ORDER BY p.old_name,k.TABLE_SCHEMA,k.TABLE_NAME,k.ORDINAL_POSITION;
-- 3. Outgoing foreign keys from candidate tables.
SELECT p.old_name,k.CONSTRAINT_NAME,k.COLUMN_NAME,k.REFERENCED_TABLE_SCHEMA,k.REFERENCED_TABLE_NAME,k.REFERENCED_COLUMN_NAME
FROM (
SELECT 'tb_checklist_kendaraan' AS old_name,'hrdga_checklist_kendaraan' AS new_name
UNION ALL
SELECT 'tb_checklist_kendaraan_detail' AS old_name,'hrdga_checklist_kendaraan_detail' AS new_name
UNION ALL
SELECT 'tb_checkup_mekanik' AS old_name,'hrdga_checkup_mekanik' AS new_name
UNION ALL
SELECT 'tb_checkup_mekanik_detail' AS old_name,'hrdga_checkup_mekanik_detail' AS new_name
UNION ALL
SELECT 'tb_checkup_mekanik_kategori' AS old_name,'hrdga_checkup_mekanik_kategori' AS new_name
UNION ALL
SELECT 'tb_checkup_mekanik_kategori_detail' AS old_name,'hrdga_checkup_mekanik_kategori_detail' AS new_name
UNION ALL
SELECT 'tb_checkup_mekanik_kategori_foto' AS old_name,'hrdga_checkup_mekanik_kategori_foto' AS new_name
UNION ALL
SELECT 'tb_det_tracking_driver' AS old_name,'hrdga_det_tracking_driver' AS new_name
UNION ALL
SELECT 'tb_expedisi' AS old_name,'hrdga_expedisi' AS new_name
UNION ALL
SELECT 'tb_expedisi_penerimaan_riwayat' AS old_name,'hrdga_expedisi_penerimaan_riwayat' AS new_name
UNION ALL
SELECT 'tb_gbrupload_cheklist' AS old_name,'hrdga_gbrupload_cheklist' AS new_name
UNION ALL
SELECT 'tb_issue' AS old_name,'hrdga_issue' AS new_name
UNION ALL
SELECT 'tb_karyawan_keluarmasuk' AS old_name,'hrdga_karyawan_keluarmasuk' AS new_name
UNION ALL
SELECT 'tb_lap_distribusi' AS old_name,'hrdga_lap_distribusi' AS new_name
UNION ALL
SELECT 'tb_op_driver' AS old_name,'hrdga_op_driver' AS new_name
UNION ALL
SELECT 'tb_op_helper' AS old_name,'hrdga_op_helper' AS new_name
UNION ALL
SELECT 'tb_op_plat' AS old_name,'hrdga_op_plat' AS new_name
UNION ALL
SELECT 'tb_order_tracking_driver' AS old_name,'hrdga_order_tracking_driver' AS new_name
UNION ALL
SELECT 'tb_service_truk' AS old_name,'hrdga_service_truk' AS new_name
UNION ALL
SELECT 'tb_tamu' AS old_name,'hrdga_tamu' AS new_name
UNION ALL
SELECT 'tb_tamu_lby' AS old_name,'hrdga_tamu_lby' AS new_name
UNION ALL
SELECT 'tb_terima_paket' AS old_name,'hrdga_terima_paket' AS new_name
UNION ALL
SELECT 'tb_tmp_lap_distribusi' AS old_name,'hrdga_tmp_lap_distribusi' AS new_name
) p JOIN information_schema.KEY_COLUMN_USAGE k ON k.TABLE_SCHEMA='u676129830_karismaerp' AND k.TABLE_NAME=p.old_name AND k.REFERENCED_TABLE_NAME IS NOT NULL ORDER BY p.old_name,k.CONSTRAINT_NAME,k.ORDINAL_POSITION;
-- 4. View text references. Cross-schema name matches need manual qualification review.
SELECT p.old_name,v.TABLE_SCHEMA AS consumer_schema,v.TABLE_NAME AS consumer_view,
CASE WHEN v.TABLE_SCHEMA='u676129830_karismaerp' THEN 'TARGET_SCHEMA_TEXT_REFERENCE' ELSE 'POSSIBLE_CROSS_SCHEMA_REFERENCE: REVIEW' END AS finding
FROM (
SELECT 'tb_checklist_kendaraan' AS old_name,'hrdga_checklist_kendaraan' AS new_name
UNION ALL
SELECT 'tb_checklist_kendaraan_detail' AS old_name,'hrdga_checklist_kendaraan_detail' AS new_name
UNION ALL
SELECT 'tb_checkup_mekanik' AS old_name,'hrdga_checkup_mekanik' AS new_name
UNION ALL
SELECT 'tb_checkup_mekanik_detail' AS old_name,'hrdga_checkup_mekanik_detail' AS new_name
UNION ALL
SELECT 'tb_checkup_mekanik_kategori' AS old_name,'hrdga_checkup_mekanik_kategori' AS new_name
UNION ALL
SELECT 'tb_checkup_mekanik_kategori_detail' AS old_name,'hrdga_checkup_mekanik_kategori_detail' AS new_name
UNION ALL
SELECT 'tb_checkup_mekanik_kategori_foto' AS old_name,'hrdga_checkup_mekanik_kategori_foto' AS new_name
UNION ALL
SELECT 'tb_det_tracking_driver' AS old_name,'hrdga_det_tracking_driver' AS new_name
UNION ALL
SELECT 'tb_expedisi' AS old_name,'hrdga_expedisi' AS new_name
UNION ALL
SELECT 'tb_expedisi_penerimaan_riwayat' AS old_name,'hrdga_expedisi_penerimaan_riwayat' AS new_name
UNION ALL
SELECT 'tb_gbrupload_cheklist' AS old_name,'hrdga_gbrupload_cheklist' AS new_name
UNION ALL
SELECT 'tb_issue' AS old_name,'hrdga_issue' AS new_name
UNION ALL
SELECT 'tb_karyawan_keluarmasuk' AS old_name,'hrdga_karyawan_keluarmasuk' AS new_name
UNION ALL
SELECT 'tb_lap_distribusi' AS old_name,'hrdga_lap_distribusi' AS new_name
UNION ALL
SELECT 'tb_op_driver' AS old_name,'hrdga_op_driver' AS new_name
UNION ALL
SELECT 'tb_op_helper' AS old_name,'hrdga_op_helper' AS new_name
UNION ALL
SELECT 'tb_op_plat' AS old_name,'hrdga_op_plat' AS new_name
UNION ALL
SELECT 'tb_order_tracking_driver' AS old_name,'hrdga_order_tracking_driver' AS new_name
UNION ALL
SELECT 'tb_service_truk' AS old_name,'hrdga_service_truk' AS new_name
UNION ALL
SELECT 'tb_tamu' AS old_name,'hrdga_tamu' AS new_name
UNION ALL
SELECT 'tb_tamu_lby' AS old_name,'hrdga_tamu_lby' AS new_name
UNION ALL
SELECT 'tb_terima_paket' AS old_name,'hrdga_terima_paket' AS new_name
UNION ALL
SELECT 'tb_tmp_lap_distribusi' AS old_name,'hrdga_tmp_lap_distribusi' AS new_name
) p JOIN information_schema.VIEWS v ON LOWER(v.VIEW_DEFINITION) REGEXP CONCAT('(^|[^[:alnum:]_])',p.old_name,'([^[:alnum:]_]|$)') ORDER BY p.old_name,v.TABLE_SCHEMA,v.TABLE_NAME;
-- 5. Triggers attached to candidates or referring to their names.
SELECT p.old_name,t.TRIGGER_SCHEMA AS consumer_schema,t.TRIGGER_NAME,t.EVENT_OBJECT_SCHEMA,t.EVENT_OBJECT_TABLE,t.ACTION_TIMING,t.EVENT_MANIPULATION,
CASE WHEN t.EVENT_OBJECT_SCHEMA='u676129830_karismaerp' AND t.EVENT_OBJECT_TABLE=p.old_name THEN 'ATTACHED_TO_OLD_TABLE' ELSE 'TEXT_REFERENCE: CHECK SCHEMA' END AS finding
FROM (
SELECT 'tb_checklist_kendaraan' AS old_name,'hrdga_checklist_kendaraan' AS new_name
UNION ALL
SELECT 'tb_checklist_kendaraan_detail' AS old_name,'hrdga_checklist_kendaraan_detail' AS new_name
UNION ALL
SELECT 'tb_checkup_mekanik' AS old_name,'hrdga_checkup_mekanik' AS new_name
UNION ALL
SELECT 'tb_checkup_mekanik_detail' AS old_name,'hrdga_checkup_mekanik_detail' AS new_name
UNION ALL
SELECT 'tb_checkup_mekanik_kategori' AS old_name,'hrdga_checkup_mekanik_kategori' AS new_name
UNION ALL
SELECT 'tb_checkup_mekanik_kategori_detail' AS old_name,'hrdga_checkup_mekanik_kategori_detail' AS new_name
UNION ALL
SELECT 'tb_checkup_mekanik_kategori_foto' AS old_name,'hrdga_checkup_mekanik_kategori_foto' AS new_name
UNION ALL
SELECT 'tb_det_tracking_driver' AS old_name,'hrdga_det_tracking_driver' AS new_name
UNION ALL
SELECT 'tb_expedisi' AS old_name,'hrdga_expedisi' AS new_name
UNION ALL
SELECT 'tb_expedisi_penerimaan_riwayat' AS old_name,'hrdga_expedisi_penerimaan_riwayat' AS new_name
UNION ALL
SELECT 'tb_gbrupload_cheklist' AS old_name,'hrdga_gbrupload_cheklist' AS new_name
UNION ALL
SELECT 'tb_issue' AS old_name,'hrdga_issue' AS new_name
UNION ALL
SELECT 'tb_karyawan_keluarmasuk' AS old_name,'hrdga_karyawan_keluarmasuk' AS new_name
UNION ALL
SELECT 'tb_lap_distribusi' AS old_name,'hrdga_lap_distribusi' AS new_name
UNION ALL
SELECT 'tb_op_driver' AS old_name,'hrdga_op_driver' AS new_name
UNION ALL
SELECT 'tb_op_helper' AS old_name,'hrdga_op_helper' AS new_name
UNION ALL
SELECT 'tb_op_plat' AS old_name,'hrdga_op_plat' AS new_name
UNION ALL
SELECT 'tb_order_tracking_driver' AS old_name,'hrdga_order_tracking_driver' AS new_name
UNION ALL
SELECT 'tb_service_truk' AS old_name,'hrdga_service_truk' AS new_name
UNION ALL
SELECT 'tb_tamu' AS old_name,'hrdga_tamu' AS new_name
UNION ALL
SELECT 'tb_tamu_lby' AS old_name,'hrdga_tamu_lby' AS new_name
UNION ALL
SELECT 'tb_terima_paket' AS old_name,'hrdga_terima_paket' AS new_name
UNION ALL
SELECT 'tb_tmp_lap_distribusi' AS old_name,'hrdga_tmp_lap_distribusi' AS new_name
) p JOIN information_schema.TRIGGERS t ON (t.EVENT_OBJECT_SCHEMA='u676129830_karismaerp' AND t.EVENT_OBJECT_TABLE=p.old_name) OR LOWER(t.ACTION_STATEMENT) REGEXP CONCAT('(^|[^[:alnum:]_])',p.old_name,'([^[:alnum:]_]|$)') ORDER BY p.old_name,t.TRIGGER_SCHEMA,t.TRIGGER_NAME;
-- 6. Stored routine references across accessible schemas. Installer scaffolding is labelled, not silently removed.
SELECT p.old_name,r.ROUTINE_SCHEMA AS consumer_schema,r.ROUTINE_NAME,r.ROUTINE_TYPE,
CASE WHEN r.ROUTINE_SCHEMA='u676129830_karismaerp' AND r.ROUTINE_NAME LIKE 'pos_cleanup_20261203_%' THEN 'CLEANUP_PACKAGE_REFERENCE' ELSE 'POSSIBLE_CONSUMER: REVIEW' END AS finding
FROM (
SELECT 'tb_checklist_kendaraan' AS old_name,'hrdga_checklist_kendaraan' AS new_name
UNION ALL
SELECT 'tb_checklist_kendaraan_detail' AS old_name,'hrdga_checklist_kendaraan_detail' AS new_name
UNION ALL
SELECT 'tb_checkup_mekanik' AS old_name,'hrdga_checkup_mekanik' AS new_name
UNION ALL
SELECT 'tb_checkup_mekanik_detail' AS old_name,'hrdga_checkup_mekanik_detail' AS new_name
UNION ALL
SELECT 'tb_checkup_mekanik_kategori' AS old_name,'hrdga_checkup_mekanik_kategori' AS new_name
UNION ALL
SELECT 'tb_checkup_mekanik_kategori_detail' AS old_name,'hrdga_checkup_mekanik_kategori_detail' AS new_name
UNION ALL
SELECT 'tb_checkup_mekanik_kategori_foto' AS old_name,'hrdga_checkup_mekanik_kategori_foto' AS new_name
UNION ALL
SELECT 'tb_det_tracking_driver' AS old_name,'hrdga_det_tracking_driver' AS new_name
UNION ALL
SELECT 'tb_expedisi' AS old_name,'hrdga_expedisi' AS new_name
UNION ALL
SELECT 'tb_expedisi_penerimaan_riwayat' AS old_name,'hrdga_expedisi_penerimaan_riwayat' AS new_name
UNION ALL
SELECT 'tb_gbrupload_cheklist' AS old_name,'hrdga_gbrupload_cheklist' AS new_name
UNION ALL
SELECT 'tb_issue' AS old_name,'hrdga_issue' AS new_name
UNION ALL
SELECT 'tb_karyawan_keluarmasuk' AS old_name,'hrdga_karyawan_keluarmasuk' AS new_name
UNION ALL
SELECT 'tb_lap_distribusi' AS old_name,'hrdga_lap_distribusi' AS new_name
UNION ALL
SELECT 'tb_op_driver' AS old_name,'hrdga_op_driver' AS new_name
UNION ALL
SELECT 'tb_op_helper' AS old_name,'hrdga_op_helper' AS new_name
UNION ALL
SELECT 'tb_op_plat' AS old_name,'hrdga_op_plat' AS new_name
UNION ALL
SELECT 'tb_order_tracking_driver' AS old_name,'hrdga_order_tracking_driver' AS new_name
UNION ALL
SELECT 'tb_service_truk' AS old_name,'hrdga_service_truk' AS new_name
UNION ALL
SELECT 'tb_tamu' AS old_name,'hrdga_tamu' AS new_name
UNION ALL
SELECT 'tb_tamu_lby' AS old_name,'hrdga_tamu_lby' AS new_name
UNION ALL
SELECT 'tb_terima_paket' AS old_name,'hrdga_terima_paket' AS new_name
UNION ALL
SELECT 'tb_tmp_lap_distribusi' AS old_name,'hrdga_tmp_lap_distribusi' AS new_name
) p JOIN information_schema.ROUTINES r ON LOWER(r.ROUTINE_DEFINITION) REGEXP CONCAT('(^|[^[:alnum:]_])',p.old_name,'([^[:alnum:]_]|$)') ORDER BY p.old_name,r.ROUTINE_SCHEMA,r.ROUTINE_NAME;
-- 7. Scheduled events, including disabled events which may be re-enabled.
SELECT p.old_name,e.EVENT_SCHEMA AS consumer_schema,e.EVENT_NAME,e.STATUS,e.EVENT_TYPE,e.LAST_EXECUTED
FROM (
SELECT 'tb_checklist_kendaraan' AS old_name,'hrdga_checklist_kendaraan' AS new_name
UNION ALL
SELECT 'tb_checklist_kendaraan_detail' AS old_name,'hrdga_checklist_kendaraan_detail' AS new_name
UNION ALL
SELECT 'tb_checkup_mekanik' AS old_name,'hrdga_checkup_mekanik' AS new_name
UNION ALL
SELECT 'tb_checkup_mekanik_detail' AS old_name,'hrdga_checkup_mekanik_detail' AS new_name
UNION ALL
SELECT 'tb_checkup_mekanik_kategori' AS old_name,'hrdga_checkup_mekanik_kategori' AS new_name
UNION ALL
SELECT 'tb_checkup_mekanik_kategori_detail' AS old_name,'hrdga_checkup_mekanik_kategori_detail' AS new_name
UNION ALL
SELECT 'tb_checkup_mekanik_kategori_foto' AS old_name,'hrdga_checkup_mekanik_kategori_foto' AS new_name
UNION ALL
SELECT 'tb_det_tracking_driver' AS old_name,'hrdga_det_tracking_driver' AS new_name
UNION ALL
SELECT 'tb_expedisi' AS old_name,'hrdga_expedisi' AS new_name
UNION ALL
SELECT 'tb_expedisi_penerimaan_riwayat' AS old_name,'hrdga_expedisi_penerimaan_riwayat' AS new_name
UNION ALL
SELECT 'tb_gbrupload_cheklist' AS old_name,'hrdga_gbrupload_cheklist' AS new_name
UNION ALL
SELECT 'tb_issue' AS old_name,'hrdga_issue' AS new_name
UNION ALL
SELECT 'tb_karyawan_keluarmasuk' AS old_name,'hrdga_karyawan_keluarmasuk' AS new_name
UNION ALL
SELECT 'tb_lap_distribusi' AS old_name,'hrdga_lap_distribusi' AS new_name
UNION ALL
SELECT 'tb_op_driver' AS old_name,'hrdga_op_driver' AS new_name
UNION ALL
SELECT 'tb_op_helper' AS old_name,'hrdga_op_helper' AS new_name
UNION ALL
SELECT 'tb_op_plat' AS old_name,'hrdga_op_plat' AS new_name
UNION ALL
SELECT 'tb_order_tracking_driver' AS old_name,'hrdga_order_tracking_driver' AS new_name
UNION ALL
SELECT 'tb_service_truk' AS old_name,'hrdga_service_truk' AS new_name
UNION ALL
SELECT 'tb_tamu' AS old_name,'hrdga_tamu' AS new_name
UNION ALL
SELECT 'tb_tamu_lby' AS old_name,'hrdga_tamu_lby' AS new_name
UNION ALL
SELECT 'tb_terima_paket' AS old_name,'hrdga_terima_paket' AS new_name
UNION ALL
SELECT 'tb_tmp_lap_distribusi' AS old_name,'hrdga_tmp_lap_distribusi' AS new_name
) p JOIN information_schema.EVENTS e ON LOWER(e.EVENT_DEFINITION) REGEXP CONCAT('(^|[^[:alnum:]_])',p.old_name,'([^[:alnum:]_]|$)') ORDER BY p.old_name,e.EVENT_SCHEMA,e.EVENT_NAME;
-- 8. Visible but unreadable definitions: any returned row is an audit coverage gap.
-- Objects completely hidden by privileges will NOT be listed; DBA review remains required.
SELECT 'VIEW' AS object_type,TABLE_SCHEMA AS object_schema,TABLE_NAME AS object_name
FROM information_schema.VIEWS WHERE TABLE_SCHEMA='u676129830_karismaerp' AND (VIEW_DEFINITION IS NULL OR VIEW_DEFINITION='')
UNION ALL SELECT ROUTINE_TYPE,ROUTINE_SCHEMA,ROUTINE_NAME FROM information_schema.ROUTINES
WHERE ROUTINE_SCHEMA='u676129830_karismaerp' AND (ROUTINE_DEFINITION IS NULL OR ROUTINE_DEFINITION='')
UNION ALL SELECT 'TRIGGER',TRIGGER_SCHEMA,TRIGGER_NAME FROM information_schema.TRIGGERS
WHERE TRIGGER_SCHEMA='u676129830_karismaerp' AND (ACTION_STATEMENT IS NULL OR ACTION_STATEMENT='')
UNION ALL SELECT 'EVENT',EVENT_SCHEMA,EVENT_NAME FROM information_schema.EVENTS
WHERE EVENT_SCHEMA='u676129830_karismaerp' AND (EVENT_DEFINITION IS NULL OR EVENT_DEFINITION='');
-- 9. Optional runtime-audit availability. Absence is NOT evidence of no usage.
SELECT TABLE_SCHEMA,TABLE_NAME FROM information_schema.TABLES
WHERE TABLE_SCHEMA='performance_schema' AND TABLE_NAME IN
('table_io_waits_summary_by_table','events_statements_summary_by_digest','metadata_locks') ORDER BY TABLE_NAME;
SELECT 'NOT_APPROVED_FOR_DROP' AS cleanup_decision,
 'Review dependencies, metadata permissions, deployed apps, external integrations and scheduled jobs before deletion' AS next_step;
