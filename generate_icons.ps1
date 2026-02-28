# Script to generate app icons using @capacitor/assets
# Usage: Place your icon.png and splash.png in the "resources" folder, then run this script.

$ErrorActionPreference = "Stop"

Write-Host "Checking resources..."
$resourcesPath = "resources"
$iconPath = "$resourcesPath\icon.png"
$splashPath = "$resourcesPath\splash.png"

if (-not (Test-Path $iconPath)) {
    Write-Warning "Missing icon.png in resources folder."
    Write-Host "Please save your app icon as 'resources\icon.png'"
    Write-Host "Recommended size: 1024x1024 px"
    exit 1
}

if (-not (Test-Path $splashPath)) {
    Write-Warning "Missing splash.png in resources folder."
    Write-Host "Please save your splash screen as 'resources\splash.png'"
    Write-Host "Recommended size: 2732x2732 px"
    # Optional: Copy icon to splash if missing
    Write-Host "Copying icon.png to splash.png as fallback..."
    Copy-Item $iconPath $splashPath
}

Write-Host "Generating icons and splash screens..."

# Run capacitor-assets
# We use npx to run the local binary
# --android: generate for android
# --assetPath: default is assets, we use resources if needed, but the tool expects 'assets' in root by default or we can config it.
# Actually, the tool looks for assets/icon.png by default.
# But we put them in 'resources'. 
# Let's move them to 'assets' folder temporarily if needed or pass arguments.
# Documentation says: Place source images in assets/ folder.
# assets/icon.png
# assets/splash.png
# So let's create 'assets' folder in root if not exists and copy from resources.

if (-not (Test-Path "assets")) {
    New-Item -ItemType Directory -Path "assets" | Out-Null
}

Copy-Item $iconPath "assets\icon.png" -Force
Copy-Item $splashPath "assets\splash.png" -Force

Write-Host "Running @capacitor/assets generate..."
# Generate for android
cmd /c "npx @capacitor/assets generate --android --iconBackgroundColor #ffffff --splashBackgroundColor #ffffff"

Write-Host "Updating web favicon..."
# Copy icon to public/favicon.ico (might need conversion, but modern browsers support png favicons usually, but file extension matters)
# We will just copy it as png and also try to rename to ico? No, better to keep it simple.
Copy-Item $iconPath "public\favicon.ico" -Force
Copy-Item $iconPath "public\logo.png" -Force

# Update the logo used in the app code
Write-Host "Updating src/assets/logo.png..."
Copy-Item $iconPath "src\assets\logo.png" -Force

Write-Host "Icons generated successfully!"
Write-Host "You may need to rebuild the android app to see changes."
