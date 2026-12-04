USE `u676129830_karismaerp`;
DELIMITER $$
CREATE PROCEDURE pos_20261203_copy_rollback()
BEGIN
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='hrdga_users')<>1 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Expected POS table missing; inspect partial installation'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='rb_pos_20261203_users')<>0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Rollback archive name already exists'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='hrdga_checklist_kendaraan')<>1 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Expected POS table missing; inspect partial installation'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='rb_pos_20261203_checklist_kendaraan')<>0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Rollback archive name already exists'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='hrdga_checklist_kendaraan_detail')<>1 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Expected POS table missing; inspect partial installation'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='rb_pos_20261203_checklist_kendaraan_detail')<>0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Rollback archive name already exists'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='hrdga_checkup_mekanik')<>1 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Expected POS table missing; inspect partial installation'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='rb_pos_20261203_checkup_mekanik')<>0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Rollback archive name already exists'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='hrdga_checkup_mekanik_detail')<>1 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Expected POS table missing; inspect partial installation'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='rb_pos_20261203_checkup_mekanik_detail')<>0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Rollback archive name already exists'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='hrdga_checkup_mekanik_kategori')<>1 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Expected POS table missing; inspect partial installation'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='rb_pos_20261203_checkup_mekanik_kategori')<>0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Rollback archive name already exists'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='hrdga_checkup_mekanik_kategori_detail')<>1 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Expected POS table missing; inspect partial installation'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='rb_pos_20261203_checkup_mekanik_kategori_detail')<>0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Rollback archive name already exists'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='hrdga_checkup_mekanik_kategori_foto')<>1 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Expected POS table missing; inspect partial installation'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='rb_pos_20261203_checkup_mekanik_kategori_foto')<>0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Rollback archive name already exists'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='hrdga_det_tracking_driver')<>1 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Expected POS table missing; inspect partial installation'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='rb_pos_20261203_det_tracking_driver')<>0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Rollback archive name already exists'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='hrdga_expedisi')<>1 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Expected POS table missing; inspect partial installation'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='rb_pos_20261203_expedisi')<>0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Rollback archive name already exists'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='hrdga_expedisi_penerimaan_riwayat')<>1 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Expected POS table missing; inspect partial installation'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='rb_pos_20261203_expedisi_penerimaan_riwayat')<>0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Rollback archive name already exists'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='hrdga_gbrupload_cheklist')<>1 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Expected POS table missing; inspect partial installation'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='rb_pos_20261203_gbrupload_cheklist')<>0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Rollback archive name already exists'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='hrdga_issue')<>1 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Expected POS table missing; inspect partial installation'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='rb_pos_20261203_issue')<>0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Rollback archive name already exists'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='hrdga_karyawan_keluarmasuk')<>1 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Expected POS table missing; inspect partial installation'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='rb_pos_20261203_karyawan_keluarmasuk')<>0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Rollback archive name already exists'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='hrdga_lap_distribusi')<>1 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Expected POS table missing; inspect partial installation'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='rb_pos_20261203_lap_distribusi')<>0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Rollback archive name already exists'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='hrdga_op_driver')<>1 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Expected POS table missing; inspect partial installation'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='rb_pos_20261203_op_driver')<>0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Rollback archive name already exists'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='hrdga_op_helper')<>1 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Expected POS table missing; inspect partial installation'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='rb_pos_20261203_op_helper')<>0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Rollback archive name already exists'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='hrdga_op_plat')<>1 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Expected POS table missing; inspect partial installation'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='rb_pos_20261203_op_plat')<>0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Rollback archive name already exists'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='hrdga_order_tracking_driver')<>1 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Expected POS table missing; inspect partial installation'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='rb_pos_20261203_order_tracking_driver')<>0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Rollback archive name already exists'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='hrdga_service_truk')<>1 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Expected POS table missing; inspect partial installation'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='rb_pos_20261203_service_truk')<>0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Rollback archive name already exists'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='hrdga_tamu')<>1 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Expected POS table missing; inspect partial installation'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='rb_pos_20261203_tamu')<>0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Rollback archive name already exists'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='hrdga_tamu_lby')<>1 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Expected POS table missing; inspect partial installation'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='rb_pos_20261203_tamu_lby')<>0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Rollback archive name already exists'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='hrdga_terima_paket')<>1 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Expected POS table missing; inspect partial installation'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='rb_pos_20261203_terima_paket')<>0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Rollback archive name already exists'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='hrdga_tmp_lap_distribusi')<>1 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Expected POS table missing; inspect partial installation'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='rb_pos_20261203_tmp_lap_distribusi')<>0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Rollback archive name already exists'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='hrdga_driver_pending')<>1 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Expected POS table missing; inspect partial installation'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='rb_pos_20261203_driver_pending')<>0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Rollback archive name already exists'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='hrdga_docsdig_documents')<>1 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Expected POS table missing; inspect partial installation'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='rb_pos_20261203_docsdig_documents')<>0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Rollback archive name already exists'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='hrdga_docsdig_access')<>1 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Expected POS table missing; inspect partial installation'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='rb_pos_20261203_docsdig_access')<>0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Rollback archive name already exists'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='hrdga_docsdig_audit')<>1 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Expected POS table missing; inspect partial installation'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='rb_pos_20261203_docsdig_audit')<>0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Rollback archive name already exists'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='hrdga_docsdig_reminder_reads')<>1 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Expected POS table missing; inspect partial installation'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='rb_pos_20261203_docsdig_reminder_reads')<>0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Rollback archive name already exists'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='hrdga_sso_identity')<>1 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Expected POS table missing; inspect partial installation'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='rb_pos_20261203_sso_identity')<>0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Rollback archive name already exists'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='hrdga_login_log')<>1 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Expected POS table missing; inspect partial installation'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='rb_pos_20261203_login_log')<>0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Rollback archive name already exists'; END IF;
IF (SELECT COUNT(*) FROM information_schema.VIEWS WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='hrdga_user')<>1 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Expected compatibility view missing'; END IF;

