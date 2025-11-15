# 🚀 Quick Start Guide

Get your S Alarm website up and running in minutes!

## Step 1: Download Images

You have two options:

### Option A: Use the Download Script (Recommended)

```bash
cd salarm-website
./download-images.sh
```

This will guide you through downloading images from either:
- The original salarm.hr website
- Placeholder images from Unsplash

### Option B: Manual Download

1. Create the image folders:
   ```bash
   mkdir -p images/gallery
   ```

2. Add your images:
   - `images/hero-bg.jpg` (1920x1080px)
   - `images/about-security.jpg` (800x600px)
   - `images/gallery/01.jpg` through `04.jpg` (800x600px each)
   - `images/favicon.png` (32x32px)

## Step 2: Test Locally

### Using Python (Easiest)

```bash
# Make sure you're in the salarm-website folder
cd salarm-website

# Start the server
python -m http.server 8000

# Open your browser to:
# http://localhost:8000
```

### Using Node.js

```bash
npx http-server
# Opens at http://localhost:8080
```

### Using VS Code

1. Install "Live Server" extension
2. Right-click `index.html`
3. Click "Open with Live Server"

## Step 3: Deploy to GitHub Pages

### Quick Method

1. **Initialize Git**
   ```bash
   git init
   git add .
   git commit -m "Initial commit: S Alarm website"
   ```

2. **Create GitHub Repository**
   - Go to https://github.com/new
   - Name it `salarm-website` (or any name you prefer)
   - Don't initialize with README
   - Click "Create repository"

3. **Push to GitHub**
   ```bash
   git remote add origin https://github.com/YOUR_USERNAME/salarm-website.git
   git branch -M main
   git push -u origin main
   ```

4. **Enable GitHub Pages**
   - Go to your repository on GitHub
   - Click "Settings" → "Pages"
   - Under "Source", select "main" branch
   - Click "Save"
   - Wait 1-2 minutes

5. **Visit Your Site**
   ```
   https://YOUR_USERNAME.github.io/salarm-website/
   ```

## Step 4: Customize

### Change Colors

Edit `css/style.css` (lines 6-13):

```css
:root {
    --primary-color: #0066cc;     /* Change to your brand color */
    --secondary-color: #1a1a2e;
    --accent-color: #f39c12;
}
```

### Update Contact Info

Edit `index.html` (search for "contact" section):
- Phone numbers
- Email address
- Physical address
- Social media links

### Add Your Logo

1. Replace `images/logo.png` with your logo
2. Update the navbar in `index.html` if you want to use an image instead of the icon:

```html
<a href="#home" class="logo">
    <img src="images/logo.png" alt="S Alarm" style="height: 40px;">
</a>
```

## Common Issues

### Images Not Showing?

- Make sure image files are in the correct folders
- Check that file names match exactly (case-sensitive)
- Try clearing your browser cache (Ctrl+F5 or Cmd+Shift+R)

### Contact Form Not Working?

The form currently shows a notification. To make it send emails:

1. **Using Formspree** (Free):
   - Sign up at https://formspree.io
   - Get your form ID
   - Update the form tag in `index.html`:
   ```html
   <form action="https://formspree.io/f/YOUR_ID" method="POST">
   ```

2. **Using EmailJS**:
   - Sign up at https://www.emailjs.com
   - Follow their integration guide

### Site Not Loading on GitHub Pages?

- Wait 2-3 minutes after enabling GitHub Pages
- Check that you selected the correct branch
- Make sure `index.html` is in the root folder
- Check GitHub Actions tab for deployment status

## Need Help?

- 📖 Read the full [README.md](README.md)
- 🐛 Check browser console for errors (F12)
- 📧 Contact: info@salarm.hr

## Next Steps

1. ✅ Test all links and navigation
2. ✅ Verify responsive design on mobile
3. ✅ Replace placeholder images with real photos
4. ✅ Test contact form
5. ✅ Add Google Analytics (optional)
6. ✅ Share your new website!

---

**Time to complete: 10-15 minutes** ⏱️

Good luck! 🎉
