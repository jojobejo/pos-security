param(
    [ValidateSet('local','production')][string]$Target = 'local',
    [string]$Server = 'localhost',
    [string]$DatabaseUser = 'root',
    [string]$OutputDirectory = 'C:/xampp/var/pos-security-migration-backups'
)
$ErrorActionPreference = 'Stop'
$databaseName = if ($Target -eq 'local') {'kiucoid_kpi'} else {'u676129830_karismaerp'}
New-Item -ItemType Directory -Force $OutputDirectory | Out-Null
$dumpFile = Join-Path $OutputDirectory ($databaseName + '-' + (Get-Date -Format yyyyMMdd-HHmmss) + '.sql')
# Password requested interactively; never stored in command arguments.
& 'C:/xampp/mysql/bin/mysqldump.exe' "--host=$Server" "--user=$DatabaseUser" --password --single-transaction --routines --triggers --events --hex-blob "--result-file=$dumpFile" $databaseName
if ($LASTEXITCODE -ne 0) {throw 'Backup failed; do not migrate. Partial output must not be used for restore.'}
Get-FileHash -Algorithm SHA256 -LiteralPath $dumpFile | Format-List
Write-Output "Backup saved: $dumpFile"
