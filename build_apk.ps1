# Set execution policy to bypass to allow running scripts
Set-ExecutionPolicy Bypass -Scope Process -Force

# Set JAVA_HOME explicitly if not found
if (-not $env:JAVA_HOME) {
    $possibleJavaPaths = @(
        "C:\Program Files\Eclipse Adoptium\jdk-17.0.18.8-hotspot",
        "C:\Program Files\Java\jdk-17*",
        "C:\Program Files\Microsoft\jdk-17*"
    )
    
    foreach ($path in $possibleJavaPaths) {
        $foundPath = Resolve-Path $path -ErrorAction SilentlyContinue
        if ($foundPath) {
            $env:JAVA_HOME = $foundPath.Path
            Write-Host "Set JAVA_HOME to $env:JAVA_HOME"
            break
        }
    }
}

# Add Java bin to path
if ($env:JAVA_HOME) {
    $env:Path = "$env:JAVA_HOME\bin;$env:Path"
} else {
    Write-Warning "JAVA_HOME could not be automatically determined. Build might fail if Java is not in PATH."
}

# Add node to path
$env:Path += ";C:\Program Files\nodejs"

# Build the web app
Write-Host "Building web app..."
npm run build

# Sync capacitor
Write-Host "Syncing capacitor..."
npx cap sync android

# Patch capacitor.build.gradle to downgrade Java version from 21 to 17
$capacitorBuildGradle = "android/app/capacitor.build.gradle"
if (Test-Path $capacitorBuildGradle) {
    Write-Host "Patching capacitor.build.gradle to use Java 17..."
    (Get-Content $capacitorBuildGradle) -replace 'JavaVersion.VERSION_21', 'JavaVersion.VERSION_17' | Set-Content $capacitorBuildGradle
}

# Build the APK
Write-Host "Building APK..."
cd android
if (Test-Path "gradlew.bat") {
    .\gradlew.bat assembleDebug
} elseif (Test-Path "gradlew") {
    .\gradlew assembleDebug
} else {
    Write-Error "gradlew not found in android directory"
    exit 1
}
cd ..

# Check if APK exists and copy it
$apkPath = "android/app/build/outputs/apk/debug/app-debug.apk"
if (Test-Path $apkPath) {
    Copy-Item $apkPath -Destination "app-debug.apk"
    Write-Host "APK built successfully! Found at app-debug.apk"
} else {
    Write-Host "Error: APK not found at $apkPath"
}
