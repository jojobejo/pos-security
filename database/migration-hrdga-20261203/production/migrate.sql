USE `u676129830_karismaerp`;
SELECT DATABASE() AS target_database, VERSION() AS server_version;
SELECT 'tb_checklist_kendaraan' AS source_table, COUNT(*) AS source_rows FROM `tb_checklist_kendaraan`;
SELECT 'tb_checklist_kendaraan_detail' AS source_table, COUNT(*) AS source_rows FROM `tb_checklist_kendaraan_detail`;
SELECT 'tb_checkup_mekanik' AS source_table, COUNT(*) AS source_rows FROM `tb_checkup_mekanik`;
SELECT 'tb_checkup_mekanik_detail' AS source_table, COUNT(*) AS source_rows FROM `tb_checkup_mekanik_detail`;
SELECT 'tb_checkup_mekanik_kategori' AS source_table, COUNT(*) AS source_rows FROM `tb_checkup_mekanik_kategori`;
SELECT 'tb_checkup_mekanik_kategori_detail' AS source_table, COUNT(*) AS source_rows FROM `tb_checkup_mekanik_kategori_detail`;
SELECT 'tb_checkup_mekanik_kategori_foto' AS source_table, COUNT(*) AS source_rows FROM `tb_checkup_mekanik_kategori_foto`;
SELECT 'tb_det_tracking_driver' AS source_table, COUNT(*) AS source_rows FROM `tb_det_tracking_driver`;
SELECT 'tb_expedisi' AS source_table, COUNT(*) AS source_rows FROM `tb_expedisi`;
SELECT 'tb_expedisi_penerimaan_riwayat' AS source_table, COUNT(*) AS source_rows FROM `tb_expedisi_penerimaan_riwayat`;
SELECT 'tb_gbrupload_cheklist' AS source_table, COUNT(*) AS source_rows FROM `tb_gbrupload_cheklist`;
SELECT 'tb_issue' AS source_table, COUNT(*) AS source_rows FROM `tb_issue`;
SELECT 'tb_karyawan_keluarmasuk' AS source_table, COUNT(*) AS source_rows FROM `tb_karyawan_keluarmasuk`;
SELECT 'tb_lap_distribusi' AS source_table, COUNT(*) AS source_rows FROM `tb_lap_distribusi`;
SELECT 'tb_op_driver' AS source_table, COUNT(*) AS source_rows FROM `tb_op_driver`;
SELECT 'tb_op_helper' AS source_table, COUNT(*) AS source_rows FROM `tb_op_helper`;
SELECT 'tb_op_plat' AS source_table, COUNT(*) AS source_rows FROM `tb_op_plat`;
SELECT 'tb_order_tracking_driver' AS source_table, COUNT(*) AS source_rows FROM `tb_order_tracking_driver`;
SELECT 'tb_service_truk' AS source_table, COUNT(*) AS source_rows FROM `tb_service_truk`;
SELECT 'tb_tamu' AS source_table, COUNT(*) AS source_rows FROM `tb_tamu`;
SELECT 'tb_tamu_lby' AS source_table, COUNT(*) AS source_rows FROM `tb_tamu_lby`;
SELECT 'tb_terima_paket' AS source_table, COUNT(*) AS source_rows FROM `tb_terima_paket`;
SELECT 'tb_tmp_lap_distribusi' AS source_table, COUNT(*) AS source_rows FROM `tb_tmp_lap_distribusi`;
SELECT 'tb_user' AS source_table, COUNT(*) AS source_rows FROM `tb_user`;

