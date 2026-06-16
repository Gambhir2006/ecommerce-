$jwtSecret = -join ((48..57)+(65..90)+(97..122) | Get-Random -Count 32 | ForEach-Object {[char]$_})
$authSecret = -join ((48..57)+(65..90)+(97..122) | Get-Random -Count 32 | ForEach-Object {[char]$_})

$content = Get-Content .env.local
$content = $content -replace 'your_jwt_secret_key_here', $jwtSecret
$content = $content -replace 'your_nextauth_secret_here', $authSecret
$content | Set-Content .env.local

Write-Host "Environment variables updated successfully"
Write-Host "JWT_SECRET: $jwtSecret"
Write-Host "NEXTAUTH_SECRET: $authSecret"
