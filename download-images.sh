#!/bin/bash

# ================================
# S Alarm - Image Download Script
# ================================

echo "🖼️  S Alarm Image Setup Script"
echo "================================"
echo ""

# Create image directories
echo "📁 Creating image directories..."
mkdir -p images/gallery
mkdir -p images/slides

echo "✅ Directories created!"
echo ""

# Option 1: Download from original salarm.hr website
echo "📥 Option 1: Download images from original website"
echo "=================================================="
read -p "Do you want to download images from salarm.hr? (y/n): " download_original

if [ "$download_original" = "y" ] || [ "$download_original" = "Y" ]; then
    echo "Downloading from salarm.hr..."

    # Download logo
    curl -f -o images/logo.png https://salarm.hr/img/logo.png 2>/dev/null || echo "⚠️  Logo not found"

    # Download slides
    curl -f -o images/slides/01.jpg https://salarm.hr/img/slides/01.jpg 2>/dev/null || echo "⚠️  Slide 1 not found"
    curl -f -o images/slides/02.jpg https://salarm.hr/img/slides/02.jpg 2>/dev/null || echo "⚠️  Slide 2 not found"
    curl -f -o images/slides/03.jpg https://salarm.hr/img/slides/03.jpg 2>/dev/null || echo "⚠️  Slide 3 not found"

    # Download gallery images
    curl -f -o images/gallery/01.jpg https://salarm.hr/img/fotogalerija/01.jpg 2>/dev/null || echo "⚠️  Gallery image not found"

    # Use slides as hero and about images
    if [ -f "images/slides/01.jpg" ]; then
        cp images/slides/01.jpg images/hero-bg.jpg
        echo "✅ Hero background created from slide 1"
    fi

    if [ -f "images/slides/02.jpg" ]; then
        cp images/slides/02.jpg images/about-security.jpg
        echo "✅ About image created from slide 2"
    fi

    # Copy gallery image to fill all 4 slots
    if [ -f "images/gallery/01.jpg" ]; then
        cp images/gallery/01.jpg images/gallery/02.jpg
        cp images/gallery/01.jpg images/gallery/03.jpg
        cp images/gallery/01.jpg images/gallery/04.jpg
        echo "✅ Gallery images populated"
    fi

    echo "✅ Download from original site complete!"
fi

echo ""

# Option 2: Download placeholder images from Unsplash
echo "📥 Option 2: Download placeholder images from Unsplash"
echo "======================================================="
read -p "Do you want to download placeholder images? (y/n): " download_placeholder

if [ "$download_placeholder" = "y" ] || [ "$download_placeholder" = "Y" ]; then
    echo "Downloading placeholder images..."

    # Hero background - security camera
    curl -L -o images/hero-bg.jpg "https://source.unsplash.com/1920x1080/?security,camera,surveillance"
    echo "✅ Hero background downloaded"

    # About section - security technology
    curl -L -o images/about-security.jpg "https://source.unsplash.com/800x600/?security,technology,professional"
    echo "✅ About section image downloaded"

    # Gallery images
    curl -L -o images/gallery/01.jpg "https://source.unsplash.com/800x600/?cctv,surveillance"
    echo "✅ Gallery image 1 downloaded"

    curl -L -o images/gallery/02.jpg "https://source.unsplash.com/800x600/?alarm,security"
    echo "✅ Gallery image 2 downloaded"

    curl -L -o images/gallery/03.jpg "https://source.unsplash.com/800x600/?access,control"
    echo "✅ Gallery image 3 downloaded"

    curl -L -o images/gallery/04.jpg "https://source.unsplash.com/800x600/?smart,home,automation"
    echo "✅ Gallery image 4 downloaded"

    echo "✅ Placeholder images complete!"
fi

echo ""

# Create a simple favicon if it doesn't exist
if [ ! -f "images/favicon.png" ]; then
    echo "📝 Note: You'll need to create a favicon.png (32x32 or 64x64 pixels)"
    echo "   You can use a free favicon generator like https://favicon.io/"
fi

echo ""
echo "================================"
echo "✅ Image setup complete!"
echo "================================"
echo ""
echo "Summary:"
ls -lh images/ 2>/dev/null || echo "No images found yet"
echo ""
ls -lh images/gallery/ 2>/dev/null || echo "No gallery images found yet"
echo ""
echo "Next steps:"
echo "1. Review the images in the images/ folder"
echo "2. Replace placeholder images with actual S Alarm photos"
echo "3. Add a favicon.png (32x32px)"
echo "4. Test the website locally"
echo "5. Deploy to GitHub Pages"
echo ""
echo "🚀 Happy coding!"
