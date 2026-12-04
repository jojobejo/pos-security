<?php
// Creates an isolated fixture only; never changes the source databases.
if (PHP_SAPI !== 'cli') exit(1);
$target = $argv[1] ?? '';
if (!preg_match('/^codex_pos_hrdga_test_[0-9_]+$/D', $target)) throw new RuntimeException('Invalid test database name');
$db = new mysqli('localhost', 'root', '');
$db->set_charset('utf8mb4');
mysqli_report(MYSQLI_REPORT_ERROR | MYSQLI_REPORT_STRICT);
$db->query("CREATE DATABASE `$target` CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci");
$mapping = fopen(__DIR__.'/../database/migration-hrdga-20261203/table-mapping.csv','r');
fgetcsv($mapping); $sources=['tb_users'];
while($row=fgetcsv($mapping)) if(in_array($row[2],['RENAME','COPY'],true)) $sources[]=$row[0];
foreach(array_unique($sources) as $source) {
    $db->query("CREATE TABLE `$target`.`$source` LIKE kiucoid_kpi.`$source`");
    $db->query("INSERT INTO `$target`.`$source` SELECT * FROM kiucoid_kpi.`$source`");
    echo "Cloned $source\n";
}
echo "Fixture ready: $target\n";
