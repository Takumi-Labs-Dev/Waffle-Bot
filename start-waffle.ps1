# Creates .env on the first run, then builds and starts Waffle in Docker.
Set-Location -LiteralPath $PSScriptRoot

if (-not (Test-Path .env)) {
    $id     = (Read-Host "Application ID").Trim()
    $token  = (Read-Host "Bot token").Trim()
    $secret = (Read-Host "OAuth2 client secret").Trim()
    if (-not ($id -and $token -and $secret)) { Write-Host "All three values are required. Run this again."; exit 1 }

    $bytes = New-Object byte[] 32
    [Security.Cryptography.RandomNumberGenerator]::Create().GetBytes($bytes)
    $session = -join ($bytes | ForEach-Object { $_.ToString("x2") })

    $text = Get-Content .env.example -Raw
    $text = $text.Replace("your_application_id_here", $id).Replace("your_bot_token_here", $token)
    $text = $text.Replace("your_client_secret_here", $secret).Replace("your_random_secret_here", $session)
    [IO.File]::WriteAllText((Join-Path $PSScriptRoot ".env"), $text)
}

docker compose up --build -d
if ($LASTEXITCODE -ne 0) { Write-Host "Docker failed. Is Docker Desktop running?"; exit 1 }
docker compose ps
Write-Host "Open http://localhost:3003"
