Set-ExecutionPolicy Bypass -Scope Process -Force
$ErrorActionPreference = "Stop"
$possibleJavaPaths = @(
    "C:\Program Files\Eclipse Adoptium\jdk-17.0.18.8-hotspot",
    "C:\Program Files\Java\jdk-17*",
    "C:\Program Files\Microsoft\jdk-17*"
)
if (-not $env:JAVA_HOME) {
    foreach ($path in $possibleJavaPaths) {
        $foundPath = Resolve-Path $path -ErrorAction SilentlyContinue
        if ($foundPath) { $env:JAVA_HOME = $foundPath.Path; break }
    }
}
if ($env:JAVA_HOME) { $env:Path = "$env:JAVA_HOME\bin;$env:Path" }
$keystorePath = "android\app\release.keystore"
if (-not (Test-Path $keystorePath)) {
    & "$env:JAVA_HOME\bin\keytool.exe" -genkeypair -v -keystore $keystorePath -alias app_release -keyalg RSA -keysize 2048 -validity 3650 -storepass "SN_Release_2026!" -keypass "SN_Release_2026!" -dname "CN=SweetNectar"
}
Write-Host "Keystore: $keystorePath"
