-- POS SECURITY: COPY ONLY, no RENAME/ALTER/UPDATE/DELETE on production existing tables.
-- Data comes from production source tables, never from local development rows.
-- Maintenance + full backup required. Import whole file through phpMyAdmin.
USE `u676129830_karismaerp`;
DELIMITER $$
CREATE PROCEDURE pos_20261203_copy_install()
BEGIN
DECLARE old_sql_mode TEXT;
DECLARE old_group_concat BIGINT;
DECLARE EXIT HANDLER FOR SQLEXCEPTION
BEGIN
 ROLLBACK;
 SET SESSION sql_mode=old_sql_mode;
 SET SESSION group_concat_max_len=old_group_concat;
 RESIGNAL;
END;
SET old_sql_mode=@@SESSION.sql_mode;
SET old_group_concat=@@SESSION.group_concat_max_len;
SET SESSION sql_mode=CONCAT_WS(',',NULLIF(@@SESSION.sql_mode,''),'STRICT_ALL_TABLES');
SET SESSION group_concat_max_len=65535;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='tb_user' AND ENGINE='InnoDB' AND TABLE_TYPE='BASE TABLE')<>1 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Source tb_user must be InnoDB table'; END IF;
IF (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='tb_user' AND COLUMN_NAME='id' AND DATA_TYPE='int' AND COLUMN_TYPE NOT LIKE '%unsigned%' AND COLUMN_KEY='PRI')<>1 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Source tb_user.id must be signed INT primary key'; END IF;
IF (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='tb_user' AND COLUMN_NAME IN ('username','password','akses_lv','departemen','nama_user','kode_user'))<>6 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Source account fields incompatible'; END IF;
IF (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='tb_user' AND EXTRA LIKE '%GENERATED%')<>0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Generated account columns require manual mapping'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='hrdga_checklist_kendaraan')<>0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Destination exists: hrdga_checklist_kendaraan; no existing data will be modified'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='hrdga_checklist_kendaraan_detail')<>0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Destination exists: hrdga_checklist_kendaraan_detail; no existing data will be modified'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='hrdga_checkup_mekanik')<>0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Destination exists: hrdga_checkup_mekanik; no existing data will be modified'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='hrdga_checkup_mekanik_detail')<>0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Destination exists: hrdga_checkup_mekanik_detail; no existing data will be modified'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='hrdga_checkup_mekanik_kategori')<>0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Destination exists: hrdga_checkup_mekanik_kategori; no existing data will be modified'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='hrdga_checkup_mekanik_kategori_detail')<>0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Destination exists: hrdga_checkup_mekanik_kategori_detail; no existing data will be modified'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='hrdga_checkup_mekanik_kategori_foto')<>0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Destination exists: hrdga_checkup_mekanik_kategori_foto; no existing data will be modified'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='hrdga_det_tracking_driver')<>0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Destination exists: hrdga_det_tracking_driver; no existing data will be modified'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='hrdga_expedisi')<>0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Destination exists: hrdga_expedisi; no existing data will be modified'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='hrdga_expedisi_penerimaan_riwayat')<>0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Destination exists: hrdga_expedisi_penerimaan_riwayat; no existing data will be modified'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='hrdga_gbrupload_cheklist')<>0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Destination exists: hrdga_gbrupload_cheklist; no existing data will be modified'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='hrdga_issue')<>0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Destination exists: hrdga_issue; no existing data will be modified'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='hrdga_karyawan_keluarmasuk')<>0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Destination exists: hrdga_karyawan_keluarmasuk; no existing data will be modified'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='hrdga_lap_distribusi')<>0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Destination exists: hrdga_lap_distribusi; no existing data will be modified'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='hrdga_op_driver')<>0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Destination exists: hrdga_op_driver; no existing data will be modified'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='hrdga_op_helper')<>0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Destination exists: hrdga_op_helper; no existing data will be modified'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='hrdga_op_plat')<>0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Destination exists: hrdga_op_plat; no existing data will be modified'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='hrdga_order_tracking_driver')<>0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Destination exists: hrdga_order_tracking_driver; no existing data will be modified'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='hrdga_service_truk')<>0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Destination exists: hrdga_service_truk; no existing data will be modified'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='hrdga_tamu')<>0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Destination exists: hrdga_tamu; no existing data will be modified'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='hrdga_tamu_lby')<>0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Destination exists: hrdga_tamu_lby; no existing data will be modified'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='hrdga_terima_paket')<>0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Destination exists: hrdga_terima_paket; no existing data will be modified'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='hrdga_tmp_lap_distribusi')<>0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Destination exists: hrdga_tmp_lap_distribusi; no existing data will be modified'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='hrdga_driver_pending')<>0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Destination exists: hrdga_driver_pending; no existing data will be modified'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='hrdga_docsdig_documents')<>0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Destination exists: hrdga_docsdig_documents; no existing data will be modified'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='hrdga_docsdig_access')<>0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Destination exists: hrdga_docsdig_access; no existing data will be modified'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='hrdga_docsdig_audit')<>0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Destination exists: hrdga_docsdig_audit; no existing data will be modified'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='hrdga_docsdig_reminder_reads')<>0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Destination exists: hrdga_docsdig_reminder_reads; no existing data will be modified'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='hrdga_sso_identity')<>0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Destination exists: hrdga_sso_identity; no existing data will be modified'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='hrdga_login_log')<>0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Destination exists: hrdga_login_log; no existing data will be modified'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='hrdga_users')<>0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Destination exists: hrdga_users; no existing data will be modified'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='hrdga_user')<>0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Destination exists: hrdga_user; no existing data will be modified'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='tb_checklist_kendaraan' AND TABLE_TYPE='BASE TABLE' AND ENGINE='InnoDB')<>1 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Missing/incompatible source tb_checklist_kendaraan'; END IF;
IF (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='tb_checklist_kendaraan' AND COLUMN_NAME IN ('id','tanggal_check','inputer'))<>3 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Required columns missing in tb_checklist_kendaraan'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='tb_checklist_kendaraan_detail' AND TABLE_TYPE='BASE TABLE' AND ENGINE='InnoDB')<>1 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Missing/incompatible source tb_checklist_kendaraan_detail'; END IF;
IF (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='tb_checklist_kendaraan_detail' AND COLUMN_NAME IN ('id','checklist_id'))<>2 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Required columns missing in tb_checklist_kendaraan_detail'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='tb_checkup_mekanik' AND TABLE_TYPE='BASE TABLE' AND ENGINE='InnoDB')<>1 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Missing/incompatible source tb_checkup_mekanik'; END IF;
IF (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='tb_checkup_mekanik' AND COLUMN_NAME IN ('id_ckup','nopol','tanggal','jam','kilometer','input_by'))<>6 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Required columns missing in tb_checkup_mekanik'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='tb_checkup_mekanik_detail' AND TABLE_TYPE='BASE TABLE' AND ENGINE='InnoDB')<>1 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Missing/incompatible source tb_checkup_mekanik_detail'; END IF;
IF (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='tb_checkup_mekanik_detail' AND COLUMN_NAME IN ('id_detail','id_ckup','id_kategori','id_detail_kat','status','keterangan','evident','input_by'))<>8 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Required columns missing in tb_checkup_mekanik_detail'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='tb_checkup_mekanik_kategori' AND TABLE_TYPE='BASE TABLE' AND ENGINE='InnoDB')<>1 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Missing/incompatible source tb_checkup_mekanik_kategori'; END IF;
IF (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='tb_checkup_mekanik_kategori' AND COLUMN_NAME IN ('id_kategori','nm_kategori'))<>2 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Required columns missing in tb_checkup_mekanik_kategori'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='tb_checkup_mekanik_kategori_detail' AND TABLE_TYPE='BASE TABLE' AND ENGINE='InnoDB')<>1 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Missing/incompatible source tb_checkup_mekanik_kategori_detail'; END IF;
IF (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='tb_checkup_mekanik_kategori_detail' AND COLUMN_NAME IN ('id_detail_kat','id_kategori','nm_detail'))<>3 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Required columns missing in tb_checkup_mekanik_kategori_detail'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='tb_checkup_mekanik_kategori_foto' AND TABLE_TYPE='BASE TABLE' AND ENGINE='InnoDB')<>1 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Missing/incompatible source tb_checkup_mekanik_kategori_foto'; END IF;
IF (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='tb_checkup_mekanik_kategori_foto' AND COLUMN_NAME IN ('id','id_ckup','id_kategori','foto'))<>4 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Required columns missing in tb_checkup_mekanik_kategori_foto'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='tb_det_tracking_driver' AND TABLE_TYPE='BASE TABLE' AND ENGINE='InnoDB')<>1 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Missing/incompatible source tb_det_tracking_driver'; END IF;
IF (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='tb_det_tracking_driver' AND COLUMN_NAME IN ('id','norut','kd_deliveri','tgl_jalan','kd_driver','kd_helper','kd_truk','destinasi','jml_kios','tonase','kubikasi','sts_driver','keterangan','nm_toko'))<>14 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Required columns missing in tb_det_tracking_driver'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='tb_expedisi' AND TABLE_TYPE='BASE TABLE' AND ENGINE='InnoDB')<>1 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Missing/incompatible source tb_expedisi'; END IF;
IF (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='tb_expedisi' AND COLUMN_NAME IN ('id','tanggal','jammasuk','jamkeluar','nopol','namadriver','notlpndriver','perusahaanpengirim','namabarang','jumlahbarang','keterangan','nm_inputer'))<>12 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Required columns missing in tb_expedisi'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='tb_expedisi_penerimaan_riwayat' AND TABLE_TYPE='BASE TABLE' AND ENGINE='InnoDB')<>1 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Missing/incompatible source tb_expedisi_penerimaan_riwayat'; END IF;
IF (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='tb_expedisi_penerimaan_riwayat' AND COLUMN_NAME IN ('id','expedisi_id','penerima_id','status_berkas','diterima_pada'))<>5 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Required columns missing in tb_expedisi_penerimaan_riwayat'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='tb_gbrupload_cheklist' AND TABLE_TYPE='BASE TABLE' AND ENGINE='InnoDB')<>1 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Missing/incompatible source tb_gbrupload_cheklist'; END IF;
IF (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='tb_gbrupload_cheklist' AND COLUMN_NAME IN ('id_upload','id_cheklist','name_file','path','tgl_create'))<>5 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Required columns missing in tb_gbrupload_cheklist'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='tb_issue' AND TABLE_TYPE='BASE TABLE' AND ENGINE='InnoDB')<>1 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Missing/incompatible source tb_issue'; END IF;
IF (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='tb_issue' AND COLUMN_NAME IN ('id','tanggal','issue','lokasi','nama','status'))<>6 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Required columns missing in tb_issue'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='tb_karyawan_keluarmasuk' AND TABLE_TYPE='BASE TABLE' AND ENGINE='InnoDB')<>1 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Missing/incompatible source tb_karyawan_keluarmasuk'; END IF;
IF (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='tb_karyawan_keluarmasuk' AND COLUMN_NAME IN ('id','tanggal','nama','departemen','status','jamkeluar','jammasuk','nopol','keterangan','nm_inputer'))<>10 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Required columns missing in tb_karyawan_keluarmasuk'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='tb_lap_distribusi' AND TABLE_TYPE='BASE TABLE' AND ENGINE='InnoDB')<>1 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Missing/incompatible source tb_lap_distribusi'; END IF;
IF (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='tb_lap_distribusi' AND COLUMN_NAME IN ('id','nopol','nolambung','namadriver','namahelper','tujuan','tglkeluar','jamkeluar','kmkeluar','tglmasuk','jammasuk','kmmasuk','keterangan','inputer'))<>14 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Required columns missing in tb_lap_distribusi'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='tb_op_driver' AND TABLE_TYPE='BASE TABLE' AND ENGINE='InnoDB')<>1 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Missing/incompatible source tb_op_driver'; END IF;
IF (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='tb_op_driver' AND COLUMN_NAME IN ('id','kd_driver','nama_driver','status'))<>4 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Required columns missing in tb_op_driver'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='tb_op_helper' AND TABLE_TYPE='BASE TABLE' AND ENGINE='InnoDB')<>1 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Missing/incompatible source tb_op_helper'; END IF;
IF (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='tb_op_helper' AND COLUMN_NAME IN ('id','kd_helper','nama_helper','status'))<>4 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Required columns missing in tb_op_helper'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='tb_op_plat' AND TABLE_TYPE='BASE TABLE' AND ENGINE='InnoDB')<>1 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Missing/incompatible source tb_op_plat'; END IF;
IF (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='tb_op_plat' AND COLUMN_NAME IN ('id','noplat','nm_truk'))<>3 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Required columns missing in tb_op_plat'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='tb_order_tracking_driver' AND TABLE_TYPE='BASE TABLE' AND ENGINE='InnoDB')<>1 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Missing/incompatible source tb_order_tracking_driver'; END IF;
IF (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='tb_order_tracking_driver' AND COLUMN_NAME IN ('id','kd_order','tgl_jalan'))<>3 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Required columns missing in tb_order_tracking_driver'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='tb_service_truk' AND TABLE_TYPE='BASE TABLE' AND ENGINE='InnoDB')<>1 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Missing/incompatible source tb_service_truk'; END IF;
IF (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='tb_service_truk' AND COLUMN_NAME IN ('id','kd_truk','no_pol','thn_kendaran','png_jawab','km_sekarang','km_sebelum','update_sblm'))<>8 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Required columns missing in tb_service_truk'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='tb_tamu' AND TABLE_TYPE='BASE TABLE' AND ENGINE='InnoDB')<>1 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Missing/incompatible source tb_tamu'; END IF;
IF (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='tb_tamu' AND COLUMN_NAME IN ('id','tanggal','nama','perusahaan','alamat','jumlahpersonil','tujuan','jammasuk','jamkeluar','keterangan','nm_inputer'))<>11 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Required columns missing in tb_tamu'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='tb_tamu_lby' AND TABLE_TYPE='BASE TABLE' AND ENGINE='InnoDB')<>1 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Missing/incompatible source tb_tamu_lby'; END IF;
IF (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='tb_tamu_lby' AND COLUMN_NAME IN ('id','tanggal','nama','perusahaan','alamat','jumlahpersonil','tujuan','jammasuk','jamkeluar','keterangan','nm_inputer'))<>11 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Required columns missing in tb_tamu_lby'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='tb_terima_paket' AND TABLE_TYPE='BASE TABLE' AND ENGINE='InnoDB')<>1 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Missing/incompatible source tb_terima_paket'; END IF;
IF (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='tb_terima_paket' AND COLUMN_NAME IN ('id','tanggal','kd_penerima','keterangan_1','keterangan_2','tanggal_terima_1','tanggal_terima_2','jam_terima_1','jam_terima_2','status','inputer'))<>11 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Required columns missing in tb_terima_paket'; END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='tb_tmp_lap_distribusi' AND TABLE_TYPE='BASE TABLE' AND ENGINE='InnoDB')<>1 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Missing/incompatible source tb_tmp_lap_distribusi'; END IF;
IF (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='tb_tmp_lap_distribusi' AND COLUMN_NAME IN ('id_lap_dis','kd_deliveri','tgl_jalan','kd_driver','kd_helper','kd_truk','destinasi','tgl_masuk','jm_masuk','km_masuk','tgl_keluar','jm_keluar','km_keluar','status','keterangan'))<>15 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Required columns missing in tb_tmp_lap_distribusi'; END IF;
CREATE TABLE hrdga_users LIKE tb_user;
CREATE TABLE `hrdga_checklist_kendaraan` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `tanggal_check` date NOT NULL,
  `driver` varchar(100) DEFAULT NULL,
  `nopol` varchar(20) DEFAULT NULL,
  `no_lambung` varchar(50) DEFAULT NULL,
  `kilometer` int(11) DEFAULT NULL,
  `inputer` text NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