-- Generated for u676129830_karismaerp. Stop application writes; execute without --force.
USE `u676129830_karismaerp`;
DELIMITER $$
CREATE PROCEDURE `hrdga_20261203_backup`()
BEGIN
DECLARE EXIT HANDLER FOR SQLEXCEPTION BEGIN ROLLBACK; RESIGNAL; END;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='tb_checklist_kendaraan') <> 1 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Missing source tb_checklist_kendaraan'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='bkp_hrdga_20261203_tb_checklist_kendaraan') <> 0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Backup exists tb_checklist_kendaraan; stop and inspect'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='tb_checklist_kendaraan' AND ENGINE='InnoDB') <> 1 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Source must use InnoDB: tb_checklist_kendaraan'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TRIGGERS WHERE TRIGGER_SCHEMA=DATABASE() AND EVENT_OBJECT_TABLE='tb_checklist_kendaraan') > 0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Trigger requires manual review: tb_checklist_kendaraan'; END IF;
IF (SELECT COUNT(*) FROM information_schema.KEY_COLUMN_USAGE WHERE (TABLE_SCHEMA=DATABASE() AND TABLE_NAME='tb_checklist_kendaraan' AND REFERENCED_TABLE_NAME IS NOT NULL) OR (REFERENCED_TABLE_SCHEMA=DATABASE() AND REFERENCED_TABLE_NAME='tb_checklist_kendaraan')) > 0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Foreign key requires manual review: tb_checklist_kendaraan'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='tb_checklist_kendaraan_detail') <> 1 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Missing source tb_checklist_kendaraan_detail'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='bkp_hrdga_20261203_tb_checklist_kendaraan_detail') <> 0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Backup exists tb_checklist_kendaraan_detail; stop and inspect'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='tb_checklist_kendaraan_detail' AND ENGINE='InnoDB') <> 1 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Source must use InnoDB: tb_checklist_kendaraan_detail'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TRIGGERS WHERE TRIGGER_SCHEMA=DATABASE() AND EVENT_OBJECT_TABLE='tb_checklist_kendaraan_detail') > 0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Trigger requires manual review: tb_checklist_kendaraan_detail'; END IF;
IF (SELECT COUNT(*) FROM information_schema.KEY_COLUMN_USAGE WHERE (TABLE_SCHEMA=DATABASE() AND TABLE_NAME='tb_checklist_kendaraan_detail' AND REFERENCED_TABLE_NAME IS NOT NULL) OR (REFERENCED_TABLE_SCHEMA=DATABASE() AND REFERENCED_TABLE_NAME='tb_checklist_kendaraan_detail')) > 0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Foreign key requires manual review: tb_checklist_kendaraan_detail'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='tb_checkup_mekanik') <> 1 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Missing source tb_checkup_mekanik'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='bkp_hrdga_20261203_tb_checkup_mekanik') <> 0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Backup exists tb_checkup_mekanik; stop and inspect'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='tb_checkup_mekanik' AND ENGINE='InnoDB') <> 1 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Source must use InnoDB: tb_checkup_mekanik'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TRIGGERS WHERE TRIGGER_SCHEMA=DATABASE() AND EVENT_OBJECT_TABLE='tb_checkup_mekanik') > 0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Trigger requires manual review: tb_checkup_mekanik'; END IF;
IF (SELECT COUNT(*) FROM information_schema.KEY_COLUMN_USAGE WHERE (TABLE_SCHEMA=DATABASE() AND TABLE_NAME='tb_checkup_mekanik' AND REFERENCED_TABLE_NAME IS NOT NULL) OR (REFERENCED_TABLE_SCHEMA=DATABASE() AND REFERENCED_TABLE_NAME='tb_checkup_mekanik')) > 0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Foreign key requires manual review: tb_checkup_mekanik'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='tb_checkup_mekanik_detail') <> 1 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Missing source tb_checkup_mekanik_detail'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='bkp_hrdga_20261203_tb_checkup_mekanik_detail') <> 0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Backup exists tb_checkup_mekanik_detail; stop and inspect'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='tb_checkup_mekanik_detail' AND ENGINE='InnoDB') <> 1 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Source must use InnoDB: tb_checkup_mekanik_detail'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TRIGGERS WHERE TRIGGER_SCHEMA=DATABASE() AND EVENT_OBJECT_TABLE='tb_checkup_mekanik_detail') > 0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Trigger requires manual review: tb_checkup_mekanik_detail'; END IF;
IF (SELECT COUNT(*) FROM information_schema.KEY_COLUMN_USAGE WHERE (TABLE_SCHEMA=DATABASE() AND TABLE_NAME='tb_checkup_mekanik_detail' AND REFERENCED_TABLE_NAME IS NOT NULL) OR (REFERENCED_TABLE_SCHEMA=DATABASE() AND REFERENCED_TABLE_NAME='tb_checkup_mekanik_detail')) > 0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Foreign key requires manual review: tb_checkup_mekanik_detail'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='tb_checkup_mekanik_kategori') <> 1 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Missing source tb_checkup_mekanik_kategori'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='bkp_hrdga_20261203_tb_checkup_mekanik_kategori') <> 0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Backup exists tb_checkup_mekanik_kategori; stop and inspect'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='tb_checkup_mekanik_kategori' AND ENGINE='InnoDB') <> 1 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Source must use InnoDB: tb_checkup_mekanik_kategori'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TRIGGERS WHERE TRIGGER_SCHEMA=DATABASE() AND EVENT_OBJECT_TABLE='tb_checkup_mekanik_kategori') > 0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Trigger requires manual review: tb_checkup_mekanik_kategori'; END IF;
IF (SELECT COUNT(*) FROM information_schema.KEY_COLUMN_USAGE WHERE (TABLE_SCHEMA=DATABASE() AND TABLE_NAME='tb_checkup_mekanik_kategori' AND REFERENCED_TABLE_NAME IS NOT NULL) OR (REFERENCED_TABLE_SCHEMA=DATABASE() AND REFERENCED_TABLE_NAME='tb_checkup_mekanik_kategori')) > 0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Foreign key requires manual review: tb_checkup_mekanik_kategori'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='tb_checkup_mekanik_kategori_detail') <> 1 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Missing source tb_checkup_mekanik_kategori_detail'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='bkp_hrdga_20261203_tb_checkup_mekanik_kategori_detail') <> 0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Backup exists tb_checkup_mekanik_kategori_detail; stop and inspect'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='tb_checkup_mekanik_kategori_detail' AND ENGINE='InnoDB') <> 1 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Source must use InnoDB: tb_checkup_mekanik_kategori_detail'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TRIGGERS WHERE TRIGGER_SCHEMA=DATABASE() AND EVENT_OBJECT_TABLE='tb_checkup_mekanik_kategori_detail') > 0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Trigger requires manual review: tb_checkup_mekanik_kategori_detail'; END IF;
IF (SELECT COUNT(*) FROM information_schema.KEY_COLUMN_USAGE WHERE (TABLE_SCHEMA=DATABASE() AND TABLE_NAME='tb_checkup_mekanik_kategori_detail' AND REFERENCED_TABLE_NAME IS NOT NULL) OR (REFERENCED_TABLE_SCHEMA=DATABASE() AND REFERENCED_TABLE_NAME='tb_checkup_mekanik_kategori_detail')) > 0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Foreign key requires manual review: tb_checkup_mekanik_kategori_detail'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='tb_checkup_mekanik_kategori_foto') <> 1 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Missing source tb_checkup_mekanik_kategori_foto'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='bkp_hrdga_20261203_tb_checkup_mekanik_kategori_foto') <> 0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Backup exists tb_checkup_mekanik_kategori_foto; stop and inspect'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='tb_checkup_mekanik_kategori_foto' AND ENGINE='InnoDB') <> 1 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Source must use InnoDB: tb_checkup_mekanik_kategori_foto'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TRIGGERS WHERE TRIGGER_SCHEMA=DATABASE() AND EVENT_OBJECT_TABLE='tb_checkup_mekanik_kategori_foto') > 0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Trigger requires manual review: tb_checkup_mekanik_kategori_foto'; END IF;
IF (SELECT COUNT(*) FROM information_schema.KEY_COLUMN_USAGE WHERE (TABLE_SCHEMA=DATABASE() AND TABLE_NAME='tb_checkup_mekanik_kategori_foto' AND REFERENCED_TABLE_NAME IS NOT NULL) OR (REFERENCED_TABLE_SCHEMA=DATABASE() AND REFERENCED_TABLE_NAME='tb_checkup_mekanik_kategori_foto')) > 0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Foreign key requires manual review: tb_checkup_mekanik_kategori_foto'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='tb_det_tracking_driver') <> 1 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Missing source tb_det_tracking_driver'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='bkp_hrdga_20261203_tb_det_tracking_driver') <> 0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Backup exists tb_det_tracking_driver; stop and inspect'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='tb_det_tracking_driver' AND ENGINE='InnoDB') <> 1 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Source must use InnoDB: tb_det_tracking_driver'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TRIGGERS WHERE TRIGGER_SCHEMA=DATABASE() AND EVENT_OBJECT_TABLE='tb_det_tracking_driver') > 0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Trigger requires manual review: tb_det_tracking_driver'; END IF;
IF (SELECT COUNT(*) FROM information_schema.KEY_COLUMN_USAGE WHERE (TABLE_SCHEMA=DATABASE() AND TABLE_NAME='tb_det_tracking_driver' AND REFERENCED_TABLE_NAME IS NOT NULL) OR (REFERENCED_TABLE_SCHEMA=DATABASE() AND REFERENCED_TABLE_NAME='tb_det_tracking_driver')) > 0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Foreign key requires manual review: tb_det_tracking_driver'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='tb_expedisi') <> 1 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Missing source tb_expedisi'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='bkp_hrdga_20261203_tb_expedisi') <> 0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Backup exists tb_expedisi; stop and inspect'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='tb_expedisi' AND ENGINE='InnoDB') <> 1 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Source must use InnoDB: tb_expedisi'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TRIGGERS WHERE TRIGGER_SCHEMA=DATABASE() AND EVENT_OBJECT_TABLE='tb_expedisi') > 0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Trigger requires manual review: tb_expedisi'; END IF;
IF (SELECT COUNT(*) FROM information_schema.KEY_COLUMN_USAGE WHERE (TABLE_SCHEMA=DATABASE() AND TABLE_NAME='tb_expedisi' AND REFERENCED_TABLE_NAME IS NOT NULL) OR (REFERENCED_TABLE_SCHEMA=DATABASE() AND REFERENCED_TABLE_NAME='tb_expedisi')) > 0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Foreign key requires manual review: tb_expedisi'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='tb_expedisi_penerimaan_riwayat') <> 1 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Missing source tb_expedisi_penerimaan_riwayat'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='bkp_hrdga_20261203_tb_expedisi_penerimaan_riwayat') <> 0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Backup exists tb_expedisi_penerimaan_riwayat; stop and inspect'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='tb_expedisi_penerimaan_riwayat' AND ENGINE='InnoDB') <> 1 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Source must use InnoDB: tb_expedisi_penerimaan_riwayat'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TRIGGERS WHERE TRIGGER_SCHEMA=DATABASE() AND EVENT_OBJECT_TABLE='tb_expedisi_penerimaan_riwayat') > 0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Trigger requires manual review: tb_expedisi_penerimaan_riwayat'; END IF;
IF (SELECT COUNT(*) FROM information_schema.KEY_COLUMN_USAGE WHERE (TABLE_SCHEMA=DATABASE() AND TABLE_NAME='tb_expedisi_penerimaan_riwayat' AND REFERENCED_TABLE_NAME IS NOT NULL) OR (REFERENCED_TABLE_SCHEMA=DATABASE() AND REFERENCED_TABLE_NAME='tb_expedisi_penerimaan_riwayat')) > 0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Foreign key requires manual review: tb_expedisi_penerimaan_riwayat'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='tb_gbrupload_cheklist') <> 1 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Missing source tb_gbrupload_cheklist'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='bkp_hrdga_20261203_tb_gbrupload_cheklist') <> 0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Backup exists tb_gbrupload_cheklist; stop and inspect'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='tb_gbrupload_cheklist' AND ENGINE='InnoDB') <> 1 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Source must use InnoDB: tb_gbrupload_cheklist'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TRIGGERS WHERE TRIGGER_SCHEMA=DATABASE() AND EVENT_OBJECT_TABLE='tb_gbrupload_cheklist') > 0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Trigger requires manual review: tb_gbrupload_cheklist'; END IF;
IF (SELECT COUNT(*) FROM information_schema.KEY_COLUMN_USAGE WHERE (TABLE_SCHEMA=DATABASE() AND TABLE_NAME='tb_gbrupload_cheklist' AND REFERENCED_TABLE_NAME IS NOT NULL) OR (REFERENCED_TABLE_SCHEMA=DATABASE() AND REFERENCED_TABLE_NAME='tb_gbrupload_cheklist')) > 0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Foreign key requires manual review: tb_gbrupload_cheklist'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='tb_issue') <> 1 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Missing source tb_issue'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='bkp_hrdga_20261203_tb_issue') <> 0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Backup exists tb_issue; stop and inspect'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='tb_issue' AND ENGINE='InnoDB') <> 1 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Source must use InnoDB: tb_issue'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TRIGGERS WHERE TRIGGER_SCHEMA=DATABASE() AND EVENT_OBJECT_TABLE='tb_issue') > 0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Trigger requires manual review: tb_issue'; END IF;
IF (SELECT COUNT(*) FROM information_schema.KEY_COLUMN_USAGE WHERE (TABLE_SCHEMA=DATABASE() AND TABLE_NAME='tb_issue' AND REFERENCED_TABLE_NAME IS NOT NULL) OR (REFERENCED_TABLE_SCHEMA=DATABASE() AND REFERENCED_TABLE_NAME='tb_issue')) > 0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Foreign key requires manual review: tb_issue'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='tb_karyawan_keluarmasuk') <> 1 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Missing source tb_karyawan_keluarmasuk'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='bkp_hrdga_20261203_tb_karyawan_keluarmasuk') <> 0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Backup exists tb_karyawan_keluarmasuk; stop and inspect'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='tb_karyawan_keluarmasuk' AND ENGINE='InnoDB') <> 1 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Source must use InnoDB: tb_karyawan_keluarmasuk'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TRIGGERS WHERE TRIGGER_SCHEMA=DATABASE() AND EVENT_OBJECT_TABLE='tb_karyawan_keluarmasuk') > 0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Trigger requires manual review: tb_karyawan_keluarmasuk'; END IF;
IF (SELECT COUNT(*) FROM information_schema.KEY_COLUMN_USAGE WHERE (TABLE_SCHEMA=DATABASE() AND TABLE_NAME='tb_karyawan_keluarmasuk' AND REFERENCED_TABLE_NAME IS NOT NULL) OR (REFERENCED_TABLE_SCHEMA=DATABASE() AND REFERENCED_TABLE_NAME='tb_karyawan_keluarmasuk')) > 0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Foreign key requires manual review: tb_karyawan_keluarmasuk'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='tb_lap_distribusi') <> 1 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Missing source tb_lap_distribusi'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='bkp_hrdga_20261203_tb_lap_distribusi') <> 0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Backup exists tb_lap_distribusi; stop and inspect'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='tb_lap_distribusi' AND ENGINE='InnoDB') <> 1 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Source must use InnoDB: tb_lap_distribusi'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TRIGGERS WHERE TRIGGER_SCHEMA=DATABASE() AND EVENT_OBJECT_TABLE='tb_lap_distribusi') > 0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Trigger requires manual review: tb_lap_distribusi'; END IF;
IF (SELECT COUNT(*) FROM information_schema.KEY_COLUMN_USAGE WHERE (TABLE_SCHEMA=DATABASE() AND TABLE_NAME='tb_lap_distribusi' AND REFERENCED_TABLE_NAME IS NOT NULL) OR (REFERENCED_TABLE_SCHEMA=DATABASE() AND REFERENCED_TABLE_NAME='tb_lap_distribusi')) > 0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Foreign key requires manual review: tb_lap_distribusi'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='tb_op_driver') <> 1 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Missing source tb_op_driver'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='bkp_hrdga_20261203_tb_op_driver') <> 0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Backup exists tb_op_driver; stop and inspect'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='tb_op_driver' AND ENGINE='InnoDB') <> 1 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Source must use InnoDB: tb_op_driver'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TRIGGERS WHERE TRIGGER_SCHEMA=DATABASE() AND EVENT_OBJECT_TABLE='tb_op_driver') > 0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Trigger requires manual review: tb_op_driver'; END IF;
IF (SELECT COUNT(*) FROM information_schema.KEY_COLUMN_USAGE WHERE (TABLE_SCHEMA=DATABASE() AND TABLE_NAME='tb_op_driver' AND REFERENCED_TABLE_NAME IS NOT NULL) OR (REFERENCED_TABLE_SCHEMA=DATABASE() AND REFERENCED_TABLE_NAME='tb_op_driver')) > 0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Foreign key requires manual review: tb_op_driver'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='tb_op_helper') <> 1 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Missing source tb_op_helper'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='bkp_hrdga_20261203_tb_op_helper') <> 0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Backup exists tb_op_helper; stop and inspect'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='tb_op_helper' AND ENGINE='InnoDB') <> 1 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Source must use InnoDB: tb_op_helper'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TRIGGERS WHERE TRIGGER_SCHEMA=DATABASE() AND EVENT_OBJECT_TABLE='tb_op_helper') > 0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Trigger requires manual review: tb_op_helper'; END IF;
IF (SELECT COUNT(*) FROM information_schema.KEY_COLUMN_USAGE WHERE (TABLE_SCHEMA=DATABASE() AND TABLE_NAME='tb_op_helper' AND REFERENCED_TABLE_NAME IS NOT NULL) OR (REFERENCED_TABLE_SCHEMA=DATABASE() AND REFERENCED_TABLE_NAME='tb_op_helper')) > 0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Foreign key requires manual review: tb_op_helper'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='tb_op_plat') <> 1 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Missing source tb_op_plat'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='bkp_hrdga_20261203_tb_op_plat') <> 0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Backup exists tb_op_plat; stop and inspect'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='tb_op_plat' AND ENGINE='InnoDB') <> 1 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Source must use InnoDB: tb_op_plat'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TRIGGERS WHERE TRIGGER_SCHEMA=DATABASE() AND EVENT_OBJECT_TABLE='tb_op_plat') > 0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Trigger requires manual review: tb_op_plat'; END IF;
IF (SELECT COUNT(*) FROM information_schema.KEY_COLUMN_USAGE WHERE (TABLE_SCHEMA=DATABASE() AND TABLE_NAME='tb_op_plat' AND REFERENCED_TABLE_NAME IS NOT NULL) OR (REFERENCED_TABLE_SCHEMA=DATABASE() AND REFERENCED_TABLE_NAME='tb_op_plat')) > 0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Foreign key requires manual review: tb_op_plat'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='tb_order_tracking_driver') <> 1 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Missing source tb_order_tracking_driver'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='bkp_hrdga_20261203_tb_order_tracking_driver') <> 0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Backup exists tb_order_tracking_driver; stop and inspect'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='tb_order_tracking_driver' AND ENGINE='InnoDB') <> 1 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Source must use InnoDB: tb_order_tracking_driver'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TRIGGERS WHERE TRIGGER_SCHEMA=DATABASE() AND EVENT_OBJECT_TABLE='tb_order_tracking_driver') > 0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Trigger requires manual review: tb_order_tracking_driver'; END IF;
IF (SELECT COUNT(*) FROM information_schema.KEY_COLUMN_USAGE WHERE (TABLE_SCHEMA=DATABASE() AND TABLE_NAME='tb_order_tracking_driver' AND REFERENCED_TABLE_NAME IS NOT NULL) OR (REFERENCED_TABLE_SCHEMA=DATABASE() AND REFERENCED_TABLE_NAME='tb_order_tracking_driver')) > 0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Foreign key requires manual review: tb_order_tracking_driver'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='tb_service_truk') <> 1 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Missing source tb_service_truk'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='bkp_hrdga_20261203_tb_service_truk') <> 0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Backup exists tb_service_truk; stop and inspect'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='tb_service_truk' AND ENGINE='InnoDB') <> 1 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Source must use InnoDB: tb_service_truk'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TRIGGERS WHERE TRIGGER_SCHEMA=DATABASE() AND EVENT_OBJECT_TABLE='tb_service_truk') > 0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Trigger requires manual review: tb_service_truk'; END IF;
IF (SELECT COUNT(*) FROM information_schema.KEY_COLUMN_USAGE WHERE (TABLE_SCHEMA=DATABASE() AND TABLE_NAME='tb_service_truk' AND REFERENCED_TABLE_NAME IS NOT NULL) OR (REFERENCED_TABLE_SCHEMA=DATABASE() AND REFERENCED_TABLE_NAME='tb_service_truk')) > 0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Foreign key requires manual review: tb_service_truk'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='tb_tamu') <> 1 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Missing source tb_tamu'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='bkp_hrdga_20261203_tb_tamu') <> 0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Backup exists tb_tamu; stop and inspect'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='tb_tamu' AND ENGINE='InnoDB') <> 1 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Source must use InnoDB: tb_tamu'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TRIGGERS WHERE TRIGGER_SCHEMA=DATABASE() AND EVENT_OBJECT_TABLE='tb_tamu') > 0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Trigger requires manual review: tb_tamu'; END IF;
IF (SELECT COUNT(*) FROM information_schema.KEY_COLUMN_USAGE WHERE (TABLE_SCHEMA=DATABASE() AND TABLE_NAME='tb_tamu' AND REFERENCED_TABLE_NAME IS NOT NULL) OR (REFERENCED_TABLE_SCHEMA=DATABASE() AND REFERENCED_TABLE_NAME='tb_tamu')) > 0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Foreign key requires manual review: tb_tamu'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='tb_tamu_lby') <> 1 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Missing source tb_tamu_lby'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='bkp_hrdga_20261203_tb_tamu_lby') <> 0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Backup exists tb_tamu_lby; stop and inspect'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='tb_tamu_lby' AND ENGINE='InnoDB') <> 1 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Source must use InnoDB: tb_tamu_lby'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TRIGGERS WHERE TRIGGER_SCHEMA=DATABASE() AND EVENT_OBJECT_TABLE='tb_tamu_lby') > 0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Trigger requires manual review: tb_tamu_lby'; END IF;
IF (SELECT COUNT(*) FROM information_schema.KEY_COLUMN_USAGE WHERE (TABLE_SCHEMA=DATABASE() AND TABLE_NAME='tb_tamu_lby' AND REFERENCED_TABLE_NAME IS NOT NULL) OR (REFERENCED_TABLE_SCHEMA=DATABASE() AND REFERENCED_TABLE_NAME='tb_tamu_lby')) > 0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Foreign key requires manual review: tb_tamu_lby'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='tb_terima_paket') <> 1 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Missing source tb_terima_paket'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='bkp_hrdga_20261203_tb_terima_paket') <> 0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Backup exists tb_terima_paket; stop and inspect'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='tb_terima_paket' AND ENGINE='InnoDB') <> 1 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Source must use InnoDB: tb_terima_paket'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TRIGGERS WHERE TRIGGER_SCHEMA=DATABASE() AND EVENT_OBJECT_TABLE='tb_terima_paket') > 0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Trigger requires manual review: tb_terima_paket'; END IF;
IF (SELECT COUNT(*) FROM information_schema.KEY_COLUMN_USAGE WHERE (TABLE_SCHEMA=DATABASE() AND TABLE_NAME='tb_terima_paket' AND REFERENCED_TABLE_NAME IS NOT NULL) OR (REFERENCED_TABLE_SCHEMA=DATABASE() AND REFERENCED_TABLE_NAME='tb_terima_paket')) > 0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Foreign key requires manual review: tb_terima_paket'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='tb_tmp_lap_distribusi') <> 1 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Missing source tb_tmp_lap_distribusi'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='bkp_hrdga_20261203_tb_tmp_lap_distribusi') <> 0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Backup exists tb_tmp_lap_distribusi; stop and inspect'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='tb_tmp_lap_distribusi' AND ENGINE='InnoDB') <> 1 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Source must use InnoDB: tb_tmp_lap_distribusi'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TRIGGERS WHERE TRIGGER_SCHEMA=DATABASE() AND EVENT_OBJECT_TABLE='tb_tmp_lap_distribusi') > 0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Trigger requires manual review: tb_tmp_lap_distribusi'; END IF;
IF (SELECT COUNT(*) FROM information_schema.KEY_COLUMN_USAGE WHERE (TABLE_SCHEMA=DATABASE() AND TABLE_NAME='tb_tmp_lap_distribusi' AND REFERENCED_TABLE_NAME IS NOT NULL) OR (REFERENCED_TABLE_SCHEMA=DATABASE() AND REFERENCED_TABLE_NAME='tb_tmp_lap_distribusi')) > 0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Foreign key requires manual review: tb_tmp_lap_distribusi'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='tb_user') <> 1 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Missing source tb_user'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='bkp_hrdga_20261203_tb_user') <> 0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Backup exists tb_user; stop and inspect'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='tb_user' AND ENGINE='InnoDB') <> 1 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Source must use InnoDB: tb_user'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TRIGGERS WHERE TRIGGER_SCHEMA=DATABASE() AND EVENT_OBJECT_TABLE='tb_user') > 0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Trigger requires manual review: tb_user'; END IF;
IF (SELECT COUNT(*) FROM information_schema.KEY_COLUMN_USAGE WHERE (TABLE_SCHEMA=DATABASE() AND TABLE_NAME='tb_user' AND REFERENCED_TABLE_NAME IS NOT NULL) OR (REFERENCED_TABLE_SCHEMA=DATABASE() AND REFERENCED_TABLE_NAME='tb_user')) > 0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Foreign key requires manual review: tb_user'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='hrdga_checklist_kendaraan') <> 0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Target exists hrdga_checklist_kendaraan; do not overwrite'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='hrdga_checklist_kendaraan_detail') <> 0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Target exists hrdga_checklist_kendaraan_detail; do not overwrite'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='hrdga_checkup_mekanik') <> 0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Target exists hrdga_checkup_mekanik; do not overwrite'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='hrdga_checkup_mekanik_detail') <> 0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Target exists hrdga_checkup_mekanik_detail; do not overwrite'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='hrdga_checkup_mekanik_kategori') <> 0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Target exists hrdga_checkup_mekanik_kategori; do not overwrite'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='hrdga_checkup_mekanik_kategori_detail') <> 0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Target exists hrdga_checkup_mekanik_kategori_detail; do not overwrite'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='hrdga_checkup_mekanik_kategori_foto') <> 0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Target exists hrdga_checkup_mekanik_kategori_foto; do not overwrite'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='hrdga_det_tracking_driver') <> 0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Target exists hrdga_det_tracking_driver; do not overwrite'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='hrdga_expedisi') <> 0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Target exists hrdga_expedisi; do not overwrite'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='hrdga_expedisi_penerimaan_riwayat') <> 0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Target exists hrdga_expedisi_penerimaan_riwayat; do not overwrite'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='hrdga_gbrupload_cheklist') <> 0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Target exists hrdga_gbrupload_cheklist; do not overwrite'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='hrdga_issue') <> 0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Target exists hrdga_issue; do not overwrite'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='hrdga_karyawan_keluarmasuk') <> 0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Target exists hrdga_karyawan_keluarmasuk; do not overwrite'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='hrdga_lap_distribusi') <> 0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Target exists hrdga_lap_distribusi; do not overwrite'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='hrdga_op_driver') <> 0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Target exists hrdga_op_driver; do not overwrite'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='hrdga_op_helper') <> 0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Target exists hrdga_op_helper; do not overwrite'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='hrdga_op_plat') <> 0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Target exists hrdga_op_plat; do not overwrite'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='hrdga_order_tracking_driver') <> 0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Target exists hrdga_order_tracking_driver; do not overwrite'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='hrdga_service_truk') <> 0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Target exists hrdga_service_truk; do not overwrite'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='hrdga_tamu') <> 0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Target exists hrdga_tamu; do not overwrite'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='hrdga_tamu_lby') <> 0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Target exists hrdga_tamu_lby; do not overwrite'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='hrdga_terima_paket') <> 0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Target exists hrdga_terima_paket; do not overwrite'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='hrdga_tmp_lap_distribusi') <> 0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Target exists hrdga_tmp_lap_distribusi; do not overwrite'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='hrdga_driver_pending') <> 0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Target exists hrdga_driver_pending; do not overwrite'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='hrdga_docsdig_access') <> 0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Target exists hrdga_docsdig_access; do not overwrite'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='hrdga_docsdig_audit') <> 0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Target exists hrdga_docsdig_audit; do not overwrite'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='hrdga_docsdig_documents') <> 0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Target exists hrdga_docsdig_documents; do not overwrite'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='hrdga_docsdig_reminder_reads') <> 0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Target exists hrdga_docsdig_reminder_reads; do not overwrite'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='hrdga_users') <> 0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Target exists hrdga_users; do not overwrite'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='hrdga_user') <> 0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Target exists hrdga_user; do not overwrite'; END IF;
CREATE TABLE `bkp_hrdga_20261203_tb_checklist_kendaraan` LIKE `tb_checklist_kendaraan`;
CREATE TABLE `bkp_hrdga_20261203_tb_checklist_kendaraan_detail` LIKE `tb_checklist_kendaraan_detail`;
CREATE TABLE `bkp_hrdga_20261203_tb_checkup_mekanik` LIKE `tb_checkup_mekanik`;
CREATE TABLE `bkp_hrdga_20261203_tb_checkup_mekanik_detail` LIKE `tb_checkup_mekanik_detail`;
CREATE TABLE `bkp_hrdga_20261203_tb_checkup_mekanik_kategori` LIKE `tb_checkup_mekanik_kategori`;
CREATE TABLE `bkp_hrdga_20261203_tb_checkup_mekanik_kategori_detail` LIKE `tb_checkup_mekanik_kategori_detail`;
CREATE TABLE `bkp_hrdga_20261203_tb_checkup_mekanik_kategori_foto` LIKE `tb_checkup_mekanik_kategori_foto`;
CREATE TABLE `bkp_hrdga_20261203_tb_det_tracking_driver` LIKE `tb_det_tracking_driver`;
CREATE TABLE `bkp_hrdga_20261203_tb_expedisi` LIKE `tb_expedisi`;
CREATE TABLE `bkp_hrdga_20261203_tb_expedisi_penerimaan_riwayat` LIKE `tb_expedisi_penerimaan_riwayat`;
CREATE TABLE `bkp_hrdga_20261203_tb_gbrupload_cheklist` LIKE `tb_gbrupload_cheklist`;
CREATE TABLE `bkp_hrdga_20261203_tb_issue` LIKE `tb_issue`;
CREATE TABLE `bkp_hrdga_20261203_tb_karyawan_keluarmasuk` LIKE `tb_karyawan_keluarmasuk`;
CREATE TABLE `bkp_hrdga_20261203_tb_lap_distribusi` LIKE `tb_lap_distribusi`;
CREATE TABLE `bkp_hrdga_20261203_tb_op_driver` LIKE `tb_op_driver`;
CREATE TABLE `bkp_hrdga_20261203_tb_op_helper` LIKE `tb_op_helper`;
CREATE TABLE `bkp_hrdga_20261203_tb_op_plat` LIKE `tb_op_plat`;
CREATE TABLE `bkp_hrdga_20261203_tb_order_tracking_driver` LIKE `tb_order_tracking_driver`;
CREATE TABLE `bkp_hrdga_20261203_tb_service_truk` LIKE `tb_service_truk`;
CREATE TABLE `bkp_hrdga_20261203_tb_tamu` LIKE `tb_tamu`;
CREATE TABLE `bkp_hrdga_20261203_tb_tamu_lby` LIKE `tb_tamu_lby`;
CREATE TABLE `bkp_hrdga_20261203_tb_terima_paket` LIKE `tb_terima_paket`;
CREATE TABLE `bkp_hrdga_20261203_tb_tmp_lap_distribusi` LIKE `tb_tmp_lap_distribusi`;
CREATE TABLE `bkp_hrdga_20261203_tb_user` LIKE `tb_user`;
START TRANSACTION WITH CONSISTENT SNAPSHOT;
INSERT INTO `bkp_hrdga_20261203_tb_checklist_kendaraan` SELECT * FROM `tb_checklist_kendaraan`;
INSERT INTO `bkp_hrdga_20261203_tb_checklist_kendaraan_detail` SELECT * FROM `tb_checklist_kendaraan_detail`;
INSERT INTO `bkp_hrdga_20261203_tb_checkup_mekanik` SELECT * FROM `tb_checkup_mekanik`;
INSERT INTO `bkp_hrdga_20261203_tb_checkup_mekanik_detail` SELECT * FROM `tb_checkup_mekanik_detail`;
INSERT INTO `bkp_hrdga_20261203_tb_checkup_mekanik_kategori` SELECT * FROM `tb_checkup_mekanik_kategori`;
INSERT INTO `bkp_hrdga_20261203_tb_checkup_mekanik_kategori_detail` SELECT * FROM `tb_checkup_mekanik_kategori_detail`;
INSERT INTO `bkp_hrdga_20261203_tb_checkup_mekanik_kategori_foto` SELECT * FROM `tb_checkup_mekanik_kategori_foto`;
INSERT INTO `bkp_hrdga_20261203_tb_det_tracking_driver` SELECT * FROM `tb_det_tracking_driver`;
INSERT INTO `bkp_hrdga_20261203_tb_expedisi` SELECT * FROM `tb_expedisi`;
INSERT INTO `bkp_hrdga_20261203_tb_expedisi_penerimaan_riwayat` SELECT * FROM `tb_expedisi_penerimaan_riwayat`;
INSERT INTO `bkp_hrdga_20261203_tb_gbrupload_cheklist` SELECT * FROM `tb_gbrupload_cheklist`;
INSERT INTO `bkp_hrdga_20261203_tb_issue` SELECT * FROM `tb_issue`;
INSERT INTO `bkp_hrdga_20261203_tb_karyawan_keluarmasuk` SELECT * FROM `tb_karyawan_keluarmasuk`;
INSERT INTO `bkp_hrdga_20261203_tb_lap_distribusi` SELECT * FROM `tb_lap_distribusi`;
INSERT INTO `bkp_hrdga_20261203_tb_op_driver` SELECT * FROM `tb_op_driver`;
INSERT INTO `bkp_hrdga_20261203_tb_op_helper` SELECT * FROM `tb_op_helper`;
INSERT INTO `bkp_hrdga_20261203_tb_op_plat` SELECT * FROM `tb_op_plat`;
INSERT INTO `bkp_hrdga_20261203_tb_order_tracking_driver` SELECT * FROM `tb_order_tracking_driver`;
INSERT INTO `bkp_hrdga_20261203_tb_service_truk` SELECT * FROM `tb_service_truk`;
INSERT INTO `bkp_hrdga_20261203_tb_tamu` SELECT * FROM `tb_tamu`;
INSERT INTO `bkp_hrdga_20261203_tb_tamu_lby` SELECT * FROM `tb_tamu_lby`;
INSERT INTO `bkp_hrdga_20261203_tb_terima_paket` SELECT * FROM `tb_terima_paket`;
INSERT INTO `bkp_hrdga_20261203_tb_tmp_lap_distribusi` SELECT * FROM `tb_tmp_lap_distribusi`;
INSERT INTO `bkp_hrdga_20261203_tb_user` SELECT * FROM `tb_user`;
COMMIT;

