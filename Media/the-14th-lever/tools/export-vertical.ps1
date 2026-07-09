# Export a vertical snippet from a master file using FFmpeg.
# Requires FFmpeg on PATH. Reads paths from .env when present.
param(
    [Parameter(Mandatory = $true)]
    [string]$InputFile,

    [Parameter(Mandatory = $true)]
    [string]$OutputFile,

    [string]$InPoint = "00:00:00",
    [string]$Duration = "00:01:00"
)

$ErrorActionPreference = "Stop"

# Load optional .env from project root (portable path via env or default)
$envFile = if ($env:FUTURE_FOUNDATIONS_ROOT) {
    Join-Path $env:FUTURE_FOUNDATIONS_ROOT ".env"
} else {
    "S:/projects/FutureFoundations/.env"
}

if (Test-Path $envFile) {
    Get-Content $envFile | ForEach-Object {
        if ($_ -match '^\s*([^#][^=]+)=(.*)$') {
            Set-Item -Path "env:$($matches[1].Trim())" -Value $matches[2].Trim()
        }
    }
}

$ffmpeg = if ($env:FFMPEG_PATH) { $env:FFMPEG_PATH } else { "ffmpeg" }

& $ffmpeg -y `
    -ss $InPoint -i $InputFile -t $Duration `
    -vf "scale=1080:1920:force_original_aspect_ratio=increase,crop=1080:1920" `
    -c:v libx264 -preset medium -crf 20 `
    -c:a aac -b:a 192k `
    $OutputFile

Write-Host "Exported: $OutputFile"
