
$BaseURL = "https://raw.githubusercontent.com/404reese/AGX/main/experiments"

$DownloadDir = Join-Path $PWD "Downloaded_Experiments"

New-Item -ItemType Directory -Force -Path $DownloadDir | Out-Null

Write-Host ""
Write-Host "=============================="
Write-Host "     EXPERIMENT DOWNLOADER"
Write-Host "=============================="

for ($i = 1; $i -le 8; $i++) {
    Write-Host "$i. Experiment $i"
}

Write-Host "0. Download All"
Write-Host "=============================="

$choice = Read-Host "Select experiment (0-8)"

if ($choice -notmatch '^[0-8]$') {
    Write-Host "Invalid selection!"
    exit
}

if ($choice -eq "0") {
    $experiments = 1..8
}
else {
    $experiments = @([int]$choice)
}

foreach ($i in $experiments) {

    Write-Host ""
    Write-Host "Downloading Experiment $i..."

    foreach ($ext in @("ipynb", "md")) {

        $filename = "exp$i.$ext"
        $url = "$BaseURL/$filename"
        $destination = Join-Path $DownloadDir $filename

        try {
            Invoke-WebRequest `
                -Uri $url `
                -OutFile $destination `
                -UseBasicParsing `
                -ErrorAction Stop

            Write-Host "[OK] $filename" -ForegroundColor Green
        }
        catch {
            Write-Host "[FAILED] $filename" -ForegroundColor Red

            if (Test-Path $destination) {
                Remove-Item $destination -Force
            }
        }
    }
}

Write-Host ""
Write-Host "=============================="
Write-Host "Download process completed!"
Write-Host "Location: $DownloadDir"
Write-Host "=============================="

Read-Host "Press Enter to exit"