END$$
CALL `hrdga_20261203_backup`()$$
DROP PROCEDURE `hrdga_20261203_backup`$$
DELIMITER ;

-- Generated for u676129830_karismaerp. Stop application writes; execute without --force.
USE `u676129830_karismaerp`;
DELIMITER $$
CREATE PROCEDURE `hrdga_20261203_migrate`()
BEGIN
DECLARE EXIT HANDLER FOR SQLEXCEPTION BEGIN ROLLBACK; RESIGNAL; END;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='bkp_hrdga_20261203_tb_checklist_kendaraan') <> 1 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Missing backup tb_checklist_kendaraan'; END IF;
IF (SELECT COUNT(*) FROM `tb_checklist_kendaraan`) <> (SELECT COUNT(*) FROM `bkp_hrdga_20261203_tb_checklist_kendaraan`) THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Source count changed tb_checklist_kendaraan; stop writes and rebuild backup'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='bkp_hrdga_20261203_tb_checklist_kendaraan_detail') <> 1 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Missing backup tb_checklist_kendaraan_detail'; END IF;
IF (SELECT COUNT(*) FROM `tb_checklist_kendaraan_detail`) <> (SELECT COUNT(*) FROM `bkp_hrdga_20261203_tb_checklist_kendaraan_detail`) THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Source count changed tb_checklist_kendaraan_detail; stop writes and rebuild backup'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='bkp_hrdga_20261203_tb_checkup_mekanik') <> 1 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Missing backup tb_checkup_mekanik'; END IF;
IF (SELECT COUNT(*) FROM `tb_checkup_mekanik`) <> (SELECT COUNT(*) FROM `bkp_hrdga_20261203_tb_checkup_mekanik`) THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Source count changed tb_checkup_mekanik; stop writes and rebuild backup'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='bkp_hrdga_20261203_tb_checkup_mekanik_detail') <> 1 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Missing backup tb_checkup_mekanik_detail'; END IF;
IF (SELECT COUNT(*) FROM `tb_checkup_mekanik_detail`) <> (SELECT COUNT(*) FROM `bkp_hrdga_20261203_tb_checkup_mekanik_detail`) THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Source count changed tb_checkup_mekanik_detail; stop writes and rebuild backup'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='bkp_hrdga_20261203_tb_checkup_mekanik_kategori') <> 1 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Missing backup tb_checkup_mekanik_kategori'; END IF;
IF (SELECT COUNT(*) FROM `tb_checkup_mekanik_kategori`) <> (SELECT COUNT(*) FROM `bkp_hrdga_20261203_tb_checkup_mekanik_kategori`) THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Source count changed tb_checkup_mekanik_kategori; stop writes and rebuild backup'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='bkp_hrdga_20261203_tb_checkup_mekanik_kategori_detail') <> 1 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Missing backup tb_checkup_mekanik_kategori_detail'; END IF;
IF (SELECT COUNT(*) FROM `tb_checkup_mekanik_kategori_detail`) <> (SELECT COUNT(*) FROM `bkp_hrdga_20261203_tb_checkup_mekanik_kategori_detail`) THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Source count changed tb_checkup_mekanik_kategori_detail; stop writes and rebuild backup'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='bkp_hrdga_20261203_tb_checkup_mekanik_kategori_foto') <> 1 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Missing backup tb_checkup_mekanik_kategori_foto'; END IF;
IF (SELECT COUNT(*) FROM `tb_checkup_mekanik_kategori_foto`) <> (SELECT COUNT(*) FROM `bkp_hrdga_20261203_tb_checkup_mekanik_kategori_foto`) THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Source count changed tb_checkup_mekanik_kategori_foto; stop writes and rebuild backup'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='bkp_hrdga_20261203_tb_det_tracking_driver') <> 1 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Missing backup tb_det_tracking_driver'; END IF;
IF (SELECT COUNT(*) FROM `tb_det_tracking_driver`) <> (SELECT COUNT(*) FROM `bkp_hrdga_20261203_tb_det_tracking_driver`) THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Source count changed tb_det_tracking_driver; stop writes and rebuild backup'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='bkp_hrdga_20261203_tb_expedisi') <> 1 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Missing backup tb_expedisi'; END IF;
IF (SELECT COUNT(*) FROM `tb_expedisi`) <> (SELECT COUNT(*) FROM `bkp_hrdga_20261203_tb_expedisi`) THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Source count changed tb_expedisi; stop writes and rebuild backup'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='bkp_hrdga_20261203_tb_expedisi_penerimaan_riwayat') <> 1 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Missing backup tb_expedisi_penerimaan_riwayat'; END IF;
IF (SELECT COUNT(*) FROM `tb_expedisi_penerimaan_riwayat`) <> (SELECT COUNT(*) FROM `bkp_hrdga_20261203_tb_expedisi_penerimaan_riwayat`) THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Source count changed tb_expedisi_penerimaan_riwayat; stop writes and rebuild backup'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='bkp_hrdga_20261203_tb_gbrupload_cheklist') <> 1 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Missing backup tb_gbrupload_cheklist'; END IF;
IF (SELECT COUNT(*) FROM `tb_gbrupload_cheklist`) <> (SELECT COUNT(*) FROM `bkp_hrdga_20261203_tb_gbrupload_cheklist`) THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Source count changed tb_gbrupload_cheklist; stop writes and rebuild backup'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='bkp_hrdga_20261203_tb_issue') <> 1 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Missing backup tb_issue'; END IF;
IF (SELECT COUNT(*) FROM `tb_issue`) <> (SELECT COUNT(*) FROM `bkp_hrdga_20261203_tb_issue`) THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Source count changed tb_issue; stop writes and rebuild backup'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='bkp_hrdga_20261203_tb_karyawan_keluarmasuk') <> 1 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Missing backup tb_karyawan_keluarmasuk'; END IF;
IF (SELECT COUNT(*) FROM `tb_karyawan_keluarmasuk`) <> (SELECT COUNT(*) FROM `bkp_hrdga_20261203_tb_karyawan_keluarmasuk`) THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Source count changed tb_karyawan_keluarmasuk; stop writes and rebuild backup'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='bkp_hrdga_20261203_tb_lap_distribusi') <> 1 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Missing backup tb_lap_distribusi'; END IF;
IF (SELECT COUNT(*) FROM `tb_lap_distribusi`) <> (SELECT COUNT(*) FROM `bkp_hrdga_20261203_tb_lap_distribusi`) THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Source count changed tb_lap_distribusi; stop writes and rebuild backup'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='bkp_hrdga_20261203_tb_op_driver') <> 1 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Missing backup tb_op_driver'; END IF;
IF (SELECT COUNT(*) FROM `tb_op_driver`) <> (SELECT COUNT(*) FROM `bkp_hrdga_20261203_tb_op_driver`) THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Source count changed tb_op_driver; stop writes and rebuild backup'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='bkp_hrdga_20261203_tb_op_helper') <> 1 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Missing backup tb_op_helper'; END IF;
IF (SELECT COUNT(*) FROM `tb_op_helper`) <> (SELECT COUNT(*) FROM `bkp_hrdga_20261203_tb_op_helper`) THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Source count changed tb_op_helper; stop writes and rebuild backup'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='bkp_hrdga_20261203_tb_op_plat') <> 1 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Missing backup tb_op_plat'; END IF;
IF (SELECT COUNT(*) FROM `tb_op_plat`) <> (SELECT COUNT(*) FROM `bkp_hrdga_20261203_tb_op_plat`) THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Source count changed tb_op_plat; stop writes and rebuild backup'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='bkp_hrdga_20261203_tb_order_tracking_driver') <> 1 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Missing backup tb_order_tracking_driver'; END IF;
IF (SELECT COUNT(*) FROM `tb_order_tracking_driver`) <> (SELECT COUNT(*) FROM `bkp_hrdga_20261203_tb_order_tracking_driver`) THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Source count changed tb_order_tracking_driver; stop writes and rebuild backup'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='bkp_hrdga_20261203_tb_service_truk') <> 1 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Missing backup tb_service_truk'; END IF;
IF (SELECT COUNT(*) FROM `tb_service_truk`) <> (SELECT COUNT(*) FROM `bkp_hrdga_20261203_tb_service_truk`) THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Source count changed tb_service_truk; stop writes and rebuild backup'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='bkp_hrdga_20261203_tb_tamu') <> 1 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Missing backup tb_tamu'; END IF;
IF (SELECT COUNT(*) FROM `tb_tamu`) <> (SELECT COUNT(*) FROM `bkp_hrdga_20261203_tb_tamu`) THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Source count changed tb_tamu; stop writes and rebuild backup'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='bkp_hrdga_20261203_tb_tamu_lby') <> 1 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Missing backup tb_tamu_lby'; END IF;
IF (SELECT COUNT(*) FROM `tb_tamu_lby`) <> (SELECT COUNT(*) FROM `bkp_hrdga_20261203_tb_tamu_lby`) THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Source count changed tb_tamu_lby; stop writes and rebuild backup'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='bkp_hrdga_20261203_tb_terima_paket') <> 1 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Missing backup tb_terima_paket'; END IF;
IF (SELECT COUNT(*) FROM `tb_terima_paket`) <> (SELECT COUNT(*) FROM `bkp_hrdga_20261203_tb_terima_paket`) THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Source count changed tb_terima_paket; stop writes and rebuild backup'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='bkp_hrdga_20261203_tb_tmp_lap_distribusi') <> 1 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Missing backup tb_tmp_lap_distribusi'; END IF;
IF (SELECT COUNT(*) FROM `tb_tmp_lap_distribusi`) <> (SELECT COUNT(*) FROM `bkp_hrdga_20261203_tb_tmp_lap_distribusi`) THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Source count changed tb_tmp_lap_distribusi; stop writes and rebuild backup'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='bkp_hrdga_20261203_tb_user') <> 1 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Missing backup tb_user'; END IF;
IF (SELECT COUNT(*) FROM `tb_user`) <> (SELECT COUNT(*) FROM `bkp_hrdga_20261203_tb_user`) THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Source count changed tb_user; stop writes and rebuild backup'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='hrdga_checklist_kendaraan') <> 0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Target exists hrdga_checklist_kendaraan; do not overwrite'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='hrdga_checklist_kendaraan_detail') <> 0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Target exists hrdga_checklist_kendaraan_detail; do not overwrite'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='hrdga_checkup_mekanik') <> 0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Target exists hrdga_checkup_mekanik; do not overwrite'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='hrdga_checkup_mekanik_detail') <> 0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Target exists hrdga_checkup_mekanik_detail; do not overwrite'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='hrdga_checkup_mekanik_kategori') <> 0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Target exists hrdga_checkup_mekanik_kategori; do not overwrite'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='hrdga_checkup_mekanik_kategori_detail') <> 0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Target exists hrdga_checkup_mekanik_kategori_detail; do not overwrite'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='hrdga_checkup_mekanik_kategori_foto') <> 0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Target exists hrdga_checkup_mekanik_kategori_foto; do not overwrite'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='hrdga_det_tracking_driver') <> 0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Target exists hrdga_det_tracking_driver; do not overwrite'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='hrdga_expedisi') <> 0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Target exists hrdga_expedisi; do not overwrite'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='hrdga_expedisi_penerimaan_riwayat') <> 0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Target exists hrdga_expedisi_penerimaan_riwayat; do not overwrite'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='hrdga_gbrupload_cheklist') <> 0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Target exists hrdga_gbrupload_cheklist; do not overwrite'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='hrdga_issue') <> 0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Target exists hrdga_issue; do not overwrite'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='hrdga_karyawan_keluarmasuk') <> 0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Target exists hrdga_karyawan_keluarmasuk; do not overwrite'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='hrdga_lap_distribusi') <> 0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Target exists hrdga_lap_distribusi; do not overwrite'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='hrdga_op_driver') <> 0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Target exists hrdga_op_driver; do not overwrite'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='hrdga_op_helper') <> 0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Target exists hrdga_op_helper; do not overwrite'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='hrdga_op_plat') <> 0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Target exists hrdga_op_plat; do not overwrite'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='hrdga_order_tracking_driver') <> 0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Target exists hrdga_order_tracking_driver; do not overwrite'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='hrdga_service_truk') <> 0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Target exists hrdga_service_truk; do not overwrite'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='hrdga_tamu') <> 0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Target exists hrdga_tamu; do not overwrite'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='hrdga_tamu_lby') <> 0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Target exists hrdga_tamu_lby; do not overwrite'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='hrdga_terima_paket') <> 0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Target exists hrdga_terima_paket; do not overwrite'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='hrdga_tmp_lap_distribusi') <> 0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Target exists hrdga_tmp_lap_distribusi; do not overwrite'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='hrdga_driver_pending') <> 0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Target exists hrdga_driver_pending; do not overwrite'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='hrdga_docsdig_access') <> 0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Target exists hrdga_docsdig_access; do not overwrite'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='hrdga_docsdig_audit') <> 0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Target exists hrdga_docsdig_audit; do not overwrite'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='hrdga_docsdig_documents') <> 0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Target exists hrdga_docsdig_documents; do not overwrite'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='hrdga_docsdig_reminder_reads') <> 0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Target exists hrdga_docsdig_reminder_reads; do not overwrite'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='hrdga_users') <> 0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Target exists hrdga_users; do not overwrite'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='hrdga_user') <> 0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Target exists hrdga_user; do not overwrite'; END IF;
CREATE TABLE `hrdga_users` LIKE `tb_user`;
INSERT INTO `hrdga_users` SELECT * FROM `tb_user`;
RENAME TABLE
`tb_checklist_kendaraan` TO `hrdga_checklist_kendaraan`,
`tb_checklist_kendaraan_detail` TO `hrdga_checklist_kendaraan_detail`,
`tb_checkup_mekanik` TO `hrdga_checkup_mekanik`,
`tb_checkup_mekanik_detail` TO `hrdga_checkup_mekanik_detail`,
`tb_checkup_mekanik_kategori` TO `hrdga_checkup_mekanik_kategori`,
`tb_checkup_mekanik_kategori_detail` TO `hrdga_checkup_mekanik_kategori_detail`,
`tb_checkup_mekanik_kategori_foto` TO `hrdga_checkup_mekanik_kategori_foto`,
`tb_det_tracking_driver` TO `hrdga_det_tracking_driver`,
`tb_expedisi` TO `hrdga_expedisi`,
`tb_expedisi_penerimaan_riwayat` TO `hrdga_expedisi_penerimaan_riwayat`,
`tb_gbrupload_cheklist` TO `hrdga_gbrupload_cheklist`,
`tb_issue` TO `hrdga_issue`,
`tb_karyawan_keluarmasuk` TO `hrdga_karyawan_keluarmasuk`,
`tb_lap_distribusi` TO `hrdga_lap_distribusi`,
`tb_op_driver` TO `hrdga_op_driver`,
`tb_op_helper` TO `hrdga_op_helper`,
`tb_op_plat` TO `hrdga_op_plat`,
`tb_order_tracking_driver` TO `hrdga_order_tracking_driver`,
`tb_service_truk` TO `hrdga_service_truk`,
`tb_tamu` TO `hrdga_tamu`,
`tb_tamu_lby` TO `hrdga_tamu_lby`,
`tb_terima_paket` TO `hrdga_terima_paket`,
`tb_tmp_lap_distribusi` TO `hrdga_tmp_lap_distribusi`;
ALTER TABLE `hrdga_op_plat` CONVERT TO CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
ALTER TABLE `hrdga_op_driver` CONVERT TO CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
ALTER TABLE `hrdga_op_helper` CONVERT TO CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
ALTER TABLE `hrdga_order_tracking_driver` CONVERT TO CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
ALTER TABLE `hrdga_det_tracking_driver` CONVERT TO CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
ALTER TABLE `hrdga_tmp_lap_distribusi` CONVERT TO CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
IF (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='hrdga_op_driver' AND COLUMN_NAME='no_urut_hr_i') = 0 THEN ALTER TABLE hrdga_op_driver ADD COLUMN no_urut_hr_i INT(12) NOT NULL DEFAULT 0; END IF;
CREATE TABLE `hrdga_driver_pending` (
  `id` int(12) NOT NULL AUTO_INCREMENT,
  `kd_deliveri` varchar(25) NOT NULL,
  `tgl_jalan` text NOT NULL,
  `kd_driver` varchar(25) NOT NULL,
  `kd_truk` varchar(25) NOT NULL,
  `destinasi` text NOT NULL,
  `nm_toko` text NOT NULL,
  `note_pending` text NOT NULL,
  PRIMARY KEY (`id`)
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
CREATE TABLE `hrdga_docsdig_reminder_reads` (
  `document_id` int(10) unsigned NOT NULL,
  `user_id` int(11) NOT NULL,
  `occurrence` char(64) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  PRIMARY KEY (`document_id`,`user_id`),
  KEY `hrdga_docsdig_read_user` (`user_id`),
  CONSTRAINT `hrdga_docsdig_read_document` FOREIGN KEY (`document_id`) REFERENCES `hrdga_docsdig_documents` (`id`) ON DELETE CASCADE,
  CONSTRAINT `hrdga_docsdig_read_user` FOREIGN KEY (`user_id`) REFERENCES `hrdga_users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
CREATE ALGORITHM=MERGE SQL SECURITY INVOKER VIEW `hrdga_user` AS SELECT * FROM `hrdga_users`;

END$$
CALL `hrdga_20261203_migrate`()$$
DROP PROCEDURE `hrdga_20261203_migrate`$$
DELIMITER ;

USE `u676129830_karismaerp`;
SELECT 'hrdga_checklist_kendaraan' AS table_name, (SELECT COUNT(*) FROM `hrdga_checklist_kendaraan`) AS migrated_rows, (SELECT COUNT(*) FROM `bkp_hrdga_20261203_tb_checklist_kendaraan`) AS backup_rows;
SELECT 'hrdga_checklist_kendaraan_detail' AS table_name, (SELECT COUNT(*) FROM `hrdga_checklist_kendaraan_detail`) AS migrated_rows, (SELECT COUNT(*) FROM `bkp_hrdga_20261203_tb_checklist_kendaraan_detail`) AS backup_rows;
SELECT 'hrdga_checkup_mekanik' AS table_name, (SELECT COUNT(*) FROM `hrdga_checkup_mekanik`) AS migrated_rows, (SELECT COUNT(*) FROM `bkp_hrdga_20261203_tb_checkup_mekanik`) AS backup_rows;
SELECT 'hrdga_checkup_mekanik_detail' AS table_name, (SELECT COUNT(*) FROM `hrdga_checkup_mekanik_detail`) AS migrated_rows, (SELECT COUNT(*) FROM `bkp_hrdga_20261203_tb_checkup_mekanik_detail`) AS backup_rows;
SELECT 'hrdga_checkup_mekanik_kategori' AS table_name, (SELECT COUNT(*) FROM `hrdga_checkup_mekanik_kategori`) AS migrated_rows, (SELECT COUNT(*) FROM `bkp_hrdga_20261203_tb_checkup_mekanik_kategori`) AS backup_rows;
SELECT 'hrdga_checkup_mekanik_kategori_detail' AS table_name, (SELECT COUNT(*) FROM `hrdga_checkup_mekanik_kategori_detail`) AS migrated_rows, (SELECT COUNT(*) FROM `bkp_hrdga_20261203_tb_checkup_mekanik_kategori_detail`) AS backup_rows;
SELECT 'hrdga_checkup_mekanik_kategori_foto' AS table_name, (SELECT COUNT(*) FROM `hrdga_checkup_mekanik_kategori_foto`) AS migrated_rows, (SELECT COUNT(*) FROM `bkp_hrdga_20261203_tb_checkup_mekanik_kategori_foto`) AS backup_rows;
SELECT 'hrdga_det_tracking_driver' AS table_name, (SELECT COUNT(*) FROM `hrdga_det_tracking_driver`) AS migrated_rows, (SELECT COUNT(*) FROM `bkp_hrdga_20261203_tb_det_tracking_driver`) AS backup_rows;
SELECT 'hrdga_expedisi' AS table_name, (SELECT COUNT(*) FROM `hrdga_expedisi`) AS migrated_rows, (SELECT COUNT(*) FROM `bkp_hrdga_20261203_tb_expedisi`) AS backup_rows;
SELECT 'hrdga_expedisi_penerimaan_riwayat' AS table_name, (SELECT COUNT(*) FROM `hrdga_expedisi_penerimaan_riwayat`) AS migrated_rows, (SELECT COUNT(*) FROM `bkp_hrdga_20261203_tb_expedisi_penerimaan_riwayat`) AS backup_rows;
SELECT 'hrdga_gbrupload_cheklist' AS table_name, (SELECT COUNT(*) FROM `hrdga_gbrupload_cheklist`) AS migrated_rows, (SELECT COUNT(*) FROM `bkp_hrdga_20261203_tb_gbrupload_cheklist`) AS backup_rows;
SELECT 'hrdga_issue' AS table_name, (SELECT COUNT(*) FROM `hrdga_issue`) AS migrated_rows, (SELECT COUNT(*) FROM `bkp_hrdga_20261203_tb_issue`) AS backup_rows;
SELECT 'hrdga_karyawan_keluarmasuk' AS table_name, (SELECT COUNT(*) FROM `hrdga_karyawan_keluarmasuk`) AS migrated_rows, (SELECT COUNT(*) FROM `bkp_hrdga_20261203_tb_karyawan_keluarmasuk`) AS backup_rows;
SELECT 'hrdga_lap_distribusi' AS table_name, (SELECT COUNT(*) FROM `hrdga_lap_distribusi`) AS migrated_rows, (SELECT COUNT(*) FROM `bkp_hrdga_20261203_tb_lap_distribusi`) AS backup_rows;
SELECT 'hrdga_op_driver' AS table_name, (SELECT COUNT(*) FROM `hrdga_op_driver`) AS migrated_rows, (SELECT COUNT(*) FROM `bkp_hrdga_20261203_tb_op_driver`) AS backup_rows;
SELECT 'hrdga_op_helper' AS table_name, (SELECT COUNT(*) FROM `hrdga_op_helper`) AS migrated_rows, (SELECT COUNT(*) FROM `bkp_hrdga_20261203_tb_op_helper`) AS backup_rows;
SELECT 'hrdga_op_plat' AS table_name, (SELECT COUNT(*) FROM `hrdga_op_plat`) AS migrated_rows, (SELECT COUNT(*) FROM `bkp_hrdga_20261203_tb_op_plat`) AS backup_rows;
SELECT 'hrdga_order_tracking_driver' AS table_name, (SELECT COUNT(*) FROM `hrdga_order_tracking_driver`) AS migrated_rows, (SELECT COUNT(*) FROM `bkp_hrdga_20261203_tb_order_tracking_driver`) AS backup_rows;
SELECT 'hrdga_service_truk' AS table_name, (SELECT COUNT(*) FROM `hrdga_service_truk`) AS migrated_rows, (SELECT COUNT(*) FROM `bkp_hrdga_20261203_tb_service_truk`) AS backup_rows;
SELECT 'hrdga_tamu' AS table_name, (SELECT COUNT(*) FROM `hrdga_tamu`) AS migrated_rows, (SELECT COUNT(*) FROM `bkp_hrdga_20261203_tb_tamu`) AS backup_rows;
SELECT 'hrdga_tamu_lby' AS table_name, (SELECT COUNT(*) FROM `hrdga_tamu_lby`) AS migrated_rows, (SELECT COUNT(*) FROM `bkp_hrdga_20261203_tb_tamu_lby`) AS backup_rows;
SELECT 'hrdga_terima_paket' AS table_name, (SELECT COUNT(*) FROM `hrdga_terima_paket`) AS migrated_rows, (SELECT COUNT(*) FROM `bkp_hrdga_20261203_tb_terima_paket`) AS backup_rows;
SELECT 'hrdga_tmp_lap_distribusi' AS table_name, (SELECT COUNT(*) FROM `hrdga_tmp_lap_distribusi`) AS migrated_rows, (SELECT COUNT(*) FROM `bkp_hrdga_20261203_tb_tmp_lap_distribusi`) AS backup_rows;
SELECT (SELECT COUNT(*) FROM tb_user) AS source_users, (SELECT COUNT(*) FROM hrdga_users) AS copied_users, (SELECT COUNT(*) FROM hrdga_user) AS compatibility_view_users;
SELECT COUNT(*) AS mismatched_account_rows FROM tb_user s LEFT JOIN hrdga_users d ON d.id=s.id WHERE d.id IS NULL OR NOT(d.username <=> s.username) OR NOT(d.password <=> s.password) OR NOT(d.akses_lv <=> s.akses_lv) OR NOT(d.departemen <=> s.departemen);
SELECT COUNT(*) AS tb_users_untouched_rows FROM tb_users;
