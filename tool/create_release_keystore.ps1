<#
.SYNOPSIS
  Securely generates a production Android Release Keystore for Quotely
  without exposing passwords in chat logs, shell history, or Git.
#>
$ErrorActionPreference = "Stop"

$projectRoot = Split-Path -Parent $PSScriptRoot
$keystoreDir = Join-Path $projectRoot "android\keystore"
$keystorePath = Join-Path $keystoreDir "quotely-release.jks"
$keyPropsPath = Join-Path $projectRoot "android\key.properties"

if (Test-Path $keystorePath) {
    Write-Error "Refusing to overwrite existing keystore at: $keystorePath"
    exit 1
}

if (Test-Path $keyPropsPath) {
    Write-Error "Refusing to overwrite existing key.properties at: $keyPropsPath"
    exit 1
}

New-Item -ItemType Directory -Force -Path $keystoreDir | Out-Null

$storePassSecure = Read-Host -Prompt "Enter NEW Release Keystore password (min 6 chars)" -AsSecureString
$keyPassSecure = Read-Host -Prompt "Enter Key password (press Enter to reuse keystore password)" -AsSecureString

$bstrStore = [System.Runtime.InteropServices.Marshal]::SecureStringToBSTR($storePassSecure)
$storePass = [System.Runtime.InteropServices.Marshal]::PtrToStringAuto($bstrStore)
[System.Runtime.InteropServices.Marshal]::ZeroFreeBSTR($bstrStore)

$bstrKey = [System.Runtime.InteropServices.Marshal]::SecureStringToBSTR($keyPassSecure)
$keyPass = [System.Runtime.InteropServices.Marshal]::PtrToStringAuto($bstrKey)
[System.Runtime.InteropServices.Marshal]::ZeroFreeBSTR($bstrKey)

if ([string]::IsNullOrEmpty($keyPass)) {
    $keyPass = $storePass
}

& keytool -genkey -v `
    -keystore $keystorePath `
    -keyalg RSA `
    -keysize 2048 `
    -validity 10000 `
    -alias quotely `
    -storepass $storePass `
    -keypass $keyPass `
    -dname "CN=Quotely, OU=Mobile, O=Quotely, L=Local, S=Local, C=US"

$escapedPath = ($keystorePath -replace "\\", "/")
@(
    "storePassword=$storePass"
    "keyPassword=$keyPass"
    "keyAlias=quotely"
    "storeFile=$escapedPath"
) | Set-Content -Path $keyPropsPath -Encoding UTF8

Write-Host "Release keystore created safely outside Git." -ForegroundColor Green
Write-Host "Next: run 'flutter build apk --release --no-pub' to build the signed Release APK."
