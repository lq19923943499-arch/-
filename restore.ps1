# 重组 视觉跟随实验_精简包.zip （Windows PowerShell）
# 用法： powershell -NoProfile -File .\restore.ps1
$ErrorActionPreference = "Stop"
Set-Location -LiteralPath $PSScriptRoot
$base = "视觉跟随实验_精简包.zip"
$out = Join-Path $PWD $base
if (Test-Path -LiteralPath $out) { Remove-Item -LiteralPath $out -Force }
$in = [System.IO.File]::Open($out, 'Create', 'Write', 'None')
try {
  Get-ChildItem -LiteralPath $PWD -Filter "$base.*" | Where-Object { $_.Name -match '\.zip\.\d{3}$' } |
    Sort-Object Name | ForEach-Object {
      Write-Host ("appending " + $_.Name)
      $fs = [System.IO.File]::Open($_.FullName, 'Open', 'Read', 'Read')
      try { $fs.CopyTo($in) } finally { $fs.Dispose() }
    }
} finally { $in.Dispose() }
Get-Item -LiteralPath $out | Select-Object Name, Length
Get-FileHash -LiteralPath $out -Algorithm SHA256
