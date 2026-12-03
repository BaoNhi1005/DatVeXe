# EcoBus - Backup 8 databases before a clean reinstall.
# Run: powershell -NoProfile -ExecutionPolicy Bypass -File scripts\backup-databases.ps1
param([string]$DbPassword = '')
$ErrorActionPreference = 'Stop'
$Root = Split-Path -Parent $PSScriptRoot
$BackupDir = Join-Path $Root 'backups'
New-Item -ItemType Directory -Force $BackupDir | Out-Null

$mysqlDump = @('C:\laragon', 'D:\laragon', 'E:\laragon') | ForEach-Object {
  Get-ChildItem "$_\bin\mysql\*\bin\mysqldump.exe" -ErrorAction SilentlyContinue
} | Sort-Object FullName -Descending | Select-Object -First 1
if (-not $mysqlDump) {
  $mysqlDump = Get-ChildItem 'C:\Program Files\MySQL\MySQL Server *\bin\mysqldump.exe' -ErrorAction SilentlyContinue |
    Sort-Object FullName -Descending | Select-Object -First 1
}
if (-not $mysqlDump) { Write-Host 'Khong tim thay mysqldump.exe. Hay dung HeidiSQL/Workbench de Export truoc.' -ForegroundColor Red; exit 1 }

$stamp = Get-Date -Format 'yyyyMMdd_HHmmss'
$backupFile = Join-Path $BackupDir "ecobus_backup_$stamp.sql"
$dumpArgs = @(
  '--user=root', '--host=127.0.0.1', '--protocol=TCP', '--default-character-set=utf8mb4',
  '--force', '--single-transaction', '--routines', '--triggers', '--events',
  '--databases', 'user_db', 'trip_db', 'booking_db', 'payment_db',
  'notification_db', 'voucher_db', 'dispatch_db', 'analytic_db',
  "--result-file=$backupFile"
)
if ($DbPassword) { $dumpArgs += "--password=$DbPassword" }
& $mysqlDump.FullName @dumpArgs
if ($LASTEXITCODE -ne 0) { Write-Host 'Backup that bai. Khong chay reset SQL.' -ForegroundColor Red; exit $LASTEXITCODE }
Write-Host "Backup thanh cong: $backupFile" -ForegroundColor Green
