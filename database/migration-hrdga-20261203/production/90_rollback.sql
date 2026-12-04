-- Generated for u676129830_karismaerp. Stop application writes; execute without --force.
USE `u676129830_karismaerp`;
DELIMITER $$
CREATE PROCEDURE `hrdga_20261203_rollback`()
BEGIN
DECLARE EXIT HANDLER FOR SQLEXCEPTION BEGIN ROLLBACK; RESIGNAL; END;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='tb_checklist_kendaraan') <> 0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Original name occupied tb_checklist_kendaraan'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='hrdga_checklist_kendaraan') <> 1 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Missing migrated table hrdga_checklist_kendaraan'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='tb_checklist_kendaraan_detail') <> 0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Original name occupied tb_checklist_kendaraan_detail'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='hrdga_checklist_kendaraan_detail') <> 1 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Missing migrated table hrdga_checklist_kendaraan_detail'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='tb_checkup_mekanik') <> 0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Original name occupied tb_checkup_mekanik'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='hrdga_checkup_mekanik') <> 1 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Missing migrated table hrdga_checkup_mekanik'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='tb_checkup_mekanik_detail') <> 0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Original name occupied tb_checkup_mekanik_detail'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='hrdga_checkup_mekanik_detail') <> 1 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Missing migrated table hrdga_checkup_mekanik_detail'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='tb_checkup_mekanik_kategori') <> 0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Original name occupied tb_checkup_mekanik_kategori'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='hrdga_checkup_mekanik_kategori') <> 1 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Missing migrated table hrdga_checkup_mekanik_kategori'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='tb_checkup_mekanik_kategori_detail') <> 0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Original name occupied tb_checkup_mekanik_kategori_detail'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='hrdga_checkup_mekanik_kategori_detail') <> 1 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Missing migrated table hrdga_checkup_mekanik_kategori_detail'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='tb_checkup_mekanik_kategori_foto') <> 0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Original name occupied tb_checkup_mekanik_kategori_foto'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='hrdga_checkup_mekanik_kategori_foto') <> 1 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Missing migrated table hrdga_checkup_mekanik_kategori_foto'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='tb_det_tracking_driver') <> 0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Original name occupied tb_det_tracking_driver'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='hrdga_det_tracking_driver') <> 1 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Missing migrated table hrdga_det_tracking_driver'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='tb_expedisi') <> 0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Original name occupied tb_expedisi'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='hrdga_expedisi') <> 1 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Missing migrated table hrdga_expedisi'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='tb_expedisi_penerimaan_riwayat') <> 0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Original name occupied tb_expedisi_penerimaan_riwayat'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='hrdga_expedisi_penerimaan_riwayat') <> 1 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Missing migrated table hrdga_expedisi_penerimaan_riwayat'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='tb_gbrupload_cheklist') <> 0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Original name occupied tb_gbrupload_cheklist'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='hrdga_gbrupload_cheklist') <> 1 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Missing migrated table hrdga_gbrupload_cheklist'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='tb_issue') <> 0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Original name occupied tb_issue'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='hrdga_issue') <> 1 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Missing migrated table hrdga_issue'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='tb_karyawan_keluarmasuk') <> 0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Original name occupied tb_karyawan_keluarmasuk'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='hrdga_karyawan_keluarmasuk') <> 1 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Missing migrated table hrdga_karyawan_keluarmasuk'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='tb_lap_distribusi') <> 0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Original name occupied tb_lap_distribusi'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='hrdga_lap_distribusi') <> 1 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Missing migrated table hrdga_lap_distribusi'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='tb_op_driver') <> 0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Original name occupied tb_op_driver'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='hrdga_op_driver') <> 1 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Missing migrated table hrdga_op_driver'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='tb_op_helper') <> 0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Original name occupied tb_op_helper'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='hrdga_op_helper') <> 1 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Missing migrated table hrdga_op_helper'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='tb_op_plat') <> 0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Original name occupied tb_op_plat'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='hrdga_op_plat') <> 1 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Missing migrated table hrdga_op_plat'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='tb_order_tracking_driver') <> 0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Original name occupied tb_order_tracking_driver'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='hrdga_order_tracking_driver') <> 1 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Missing migrated table hrdga_order_tracking_driver'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='tb_service_truk') <> 0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Original name occupied tb_service_truk'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='hrdga_service_truk') <> 1 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Missing migrated table hrdga_service_truk'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='tb_tamu') <> 0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Original name occupied tb_tamu'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='hrdga_tamu') <> 1 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Missing migrated table hrdga_tamu'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='tb_tamu_lby') <> 0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Original name occupied tb_tamu_lby'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='hrdga_tamu_lby') <> 1 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Missing migrated table hrdga_tamu_lby'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='tb_terima_paket') <> 0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Original name occupied tb_terima_paket'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='hrdga_terima_paket') <> 1 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Missing migrated table hrdga_terima_paket'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='tb_tmp_lap_distribusi') <> 0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Original name occupied tb_tmp_lap_distribusi'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='hrdga_tmp_lap_distribusi') <> 1 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Missing migrated table hrdga_tmp_lap_distribusi'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='hrdga_users') <> 1 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Missing hrdga_users; inspect partial migration'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='rb_20261203_hrdga_users') <> 0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Rollback archive already exists rb_20261203_hrdga_users'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='hrdga_driver_pending') <> 1 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Missing hrdga_driver_pending; inspect partial migration'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='rb_20261203_hrdga_driver_pending') <> 0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Rollback archive already exists rb_20261203_hrdga_driver_pending'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='hrdga_docsdig_access') <> 1 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Missing hrdga_docsdig_access; inspect partial migration'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='rb_20261203_hrdga_docsdig_access') <> 0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Rollback archive already exists rb_20261203_hrdga_docsdig_access'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='hrdga_docsdig_audit') <> 1 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Missing hrdga_docsdig_audit; inspect partial migration'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='rb_20261203_hrdga_docsdig_audit') <> 0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Rollback archive already exists rb_20261203_hrdga_docsdig_audit'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='hrdga_docsdig_documents') <> 1 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Missing hrdga_docsdig_documents; inspect partial migration'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='rb_20261203_hrdga_docsdig_documents') <> 0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Rollback archive already exists rb_20261203_hrdga_docsdig_documents'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='hrdga_docsdig_reminder_reads') <> 1 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Missing hrdga_docsdig_reminder_reads; inspect partial migration'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='rb_20261203_hrdga_docsdig_reminder_reads') <> 0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Rollback archive already exists rb_20261203_hrdga_docsdig_reminder_reads'; END IF;
IF (SELECT COUNT(*) FROM information_schema.VIEWS WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='hrdga_user') <> 1 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Expected compatibility view missing; stop'; END IF;
DROP VIEW `hrdga_user`;
RENAME TABLE
`hrdga_checklist_kendaraan` TO `tb_checklist_kendaraan`,
`hrdga_checklist_kendaraan_detail` TO `tb_checklist_kendaraan_detail`,
`hrdga_checkup_mekanik` TO `tb_checkup_mekanik`,
`hrdga_checkup_mekanik_detail` TO `tb_checkup_mekanik_detail`,
`hrdga_checkup_mekanik_kategori` TO `tb_checkup_mekanik_kategori`,
`hrdga_checkup_mekanik_kategori_detail` TO `tb_checkup_mekanik_kategori_detail`,
`hrdga_checkup_mekanik_kategori_foto` TO `tb_checkup_mekanik_kategori_foto`,
`hrdga_det_tracking_driver` TO `tb_det_tracking_driver`,
`hrdga_expedisi` TO `tb_expedisi`,
`hrdga_expedisi_penerimaan_riwayat` TO `tb_expedisi_penerimaan_riwayat`,
`hrdga_gbrupload_cheklist` TO `tb_gbrupload_cheklist`,
`hrdga_issue` TO `tb_issue`,
`hrdga_karyawan_keluarmasuk` TO `tb_karyawan_keluarmasuk`,
`hrdga_lap_distribusi` TO `tb_lap_distribusi`,
`hrdga_op_driver` TO `tb_op_driver`,
`hrdga_op_helper` TO `tb_op_helper`,
`hrdga_op_plat` TO `tb_op_plat`,
`hrdga_order_tracking_driver` TO `tb_order_tracking_driver`,
`hrdga_service_truk` TO `tb_service_truk`,
`hrdga_tamu` TO `tb_tamu`,
`hrdga_tamu_lby` TO `tb_tamu_lby`,
`hrdga_terima_paket` TO `tb_terima_paket`,
`hrdga_tmp_lap_distribusi` TO `tb_tmp_lap_distribusi`,
`hrdga_users` TO `rb_20261203_hrdga_users`,
`hrdga_driver_pending` TO `rb_20261203_hrdga_driver_pending`,
`hrdga_docsdig_access` TO `rb_20261203_hrdga_docsdig_access`,
`hrdga_docsdig_audit` TO `rb_20261203_hrdga_docsdig_audit`,
`hrdga_docsdig_documents` TO `rb_20261203_hrdga_docsdig_documents`,
`hrdga_docsdig_reminder_reads` TO `rb_20261203_hrdga_docsdig_reminder_reads`;

END$$
CALL `hrdga_20261203_rollback`()$$
DROP PROCEDURE `hrdga_20261203_rollback`$$
DELIMITER ;
