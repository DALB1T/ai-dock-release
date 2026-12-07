# AI DOCK 한 줄 설치 (로그인 필요 없음): 공개 저장소의 최신 설치 파일을 받아 설치 마법사를 실행
#   irm https://raw.githubusercontent.com/DALB1T/ai-dock-release/main/install-online.ps1 | iex
$ErrorActionPreference = 'Stop'
$ProgressPreference = 'SilentlyContinue'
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
    & (Join-Path $dest 'install.ps1')
    if ($LASTEXITCODE -and $LASTEXITCODE -ne 0) { throw "설치 실패 (코드 $LASTEXITCODE)" }
}
finally { Remove-Item $work -Recurse -Force -ErrorAction SilentlyContinue }