CREATE TABLE `hrdga_checklist_kendaraan_detail` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `checklist_id` int(11) NOT NULL,
  `nama_part` varchar(100) DEFAULT NULL,
  `kondisi` enum('BAIK','TIDAK BAIK') DEFAULT 'BAIK',
  `keterangan` varchar(255) DEFAULT NULL,
  `kategori` varchar(50) DEFAULT NULL,
  `foto` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `checklist_id` (`checklist_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
CREATE TABLE `hrdga_checkup_mekanik` (
  `id_ckup` int(11) NOT NULL AUTO_INCREMENT,
  `nopol` varchar(25) NOT NULL,
  `tanggal` date NOT NULL,
  `jam` text NOT NULL,
  `kilometer` int(11) NOT NULL,
  `input_by` varchar(25) NOT NULL,
  `create_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id_ckup`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
CREATE TABLE `hrdga_checkup_mekanik_detail` (
  `id_detail` int(11) NOT NULL AUTO_INCREMENT,
  `id_ckup` int(11) NOT NULL,
  `id_kategori` int(11) NOT NULL,
  `id_detail_kat` int(11) NOT NULL,
  `status` text NOT NULL,
  `keterangan` text NOT NULL,
  `evident` text NOT NULL,
  `input_by` text NOT NULL,
  `input_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id_detail`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
CREATE TABLE `hrdga_checkup_mekanik_kategori` (
  `id_kategori` int(11) NOT NULL AUTO_INCREMENT,
  `nm_kategori` text NOT NULL,
  PRIMARY KEY (`id_kategori`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
CREATE TABLE `hrdga_checkup_mekanik_kategori_detail` (
  `id_detail_kat` int(11) NOT NULL AUTO_INCREMENT,
  `id_kategori` int(11) NOT NULL,
  `nm_detail` text NOT NULL,
  PRIMARY KEY (`id_detail_kat`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
CREATE TABLE `hrdga_checkup_mekanik_kategori_foto` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `id_ckup` int(11) NOT NULL,
  `id_kategori` int(11) NOT NULL,
  `foto` varchar(255) NOT NULL,
  `input_by` varchar(100) DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `idx_ckup` (`id_ckup`),
  KEY `idx_kategori` (`id_kategori`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
CREATE TABLE `hrdga_det_tracking_driver` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `norut` int(11) NOT NULL,
  `kd_deliveri` varchar(25) NOT NULL,
  `tgl_jalan` text NOT NULL,
  `kd_driver` varchar(25) NOT NULL,
  `kd_helper` varchar(25) NOT NULL,
  `kd_truk` varchar(25) NOT NULL,
  `destinasi` text NOT NULL,
  `jml_kios` int(11) NOT NULL,
  `tonase` double NOT NULL,
  `kubikasi` double NOT NULL,
  `sts_driver` varchar(25) NOT NULL,
  `keterangan` text NOT NULL,
  `nm_toko` text NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
CREATE TABLE `hrdga_expedisi` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `tanggal` text NOT NULL,
  `jammasuk` varchar(255) NOT NULL,
  `jamkeluar` varchar(255) NOT NULL,
  `nopol` varchar(255) NOT NULL,
  `namadriver` varchar(255) NOT NULL,
  `notlpndriver` varchar(255) NOT NULL,
  `perusahaanpengirim` varchar(255) NOT NULL,
  `namabarang` varchar(255) NOT NULL,
  `jumlahbarang` varchar(255) NOT NULL,
  `keterangan` varchar(255) NOT NULL,
  `nm_inputer` text NOT NULL,
  `penerima_berkas_id` int(11) DEFAULT NULL,
  `status_berkas` enum('BELUM_DITERIMA','SUDAH_DITERIMA') NOT NULL DEFAULT 'BELUM_DITERIMA',
  `diterima_oleh_id` int(11) DEFAULT NULL,
  `diterima_pada` datetime DEFAULT NULL,
  `catatan_penerimaan` text DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_expedisi_penerima` (`penerima_berkas_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
CREATE TABLE `hrdga_expedisi_penerimaan_riwayat` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `expedisi_id` int(11) NOT NULL,
  `penerima_id` int(11) NOT NULL,
  `status_berkas` enum('BELUM_DITERIMA','SUDAH_DITERIMA') NOT NULL,
  `catatan` text DEFAULT NULL,
  `diterima_pada` datetime NOT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_riwayat_expedisi` (`expedisi_id`,`diterima_pada`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
CREATE TABLE `hrdga_gbrupload_cheklist` (
  `id_upload` int(11) NOT NULL AUTO_INCREMENT,
  `id_cheklist` int(11) NOT NULL,
  `name_file` text NOT NULL,
  `path` text NOT NULL,
  `tgl_create` date NOT NULL,
  PRIMARY KEY (`id_upload`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
CREATE TABLE `hrdga_issue` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `tanggal` text NOT NULL,
  `issue` varchar(255) NOT NULL,
  `lokasi` varchar(255) NOT NULL,
  `nama` varchar(255) NOT NULL,
  `status` int(11) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
CREATE TABLE `hrdga_karyawan_keluarmasuk` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `tanggal` text NOT NULL,
  `nama` varchar(255) NOT NULL,
  `departemen` varchar(255) NOT NULL,
  `status` varchar(255) NOT NULL,
  `jamkeluar` varchar(255) NOT NULL,
  `jammasuk` varchar(255) NOT NULL,
  `nopol` text NOT NULL,
  `keterangan` varchar(255) NOT NULL,
  `nm_inputer` text NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
CREATE TABLE `hrdga_lap_distribusi` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `nopol` varchar(255) NOT NULL,
  `nolambung` varchar(255) NOT NULL,
  `namadriver` varchar(255) NOT NULL,
  `namahelper` varchar(255) NOT NULL,
  `tujuan` text NOT NULL,
  `tglkeluar` text NOT NULL,
  `jamkeluar` varchar(255) NOT NULL,
  `kmkeluar` text NOT NULL,
  `tglmasuk` text NOT NULL,
  `jammasuk` varchar(255) NOT NULL,
  `kmmasuk` varchar(255) NOT NULL,
  `keterangan` varchar(255) NOT NULL,
  `inputer` varchar(255) NOT NULL,
  `create_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
CREATE TABLE `hrdga_op_driver` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `kd_driver` varchar(25) NOT NULL,
  `no_urut_hr_i` int(12) NOT NULL DEFAULT 0,
  `nama_driver` text NOT NULL,
  `status` varchar(25) NOT NULL,
  `create_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
CREATE TABLE `hrdga_op_helper` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `kd_helper` varchar(25) NOT NULL,
  `nama_helper` text NOT NULL,
  `status` varchar(25) NOT NULL,
  `create_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
CREATE TABLE `hrdga_op_plat` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `noplat` varchar(25) NOT NULL,
  `nm_truk` varchar(50) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
CREATE TABLE `hrdga_order_tracking_driver` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `kd_order` varchar(25) NOT NULL,
  `tgl_jalan` text NOT NULL,
  `create_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
CREATE TABLE `hrdga_service_truk` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `kd_truk` varchar(50) NOT NULL,
  `no_pol` varchar(50) NOT NULL,
  `thn_kendaran` int(11) NOT NULL,
  `png_jawab` text NOT NULL,
  `km_sekarang` int(11) NOT NULL,
  `km_sebelum` int(11) NOT NULL,
  `update_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `update_sblm` text NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
CREATE TABLE `hrdga_tamu` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `tanggal` text NOT NULL,
  `nama` varchar(255) NOT NULL,
  `perusahaan` varchar(255) NOT NULL,
  `alamat` varchar(255) NOT NULL,
  `jumlahpersonil` varchar(255) NOT NULL,
  `tujuan` varchar(255) NOT NULL,
  `jammasuk` text NOT NULL,
  `jamkeluar` varchar(255) NOT NULL,
  `keterangan` varchar(255) NOT NULL,
  `nm_inputer` text NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
CREATE TABLE `hrdga_tamu_lby` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `tanggal` text NOT NULL,
  `nama` text NOT NULL,
  `perusahaan` varchar(255) NOT NULL,
  `alamat` varchar(255) NOT NULL,
  `jumlahpersonil` int(11) NOT NULL,
  `tujuan` varchar(255) NOT NULL,
  `jammasuk` text NOT NULL,
  `jamkeluar` text NOT NULL,
  `keterangan` varchar(255) NOT NULL,
  `nm_inputer` text NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
CREATE TABLE `hrdga_terima_paket` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `tanggal` text NOT NULL,
  `kd_penerima` varchar(25) NOT NULL,
  `keterangan_1` text NOT NULL,
  `keterangan_2` text NOT NULL,
  `tanggal_terima_1` text NOT NULL,
  `tanggal_terima_2` text NOT NULL,
  `jam_terima_1` text NOT NULL,
  `jam_terima_2` text NOT NULL,
  `status` int(11) NOT NULL,
  `inputer` text NOT NULL,
  `create_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
CREATE TABLE `hrdga_tmp_lap_distribusi` (
  `id_lap_dis` int(11) NOT NULL AUTO_INCREMENT,
  `kd_deliveri` varchar(25) NOT NULL,
  `tgl_jalan` text NOT NULL,
  `kd_driver` varchar(25) NOT NULL,
  `kd_helper` varchar(25) NOT NULL,
  `kd_truk` varchar(25) NOT NULL,
  `destinasi` text NOT NULL,
  `tgl_masuk` text NOT NULL,
  `jm_masuk` text NOT NULL,
  `km_masuk` int(11) NOT NULL,
  `tgl_keluar` text NOT NULL,
  `jm_keluar` text NOT NULL,
  `km_keluar` int(11) NOT NULL,
  `status` text NOT NULL,
  `keterangan` text NOT NULL,
  PRIMARY KEY (`id_lap_dis`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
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
CREATE TABLE `hrdga_docsdig_reminder_reads` (
  `document_id` int(10) unsigned NOT NULL,
  `user_id` int(11) NOT NULL,
  `occurrence` char(64) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  PRIMARY KEY (`document_id`,`user_id`),
  KEY `hrdga_docsdig_read_user` (`user_id`),
  CONSTRAINT `hrdga_docsdig_read_document` FOREIGN KEY (`document_id`) REFERENCES `hrdga_docsdig_documents` (`id`) ON DELETE CASCADE,
  CONSTRAINT `hrdga_docsdig_read_user` FOREIGN KEY (`user_id`) REFERENCES `hrdga_users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
CREATE TABLE `hrdga_sso_identity` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `provider` varchar(190) NOT NULL DEFAULT 'https://portal.karismaerp.com',
  `auth_source` varchar(32) NOT NULL COMMENT 'Sumber identitas Portal: tb_users atau tb_karyawan',
  `external_sub` varchar(64) NOT NULL COMMENT 'Subject stabil Portal, contoh: tb_users:123',
  `local_auth_table` varchar(32) NOT NULL DEFAULT 'tb_users' COMMENT 'Tabel akun lokal: tb_users atau tb_karyawan',
  `local_user_id` int(11) NOT NULL COMMENT 'Primary key akun lokal',
  `local_username` varchar(190) NOT NULL COMMENT 'Snapshot username akun lokal yang ditetapkan',
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_tb_sso_identity_provider_sub` (`provider`,`external_sub`),
  UNIQUE KEY `uk_tb_sso_identity_provider_local` (`provider`,`local_auth_table`,`local_user_id`),
  KEY `idx_tb_sso_identity_local_user` (`local_user_id`),
  KEY `idx_tb_sso_identity_local_username` (`local_username`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
CREATE TABLE `hrdga_login_log` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `id_karyawan` int(11) DEFAULT NULL,
  `username` varchar(255) DEFAULT NULL,
  `ip_address` varchar(100) DEFAULT NULL,
  `browser` text DEFAULT NULL,
  `platform` varchar(100) DEFAULT NULL,
  `status_login` enum('SUCCESS','FAILED') DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
CREATE ALGORITHM=MERGE SQL SECURITY INVOKER VIEW hrdga_user AS SELECT * FROM hrdga_users;
START TRANSACTION WITH CONSISTENT SNAPSHOT;
INSERT INTO hrdga_users SELECT * FROM tb_user;
SELECT GROUP_CONCAT(CONCAT('`',REPLACE(t.COLUMN_NAME,'`','``'),'`') ORDER BY t.ORDINAL_POSITION SEPARATOR ',') INTO @pos_columns FROM information_schema.COLUMNS t JOIN information_schema.COLUMNS s ON s.TABLE_SCHEMA=DATABASE() AND s.TABLE_NAME='tb_checklist_kendaraan' AND s.COLUMN_NAME=t.COLUMN_NAME WHERE t.TABLE_SCHEMA=DATABASE() AND t.TABLE_NAME='hrdga_checklist_kendaraan';
SET @pos_sql=CONCAT('INSERT INTO `hrdga_checklist_kendaraan` (',@pos_columns,') SELECT ',@pos_columns,' FROM `tb_checklist_kendaraan`');
PREPARE pos_stmt FROM @pos_sql; EXECUTE pos_stmt; DEALLOCATE PREPARE pos_stmt;
IF (SELECT COUNT(*) FROM `hrdga_checklist_kendaraan`)<>(SELECT COUNT(*) FROM `tb_checklist_kendaraan`) THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Copied row count mismatch tb_checklist_kendaraan'; END IF;
SELECT GROUP_CONCAT(CONCAT('`',REPLACE(t.COLUMN_NAME,'`','``'),'`') ORDER BY t.ORDINAL_POSITION SEPARATOR ',') INTO @pos_columns FROM information_schema.COLUMNS t JOIN information_schema.COLUMNS s ON s.TABLE_SCHEMA=DATABASE() AND s.TABLE_NAME='tb_checklist_kendaraan_detail' AND s.COLUMN_NAME=t.COLUMN_NAME WHERE t.TABLE_SCHEMA=DATABASE() AND t.TABLE_NAME='hrdga_checklist_kendaraan_detail';
SET @pos_sql=CONCAT('INSERT INTO `hrdga_checklist_kendaraan_detail` (',@pos_columns,') SELECT ',@pos_columns,' FROM `tb_checklist_kendaraan_detail`');
PREPARE pos_stmt FROM @pos_sql; EXECUTE pos_stmt; DEALLOCATE PREPARE pos_stmt;
IF (SELECT COUNT(*) FROM `hrdga_checklist_kendaraan_detail`)<>(SELECT COUNT(*) FROM `tb_checklist_kendaraan_detail`) THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Copied row count mismatch tb_checklist_kendaraan_detail'; END IF;
SELECT GROUP_CONCAT(CONCAT('`',REPLACE(t.COLUMN_NAME,'`','``'),'`') ORDER BY t.ORDINAL_POSITION SEPARATOR ',') INTO @pos_columns FROM information_schema.COLUMNS t JOIN information_schema.COLUMNS s ON s.TABLE_SCHEMA=DATABASE() AND s.TABLE_NAME='tb_checkup_mekanik' AND s.COLUMN_NAME=t.COLUMN_NAME WHERE t.TABLE_SCHEMA=DATABASE() AND t.TABLE_NAME='hrdga_checkup_mekanik';
SET @pos_sql=CONCAT('INSERT INTO `hrdga_checkup_mekanik` (',@pos_columns,') SELECT ',@pos_columns,' FROM `tb_checkup_mekanik`');
PREPARE pos_stmt FROM @pos_sql; EXECUTE pos_stmt; DEALLOCATE PREPARE pos_stmt;
IF (SELECT COUNT(*) FROM `hrdga_checkup_mekanik`)<>(SELECT COUNT(*) FROM `tb_checkup_mekanik`) THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Copied row count mismatch tb_checkup_mekanik'; END IF;
SELECT GROUP_CONCAT(CONCAT('`',REPLACE(t.COLUMN_NAME,'`','``'),'`') ORDER BY t.ORDINAL_POSITION SEPARATOR ',') INTO @pos_columns FROM information_schema.COLUMNS t JOIN information_schema.COLUMNS s ON s.TABLE_SCHEMA=DATABASE() AND s.TABLE_NAME='tb_checkup_mekanik_detail' AND s.COLUMN_NAME=t.COLUMN_NAME WHERE t.TABLE_SCHEMA=DATABASE() AND t.TABLE_NAME='hrdga_checkup_mekanik_detail';
SET @pos_sql=CONCAT('INSERT INTO `hrdga_checkup_mekanik_detail` (',@pos_columns,') SELECT ',@pos_columns,' FROM `tb_checkup_mekanik_detail`');
PREPARE pos_stmt FROM @pos_sql; EXECUTE pos_stmt; DEALLOCATE PREPARE pos_stmt;
IF (SELECT COUNT(*) FROM `hrdga_checkup_mekanik_detail`)<>(SELECT COUNT(*) FROM `tb_checkup_mekanik_detail`) THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Copied row count mismatch tb_checkup_mekanik_detail'; END IF;
SELECT GROUP_CONCAT(CONCAT('`',REPLACE(t.COLUMN_NAME,'`','``'),'`') ORDER BY t.ORDINAL_POSITION SEPARATOR ',') INTO @pos_columns FROM information_schema.COLUMNS t JOIN information_schema.COLUMNS s ON s.TABLE_SCHEMA=DATABASE() AND s.TABLE_NAME='tb_checkup_mekanik_kategori' AND s.COLUMN_NAME=t.COLUMN_NAME WHERE t.TABLE_SCHEMA=DATABASE() AND t.TABLE_NAME='hrdga_checkup_mekanik_kategori';
SET @pos_sql=CONCAT('INSERT INTO `hrdga_checkup_mekanik_kategori` (',@pos_columns,') SELECT ',@pos_columns,' FROM `tb_checkup_mekanik_kategori`');
PREPARE pos_stmt FROM @pos_sql; EXECUTE pos_stmt; DEALLOCATE PREPARE pos_stmt;
IF (SELECT COUNT(*) FROM `hrdga_checkup_mekanik_kategori`)<>(SELECT COUNT(*) FROM `tb_checkup_mekanik_kategori`) THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Copied row count mismatch tb_checkup_mekanik_kategori'; END IF;
SELECT GROUP_CONCAT(CONCAT('`',REPLACE(t.COLUMN_NAME,'`','``'),'`') ORDER BY t.ORDINAL_POSITION SEPARATOR ',') INTO @pos_columns FROM information_schema.COLUMNS t JOIN information_schema.COLUMNS s ON s.TABLE_SCHEMA=DATABASE() AND s.TABLE_NAME='tb_checkup_mekanik_kategori_detail' AND s.COLUMN_NAME=t.COLUMN_NAME WHERE t.TABLE_SCHEMA=DATABASE() AND t.TABLE_NAME='hrdga_checkup_mekanik_kategori_detail';
SET @pos_sql=CONCAT('INSERT INTO `hrdga_checkup_mekanik_kategori_detail` (',@pos_columns,') SELECT ',@pos_columns,' FROM `tb_checkup_mekanik_kategori_detail`');
PREPARE pos_stmt FROM @pos_sql; EXECUTE pos_stmt; DEALLOCATE PREPARE pos_stmt;
IF (SELECT COUNT(*) FROM `hrdga_checkup_mekanik_kategori_detail`)<>(SELECT COUNT(*) FROM `tb_checkup_mekanik_kategori_detail`) THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Copied row count mismatch tb_checkup_mekanik_kategori_detail'; END IF;
SELECT GROUP_CONCAT(CONCAT('`',REPLACE(t.COLUMN_NAME,'`','``'),'`') ORDER BY t.ORDINAL_POSITION SEPARATOR ',') INTO @pos_columns FROM information_schema.COLUMNS t JOIN information_schema.COLUMNS s ON s.TABLE_SCHEMA=DATABASE() AND s.TABLE_NAME='tb_checkup_mekanik_kategori_foto' AND s.COLUMN_NAME=t.COLUMN_NAME WHERE t.TABLE_SCHEMA=DATABASE() AND t.TABLE_NAME='hrdga_checkup_mekanik_kategori_foto';
SET @pos_sql=CONCAT('INSERT INTO `hrdga_checkup_mekanik_kategori_foto` (',@pos_columns,') SELECT ',@pos_columns,' FROM `tb_checkup_mekanik_kategori_foto`');
PREPARE pos_stmt FROM @pos_sql; EXECUTE pos_stmt; DEALLOCATE PREPARE pos_stmt;
IF (SELECT COUNT(*) FROM `hrdga_checkup_mekanik_kategori_foto`)<>(SELECT COUNT(*) FROM `tb_checkup_mekanik_kategori_foto`) THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Copied row count mismatch tb_checkup_mekanik_kategori_foto'; END IF;
SELECT GROUP_CONCAT(CONCAT('`',REPLACE(t.COLUMN_NAME,'`','``'),'`') ORDER BY t.ORDINAL_POSITION SEPARATOR ',') INTO @pos_columns FROM information_schema.COLUMNS t JOIN information_schema.COLUMNS s ON s.TABLE_SCHEMA=DATABASE() AND s.TABLE_NAME='tb_det_tracking_driver' AND s.COLUMN_NAME=t.COLUMN_NAME WHERE t.TABLE_SCHEMA=DATABASE() AND t.TABLE_NAME='hrdga_det_tracking_driver';
SET @pos_sql=CONCAT('INSERT INTO `hrdga_det_tracking_driver` (',@pos_columns,') SELECT ',@pos_columns,' FROM `tb_det_tracking_driver`');
PREPARE pos_stmt FROM @pos_sql; EXECUTE pos_stmt; DEALLOCATE PREPARE pos_stmt;
IF (SELECT COUNT(*) FROM `hrdga_det_tracking_driver`)<>(SELECT COUNT(*) FROM `tb_det_tracking_driver`) THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Copied row count mismatch tb_det_tracking_driver'; END IF;
SELECT GROUP_CONCAT(CONCAT('`',REPLACE(t.COLUMN_NAME,'`','``'),'`') ORDER BY t.ORDINAL_POSITION SEPARATOR ',') INTO @pos_columns FROM information_schema.COLUMNS t JOIN information_schema.COLUMNS s ON s.TABLE_SCHEMA=DATABASE() AND s.TABLE_NAME='tb_expedisi' AND s.COLUMN_NAME=t.COLUMN_NAME WHERE t.TABLE_SCHEMA=DATABASE() AND t.TABLE_NAME='hrdga_expedisi';
SET @pos_sql=CONCAT('INSERT INTO `hrdga_expedisi` (',@pos_columns,') SELECT ',@pos_columns,' FROM `tb_expedisi`');
PREPARE pos_stmt FROM @pos_sql; EXECUTE pos_stmt; DEALLOCATE PREPARE pos_stmt;
IF (SELECT COUNT(*) FROM `hrdga_expedisi`)<>(SELECT COUNT(*) FROM `tb_expedisi`) THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Copied row count mismatch tb_expedisi'; END IF;
SELECT GROUP_CONCAT(CONCAT('`',REPLACE(t.COLUMN_NAME,'`','``'),'`') ORDER BY t.ORDINAL_POSITION SEPARATOR ',') INTO @pos_columns FROM information_schema.COLUMNS t JOIN information_schema.COLUMNS s ON s.TABLE_SCHEMA=DATABASE() AND s.TABLE_NAME='tb_expedisi_penerimaan_riwayat' AND s.COLUMN_NAME=t.COLUMN_NAME WHERE t.TABLE_SCHEMA=DATABASE() AND t.TABLE_NAME='hrdga_expedisi_penerimaan_riwayat';
SET @pos_sql=CONCAT('INSERT INTO `hrdga_expedisi_penerimaan_riwayat` (',@pos_columns,') SELECT ',@pos_columns,' FROM `tb_expedisi_penerimaan_riwayat`');
PREPARE pos_stmt FROM @pos_sql; EXECUTE pos_stmt; DEALLOCATE PREPARE pos_stmt;
IF (SELECT COUNT(*) FROM `hrdga_expedisi_penerimaan_riwayat`)<>(SELECT COUNT(*) FROM `tb_expedisi_penerimaan_riwayat`) THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Copied row count mismatch tb_expedisi_penerimaan_riwayat'; END IF;
SELECT GROUP_CONCAT(CONCAT('`',REPLACE(t.COLUMN_NAME,'`','``'),'`') ORDER BY t.ORDINAL_POSITION SEPARATOR ',') INTO @pos_columns FROM information_schema.COLUMNS t JOIN information_schema.COLUMNS s ON s.TABLE_SCHEMA=DATABASE() AND s.TABLE_NAME='tb_gbrupload_cheklist' AND s.COLUMN_NAME=t.COLUMN_NAME WHERE t.TABLE_SCHEMA=DATABASE() AND t.TABLE_NAME='hrdga_gbrupload_cheklist';
SET @pos_sql=CONCAT('INSERT INTO `hrdga_gbrupload_cheklist` (',@pos_columns,') SELECT ',@pos_columns,' FROM `tb_gbrupload_cheklist`');
PREPARE pos_stmt FROM @pos_sql; EXECUTE pos_stmt; DEALLOCATE PREPARE pos_stmt;
IF (SELECT COUNT(*) FROM `hrdga_gbrupload_cheklist`)<>(SELECT COUNT(*) FROM `tb_gbrupload_cheklist`) THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Copied row count mismatch tb_gbrupload_cheklist'; END IF;
SELECT GROUP_CONCAT(CONCAT('`',REPLACE(t.COLUMN_NAME,'`','``'),'`') ORDER BY t.ORDINAL_POSITION SEPARATOR ',') INTO @pos_columns FROM information_schema.COLUMNS t JOIN information_schema.COLUMNS s ON s.TABLE_SCHEMA=DATABASE() AND s.TABLE_NAME='tb_issue' AND s.COLUMN_NAME=t.COLUMN_NAME WHERE t.TABLE_SCHEMA=DATABASE() AND t.TABLE_NAME='hrdga_issue';
SET @pos_sql=CONCAT('INSERT INTO `hrdga_issue` (',@pos_columns,') SELECT ',@pos_columns,' FROM `tb_issue`');
PREPARE pos_stmt FROM @pos_sql; EXECUTE pos_stmt; DEALLOCATE PREPARE pos_stmt;
IF (SELECT COUNT(*) FROM `hrdga_issue`)<>(SELECT COUNT(*) FROM `tb_issue`) THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Copied row count mismatch tb_issue'; END IF;
SELECT GROUP_CONCAT(CONCAT('`',REPLACE(t.COLUMN_NAME,'`','``'),'`') ORDER BY t.ORDINAL_POSITION SEPARATOR ',') INTO @pos_columns FROM information_schema.COLUMNS t JOIN information_schema.COLUMNS s ON s.TABLE_SCHEMA=DATABASE() AND s.TABLE_NAME='tb_karyawan_keluarmasuk' AND s.COLUMN_NAME=t.COLUMN_NAME WHERE t.TABLE_SCHEMA=DATABASE() AND t.TABLE_NAME='hrdga_karyawan_keluarmasuk';
SET @pos_sql=CONCAT('INSERT INTO `hrdga_karyawan_keluarmasuk` (',@pos_columns,') SELECT ',@pos_columns,' FROM `tb_karyawan_keluarmasuk`');
PREPARE pos_stmt FROM @pos_sql; EXECUTE pos_stmt; DEALLOCATE PREPARE pos_stmt;
IF (SELECT COUNT(*) FROM `hrdga_karyawan_keluarmasuk`)<>(SELECT COUNT(*) FROM `tb_karyawan_keluarmasuk`) THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Copied row count mismatch tb_karyawan_keluarmasuk'; END IF;
SELECT GROUP_CONCAT(CONCAT('`',REPLACE(t.COLUMN_NAME,'`','``'),'`') ORDER BY t.ORDINAL_POSITION SEPARATOR ',') INTO @pos_columns FROM information_schema.COLUMNS t JOIN information_schema.COLUMNS s ON s.TABLE_SCHEMA=DATABASE() AND s.TABLE_NAME='tb_lap_distribusi' AND s.COLUMN_NAME=t.COLUMN_NAME WHERE t.TABLE_SCHEMA=DATABASE() AND t.TABLE_NAME='hrdga_lap_distribusi';
SET @pos_sql=CONCAT('INSERT INTO `hrdga_lap_distribusi` (',@pos_columns,') SELECT ',@pos_columns,' FROM `tb_lap_distribusi`');
PREPARE pos_stmt FROM @pos_sql; EXECUTE pos_stmt; DEALLOCATE PREPARE pos_stmt;
IF (SELECT COUNT(*) FROM `hrdga_lap_distribusi`)<>(SELECT COUNT(*) FROM `tb_lap_distribusi`) THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Copied row count mismatch tb_lap_distribusi'; END IF;
SELECT GROUP_CONCAT(CONCAT('`',REPLACE(t.COLUMN_NAME,'`','``'),'`') ORDER BY t.ORDINAL_POSITION SEPARATOR ',') INTO @pos_columns FROM information_schema.COLUMNS t JOIN information_schema.COLUMNS s ON s.TABLE_SCHEMA=DATABASE() AND s.TABLE_NAME='tb_op_driver' AND s.COLUMN_NAME=t.COLUMN_NAME WHERE t.TABLE_SCHEMA=DATABASE() AND t.TABLE_NAME='hrdga_op_driver';
SET @pos_sql=CONCAT('INSERT INTO `hrdga_op_driver` (',@pos_columns,') SELECT ',@pos_columns,' FROM `tb_op_driver`');
PREPARE pos_stmt FROM @pos_sql; EXECUTE pos_stmt; DEALLOCATE PREPARE pos_stmt;
IF (SELECT COUNT(*) FROM `hrdga_op_driver`)<>(SELECT COUNT(*) FROM `tb_op_driver`) THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Copied row count mismatch tb_op_driver'; END IF;
SELECT GROUP_CONCAT(CONCAT('`',REPLACE(t.COLUMN_NAME,'`','``'),'`') ORDER BY t.ORDINAL_POSITION SEPARATOR ',') INTO @pos_columns FROM information_schema.COLUMNS t JOIN information_schema.COLUMNS s ON s.TABLE_SCHEMA=DATABASE() AND s.TABLE_NAME='tb_op_helper' AND s.COLUMN_NAME=t.COLUMN_NAME WHERE t.TABLE_SCHEMA=DATABASE() AND t.TABLE_NAME='hrdga_op_helper';
SET @pos_sql=CONCAT('INSERT INTO `hrdga_op_helper` (',@pos_columns,') SELECT ',@pos_columns,' FROM `tb_op_helper`');
PREPARE pos_stmt FROM @pos_sql; EXECUTE pos_stmt; DEALLOCATE PREPARE pos_stmt;
IF (SELECT COUNT(*) FROM `hrdga_op_helper`)<>(SELECT COUNT(*) FROM `tb_op_helper`) THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Copied row count mismatch tb_op_helper'; END IF;
SELECT GROUP_CONCAT(CONCAT('`',REPLACE(t.COLUMN_NAME,'`','``'),'`') ORDER BY t.ORDINAL_POSITION SEPARATOR ',') INTO @pos_columns FROM information_schema.COLUMNS t JOIN information_schema.COLUMNS s ON s.TABLE_SCHEMA=DATABASE() AND s.TABLE_NAME='tb_op_plat' AND s.COLUMN_NAME=t.COLUMN_NAME WHERE t.TABLE_SCHEMA=DATABASE() AND t.TABLE_NAME='hrdga_op_plat';
SET @pos_sql=CONCAT('INSERT INTO `hrdga_op_plat` (',@pos_columns,') SELECT ',@pos_columns,' FROM `tb_op_plat`');
PREPARE pos_stmt FROM @pos_sql; EXECUTE pos_stmt; DEALLOCATE PREPARE pos_stmt;
IF (SELECT COUNT(*) FROM `hrdga_op_plat`)<>(SELECT COUNT(*) FROM `tb_op_plat`) THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Copied row count mismatch tb_op_plat'; END IF;
SELECT GROUP_CONCAT(CONCAT('`',REPLACE(t.COLUMN_NAME,'`','``'),'`') ORDER BY t.ORDINAL_POSITION SEPARATOR ',') INTO @pos_columns FROM information_schema.COLUMNS t JOIN information_schema.COLUMNS s ON s.TABLE_SCHEMA=DATABASE() AND s.TABLE_NAME='tb_order_tracking_driver' AND s.COLUMN_NAME=t.COLUMN_NAME WHERE t.TABLE_SCHEMA=DATABASE() AND t.TABLE_NAME='hrdga_order_tracking_driver';
SET @pos_sql=CONCAT('INSERT INTO `hrdga_order_tracking_driver` (',@pos_columns,') SELECT ',@pos_columns,' FROM `tb_order_tracking_driver`');
PREPARE pos_stmt FROM @pos_sql; EXECUTE pos_stmt; DEALLOCATE PREPARE pos_stmt;
IF (SELECT COUNT(*) FROM `hrdga_order_tracking_driver`)<>(SELECT COUNT(*) FROM `tb_order_tracking_driver`) THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Copied row count mismatch tb_order_tracking_driver'; END IF;
SELECT GROUP_CONCAT(CONCAT('`',REPLACE(t.COLUMN_NAME,'`','``'),'`') ORDER BY t.ORDINAL_POSITION SEPARATOR ',') INTO @pos_columns FROM information_schema.COLUMNS t JOIN information_schema.COLUMNS s ON s.TABLE_SCHEMA=DATABASE() AND s.TABLE_NAME='tb_service_truk' AND s.COLUMN_NAME=t.COLUMN_NAME WHERE t.TABLE_SCHEMA=DATABASE() AND t.TABLE_NAME='hrdga_service_truk';
SET @pos_sql=CONCAT('INSERT INTO `hrdga_service_truk` (',@pos_columns,') SELECT ',@pos_columns,' FROM `tb_service_truk`');
PREPARE pos_stmt FROM @pos_sql; EXECUTE pos_stmt; DEALLOCATE PREPARE pos_stmt;
IF (SELECT COUNT(*) FROM `hrdga_service_truk`)<>(SELECT COUNT(*) FROM `tb_service_truk`) THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Copied row count mismatch tb_service_truk'; END IF;
SELECT GROUP_CONCAT(CONCAT('`',REPLACE(t.COLUMN_NAME,'`','``'),'`') ORDER BY t.ORDINAL_POSITION SEPARATOR ',') INTO @pos_columns FROM information_schema.COLUMNS t JOIN information_schema.COLUMNS s ON s.TABLE_SCHEMA=DATABASE() AND s.TABLE_NAME='tb_tamu' AND s.COLUMN_NAME=t.COLUMN_NAME WHERE t.TABLE_SCHEMA=DATABASE() AND t.TABLE_NAME='hrdga_tamu';
SET @pos_sql=CONCAT('INSERT INTO `hrdga_tamu` (',@pos_columns,') SELECT ',@pos_columns,' FROM `tb_tamu`');
PREPARE pos_stmt FROM @pos_sql; EXECUTE pos_stmt; DEALLOCATE PREPARE pos_stmt;
IF (SELECT COUNT(*) FROM `hrdga_tamu`)<>(SELECT COUNT(*) FROM `tb_tamu`) THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Copied row count mismatch tb_tamu'; END IF;
SELECT GROUP_CONCAT(CONCAT('`',REPLACE(t.COLUMN_NAME,'`','``'),'`') ORDER BY t.ORDINAL_POSITION SEPARATOR ',') INTO @pos_columns FROM information_schema.COLUMNS t JOIN information_schema.COLUMNS s ON s.TABLE_SCHEMA=DATABASE() AND s.TABLE_NAME='tb_tamu_lby' AND s.COLUMN_NAME=t.COLUMN_NAME WHERE t.TABLE_SCHEMA=DATABASE() AND t.TABLE_NAME='hrdga_tamu_lby';
SET @pos_sql=CONCAT('INSERT INTO `hrdga_tamu_lby` (',@pos_columns,') SELECT ',@pos_columns,' FROM `tb_tamu_lby`');
PREPARE pos_stmt FROM @pos_sql; EXECUTE pos_stmt; DEALLOCATE PREPARE pos_stmt;
IF (SELECT COUNT(*) FROM `hrdga_tamu_lby`)<>(SELECT COUNT(*) FROM `tb_tamu_lby`) THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Copied row count mismatch tb_tamu_lby'; END IF;
SELECT GROUP_CONCAT(CONCAT('`',REPLACE(t.COLUMN_NAME,'`','``'),'`') ORDER BY t.ORDINAL_POSITION SEPARATOR ',') INTO @pos_columns FROM information_schema.COLUMNS t JOIN information_schema.COLUMNS s ON s.TABLE_SCHEMA=DATABASE() AND s.TABLE_NAME='tb_terima_paket' AND s.COLUMN_NAME=t.COLUMN_NAME WHERE t.TABLE_SCHEMA=DATABASE() AND t.TABLE_NAME='hrdga_terima_paket';
SET @pos_sql=CONCAT('INSERT INTO `hrdga_terima_paket` (',@pos_columns,') SELECT ',@pos_columns,' FROM `tb_terima_paket`');
PREPARE pos_stmt FROM @pos_sql; EXECUTE pos_stmt; DEALLOCATE PREPARE pos_stmt;
IF (SELECT COUNT(*) FROM `hrdga_terima_paket`)<>(SELECT COUNT(*) FROM `tb_terima_paket`) THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Copied row count mismatch tb_terima_paket'; END IF;
SELECT GROUP_CONCAT(CONCAT('`',REPLACE(t.COLUMN_NAME,'`','``'),'`') ORDER BY t.ORDINAL_POSITION SEPARATOR ',') INTO @pos_columns FROM information_schema.COLUMNS t JOIN information_schema.COLUMNS s ON s.TABLE_SCHEMA=DATABASE() AND s.TABLE_NAME='tb_tmp_lap_distribusi' AND s.COLUMN_NAME=t.COLUMN_NAME WHERE t.TABLE_SCHEMA=DATABASE() AND t.TABLE_NAME='hrdga_tmp_lap_distribusi';
SET @pos_sql=CONCAT('INSERT INTO `hrdga_tmp_lap_distribusi` (',@pos_columns,') SELECT ',@pos_columns,' FROM `tb_tmp_lap_distribusi`');
PREPARE pos_stmt FROM @pos_sql; EXECUTE pos_stmt; DEALLOCATE PREPARE pos_stmt;
IF (SELECT COUNT(*) FROM `hrdga_tmp_lap_distribusi`)<>(SELECT COUNT(*) FROM `tb_tmp_lap_distribusi`) THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Copied row count mismatch tb_tmp_lap_distribusi'; END IF;
INSERT INTO hrdga_docsdig_access(username,user_id) SELECT u.username,u.id FROM hrdga_users u WHERE BINARY u.username IN ('admin','HRD2','GA1') AND u.password<>'' AND (SELECT COUNT(*) FROM hrdga_users x WHERE BINARY x.username=BINARY u.username)=1;
COMMIT;
SET SESSION sql_mode=old_sql_mode;
SET SESSION group_concat_max_len=old_group_concat;
SELECT 'INSTALLED: source tables untouched; only new POS tables populated' AS result;
SELECT (SELECT COUNT(*) FROM tb_user) AS source_accounts,(SELECT COUNT(*) FROM hrdga_users) AS pos_accounts;
SELECT username,user_id FROM hrdga_docsdig_access;
END$$
CALL pos_20261203_copy_install()$$
DROP PROCEDURE pos_20261203_copy_install$$
DELIMITER ;
