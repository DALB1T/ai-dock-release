# AI DOCK 한 줄 설치 (로그인 필요 없음): 공개 저장소의 최신 설치 파일을 받아 설치 마법사를 실행
#   irm https://raw.githubusercontent.com/DALB1T/ai-dock-release/main/install-online.ps1 | iex
# 이 파일은 BOM 없는 UTF-8 로 저장할 것: irm | iex 는 맨 앞 BOM 을 명령으로 읽어 첫 줄부터 오류가 남.
$ErrorActionPreference = 'Stop'
$ProgressPreference = 'SilentlyContinue'
[Net.ServicePointManager]::SecurityProtocol = [Net.ServicePointManager]::SecurityProtocol -bor [Net.SecurityProtocolType]::Tls12
$url = 'https://github.com/DALB1T/ai-dock-release/releases/latest/download/AiDock-win-x64.zip'
$work = Join-Path $env:TEMP ('AiDock-Install-' + [guid]::NewGuid().ToString('N'))
$zip = Join-Path $work 'AiDock-win-x64.zip'
$dest = Join-Path $work 'package'
New-Item -ItemType Directory -Path $dest -Force | Out-Null
try {
    Write-Host 'AI DOCK 최신 버전 다운로드 중...'
    Invoke-WebRequest -Uri $url -OutFile $zip -UseBasicParsing
    Unblock-File -LiteralPath $zip
    Expand-Archive -LiteralPath $zip -DestinationPath $dest -Force
    Get-ChildItem -LiteralPath $dest -Recurse -File | Unblock-File
    # 설치 마법사는 새 PowerShell 에서 실행 정책을 이번만 풀고 실행
    # (새 PC 는 기본이 '스크립트 실행 금지' 라서 & install.ps1 로 바로 부르면 막힘)
    $ps = Join-Path $env:SystemRoot 'System32\WindowsPowerShell\v1.0\powershell.exe'
    & $ps -NoProfile -ExecutionPolicy Bypass -File (Join-Path $dest 'install.ps1')
    if ($LASTEXITCODE -and $LASTEXITCODE -ne 0) { throw "설치 실패 (코드 $LASTEXITCODE)" }
}
catch {
    Write-Host ''
    Write-Host ('설치하지 못했어요: ' + $_.Exception.Message) -ForegroundColor Red
    Write-Host '같은 명령을 다시 실행하거나, 릴리스 페이지에서 zip 을 받아 설치.cmd 를 실행하세요:' -ForegroundColor Yellow
    Write-Host '  https://github.com/DALB1T/ai-dock-release/releases/latest'
}
finally { Remove-Item $work -Recurse -Force -ErrorAction SilentlyContinue }
