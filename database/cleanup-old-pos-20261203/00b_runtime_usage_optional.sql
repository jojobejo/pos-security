-- READ-ONLY AUDIT. No USE/DATABASE() dependency; every target schema is explicit.
-- No account tables are audit candidates. No DROP/ALTER/INSERT/UPDATE/DELETE is executed.
-- Empty results NEVER prove that application code/cron does not use a table.
-- OPTIONAL: run only if the listed performance_schema tables are available and readable.
-- Counters may be reset/disabled or cover only a short window. Zero is not proof of disuse.
SELECT p.old_name,s.COUNT_READ,s.COUNT_WRITE,s.COUNT_FETCH,s.COUNT_INSERT,s.COUNT_UPDATE,s.COUNT_DELETE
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
) p LEFT JOIN performance_schema.table_io_waits_summary_by_table s ON s.OBJECT_SCHEMA='u676129830_karismaerp' AND s.OBJECT_NAME=p.old_name ORDER BY p.old_name;
SELECT p.old_name,d.SCHEMA_NAME,d.DIGEST,d.DIGEST_TEXT,d.COUNT_STAR,d.FIRST_SEEN,d.LAST_SEEN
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
) p JOIN performance_schema.events_statements_summary_by_digest d ON LOWER(d.DIGEST_TEXT) REGEXP CONCAT('(^|[^[:alnum:]_])',p.old_name,'([^[:alnum:]_]|$)')
WHERE d.SCHEMA_NAME='u676129830_karismaerp' OR (d.SCHEMA_NAME IS NULL AND LOCATE('u676129830_karismaerp',LOWER(d.DIGEST_TEXT))>0)
ORDER BY p.old_name,d.LAST_SEEN DESC;
SELECT p.old_name,m.OBJECT_SCHEMA,m.OBJECT_NAME,m.LOCK_TYPE,m.LOCK_DURATION,m.LOCK_STATUS,m.OWNER_THREAD_ID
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
) p JOIN performance_schema.metadata_locks m ON m.OBJECT_SCHEMA='u676129830_karismaerp' AND m.OBJECT_NAME=p.old_name ORDER BY p.old_name;
