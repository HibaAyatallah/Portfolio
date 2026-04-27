# Script to setup project images for the portfolio
$destDir = "assets/projects"
if (!(Test-Path $destDir)) { New-Item -ItemType Directory -Path $destDir }

$images = @{
    "C:\Users\hibaa\.gemini\antigravity\brain\72b4a47a-f0d4-4ca5-92cc-2fcb1a990b2f\influence_network_mockup_1777037425565.png" = "assets/projects/influence_network.png"
    "C:\Users\hibaa\.gemini\antigravity\brain\72b4a47a-f0d4-4ca5-92cc-2fcb1a990b2f\lancast_mockup_1777037442134.png" = "assets/projects/lancast.png"
    "C:\Users\hibaa\.gemini\antigravity\brain\72b4a47a-f0d4-4ca5-92cc-2fcb1a990b2f\flowerstore_mockup_1777037459491.png" = "assets/projects/flowerstore.png"
    "C:\Users\hibaa\.gemini\antigravity\brain\72b4a47a-f0d4-4ca5-92cc-2fcb1a990b2f\weather_app_mockup_1777037475868.png" = "assets/projects/weather.png"
    "C:\Users\hibaa\.gemini\antigravity\brain\72b4a47a-f0d4-4ca5-92cc-2fcb1a990b2f\stock_management_mockup_1777037495452.png" = "assets/projects/stock.png"
    "C:\Users\hibaa\.gemini\antigravity\brain\72b4a47a-f0d4-4ca5-92cc-2fcb1a990b2f\hotel_management_mockup_1777037515511.png" = "assets/projects/hotel.png"
    "C:\Users\hibaa\.gemini\antigravity\brain\72b4a47a-f0d4-4ca5-92cc-2fcb1a990b2f\elearning_platform_mockup_1777037533089.png" = "assets/projects/elearning.png"
    "C:\Users\hibaa\.gemini\antigravity\brain\72b4a47a-f0d4-4ca5-92cc-2fcb1a990b2f\breast_cancer_detection_mockup_1777038074898.png" = "assets/projects/breast_cancer.png"
}

foreach ($src in $images.Keys) {
    if (Test-Path $src) {
        Copy-Item $src -Destination $images[$src] -Force
        Write-Host "Copied $src to $($images[$src])"
    } else {
        Write-Warning "Source file not found: $src"
    }
}
