# Installs the newest VoiceFlow on Windows 11:
#   irm https://raw.githubusercontent.com/NandiVardhan2007/VoiceFlow-Releases/main/install.ps1 | iex
# Set $env:VOICEFLOW_CHECK_ONLY = 1 first to download and verify without installing.
& {
    $ErrorActionPreference = 'Stop'
    $ProgressPreference = 'SilentlyContinue' # the old progress bar makes downloads many times slower
    [Net.ServicePointManager]::SecurityProtocol = [Net.ServicePointManager]::SecurityProtocol -bor 3072
    function Stop-Here($why) { Write-Host "  $why" -ForegroundColor Red }

    Write-Host "`n  VoiceFlow" -ForegroundColor White
    if ([Environment]::OSVersion.Version.Build -lt 22000) { return Stop-Here 'VoiceFlow needs Windows 11.' }
    if (-not [Environment]::Is64BitOperatingSystem) { return Stop-Here 'VoiceFlow needs 64-bit Windows.' }
    $file = $null
    try {
        try { $release = Invoke-RestMethod 'https://api.github.com/repos/NandiVardhan2007/VoiceFlow-Releases/releases/latest' -Headers @{ 'User-Agent' = 'VoiceFlow' } -TimeoutSec 20 }
        catch { return Stop-Here 'GitHub could not be reached. Check your connection and try again.' }
        $asset = $release.assets | Where-Object { $_.name -match '^VoiceFlow-Setup-[\d.]+\.exe$' } | Select-Object -First 1
        if (-not $asset -or $asset.digest -notmatch '^sha256:') { return Stop-Here 'The newest release has no installer for Windows yet.' }
        Write-Host "  Downloading $($release.tag_name) ($([math]::Round($asset.size / 1MB)) MB)..."
        $file = Join-Path ([IO.Path]::GetTempPath()) ("VoiceFlow-" + [guid]::NewGuid().ToString('N') + '.exe')
        for ($try = 1; $true; $try++) {
            try { Invoke-WebRequest $asset.browser_download_url -OutFile $file -UseBasicParsing -TimeoutSec 600; break }
            catch { if ($try -ge 3) { return Stop-Here 'The download stopped. Check your connection and try again.' }; Start-Sleep 2 }
        }
        if ((Get-FileHash $file -Algorithm SHA256).Hash -ne $asset.digest.Substring(7)) { return Stop-Here 'The download was damaged. Please try again.' }
        if ($env:VOICEFLOW_CHECK_ONLY) { Write-Host '  Downloaded and verified. Nothing was installed.' -ForegroundColor Green; return }
        Write-Host '  Installing...'
        $setup = Start-Process $file -ArgumentList '/VERYSILENT', '/SUPPRESSMSGBOXES', '/NORESTART', '/TASKS=desktop' -PassThru -Wait
        $app = Join-Path $env:LOCALAPPDATA 'Programs\VoiceFlow\VoiceFlow.exe'
        if ($setup.ExitCode -ne 0 -or -not (Test-Path $app)) { return Stop-Here "It could not be installed (code $($setup.ExitCode)). Close VoiceFlow if it is open, then try again." }
        Start-Process $app
        Write-Host "  Done. VoiceFlow is opening.`n" -ForegroundColor Green
    }
    finally { if ($file -and (Test-Path $file)) { Remove-Item $file -Force -ErrorAction SilentlyContinue } }
}
