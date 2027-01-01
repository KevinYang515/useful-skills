<#
.SYNOPSIS
  Quick 5-hour & weekly quota check across Antigravity (AGY), Codex CLI, and Claude Code CLI
  before dispatching a multi-model Quant Research Loop batch.
#>

Write-Host "=== 1. Antigravity (AGY) Quota ===" -ForegroundColor Cyan
try {
    agy usage 2>&1 | ForEach-Object { Write-Host $_ }
} catch {
    Write-Host "agy usage unavailable: $_" -ForegroundColor Yellow
}

Write-Host "`n=== 2. Codex CLI Local Rate-Limits Snapshot ===" -ForegroundColor Cyan
$codexSessions = Get-ChildItem "$env:USERPROFILE\.codex\sessions" -Recurse -Filter "*.jsonl" -ErrorAction SilentlyContinue |
    Sort-Object LastWriteTime -Descending | Select-Object -First 8

$found = $false
foreach ($f in $codexSessions) {
    $lines = Get-Content $f.FullName -Tail 80 -ErrorAction SilentlyContinue
    for ($i = $lines.Count - 1; $i -ge 0; $i--) {
        if ($lines[$i] -match '"rate_limits"\s*:\s*\{') {
            try {
                $obj = $lines[$i] | ConvertFrom-Json
                $rl = $null
                if ($obj.payload -and $obj.payload.rate_limits) { $rl = $obj.payload.rate_limits }
                elseif ($obj.rate_limits) { $rl = $obj.rate_limits }
                if ($rl -and $rl.primary) {
                    $pUsed = [math]::Round([double]$rl.primary.used_percent, 1)
                    $pRem  = [math]::Round(100.0 - $pUsed, 1)
                    $sUsed = if ($rl.secondary) { [math]::Round([double]$rl.secondary.used_percent, 1) } else { $null }
                    $sRem  = if ($null -ne $sUsed) { [math]::Round(100.0 - $sUsed, 1) } else { $null }
                    $now = Get-Date
                    $pResetDt = if ($rl.primary.resets_at) { [DateTimeOffset]::FromUnixTimeSeconds([long]$rl.primary.resets_at).ToLocalTime().DateTime } else { $null }
                    $sResetDt = if ($rl.secondary -and $rl.secondary.resets_at) { [DateTimeOffset]::FromUnixTimeSeconds([long]$rl.secondary.resets_at).ToLocalTime().DateTime } else { $null }
                    $pReset = if ($pResetDt) { $pResetDt.ToString("yyyy-MM-dd HH:mm") } else { "n/a" }
                    $sReset = if ($sResetDt) { $sResetDt.ToString("yyyy-MM-dd HH:mm") } else { "n/a" }
                    if ($pResetDt -and $pResetDt -lt $now) { $pRem = 100.0; $pReset = "$pReset -> RESET!" }
                    if ($sResetDt -and $sResetDt -lt $now) { $sRem = 100.0; $sReset = "$sReset -> RESET!" }
                    Write-Host ("Source: {0} (LastWrite: {1})" -f $f.Name, $f.LastWriteTime.ToString("yyyy-MM-dd HH:mm"))
                    Write-Host ("Codex 5-Hour Remaining : {0}% (resets {1})" -f $pRem, $pReset)
                    Write-Host ("Codex Weekly Remaining : {0}% (resets {1})" -f $sRem, $sReset)
                    $found = $true
                    break
                }
            } catch {}
        }
    }
    if ($found) { break }
}
if (-not $found) {
    Write-Host "No recent rate_limits found in ~/.codex/sessions" -ForegroundColor Yellow
}

Write-Host "`n=== 3. Claude Code CLI Note ===" -ForegroundColor Cyan
Write-Host "Claude Code CLI does not expose a non-interactive usage command; track 5h/weekly load by batch count & report any rate-limit warning immediately."