DROP VIEW hrdga_user;
RENAME TABLE
`hrdga_users` TO `rb_pos_20261203_users`,
`hrdga_checklist_kendaraan` TO `rb_pos_20261203_checklist_kendaraan`,
`hrdga_checklist_kendaraan_detail` TO `rb_pos_20261203_checklist_kendaraan_detail`,
`hrdga_checkup_mekanik` TO `rb_pos_20261203_checkup_mekanik`,
`hrdga_checkup_mekanik_detail` TO `rb_pos_20261203_checkup_mekanik_detail`,
`hrdga_checkup_mekanik_kategori` TO `rb_pos_20261203_checkup_mekanik_kategori`,
`hrdga_checkup_mekanik_kategori_detail` TO `rb_pos_20261203_checkup_mekanik_kategori_detail`,
`hrdga_checkup_mekanik_kategori_foto` TO `rb_pos_20261203_checkup_mekanik_kategori_foto`,
`hrdga_det_tracking_driver` TO `rb_pos_20261203_det_tracking_driver`,
`hrdga_expedisi` TO `rb_pos_20261203_expedisi`,
`hrdga_expedisi_penerimaan_riwayat` TO `rb_pos_20261203_expedisi_penerimaan_riwayat`,
`hrdga_gbrupload_cheklist` TO `rb_pos_20261203_gbrupload_cheklist`,
`hrdga_issue` TO `rb_pos_20261203_issue`,
`hrdga_karyawan_keluarmasuk` TO `rb_pos_20261203_karyawan_keluarmasuk`,
`hrdga_lap_distribusi` TO `rb_pos_20261203_lap_distribusi`,
`hrdga_op_driver` TO `rb_pos_20261203_op_driver`,
`hrdga_op_helper` TO `rb_pos_20261203_op_helper`,
`hrdga_op_plat` TO `rb_pos_20261203_op_plat`,
`hrdga_order_tracking_driver` TO `rb_pos_20261203_order_tracking_driver`,
`hrdga_service_truk` TO `rb_pos_20261203_service_truk`,
`hrdga_tamu` TO `rb_pos_20261203_tamu`,
`hrdga_tamu_lby` TO `rb_pos_20261203_tamu_lby`,
`hrdga_terima_paket` TO `rb_pos_20261203_terima_paket`,
`hrdga_tmp_lap_distribusi` TO `rb_pos_20261203_tmp_lap_distribusi`,
`hrdga_driver_pending` TO `rb_pos_20261203_driver_pending`,
`hrdga_docsdig_documents` TO `rb_pos_20261203_docsdig_documents`,
`hrdga_docsdig_access` TO `rb_pos_20261203_docsdig_access`,
`hrdga_docsdig_audit` TO `rb_pos_20261203_docsdig_audit`,
`hrdga_docsdig_reminder_reads` TO `rb_pos_20261203_docsdig_reminder_reads`,
`hrdga_sso_identity` TO `rb_pos_20261203_sso_identity`,
`hrdga_login_log` TO `rb_pos_20261203_login_log`;
END$$
CALL pos_20261203_copy_rollback()$$
DROP PROCEDURE pos_20261203_copy_rollback$$
DELIMITER ;
