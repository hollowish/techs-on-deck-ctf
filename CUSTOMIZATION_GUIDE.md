# 🎨 CTF Platform Customization Guide

## Three Simple Customizations

### 1. ✅ Change Password (Easiest - Do This First)
### 2. 🖼️ Custom Steganography Image
### 3. 🌍 Enhanced OSINT Challenge

---

## 1️⃣ CHANGE PASSWORD: ctfplayer123 → ctfplayer

### Quick Method:

```bash
chmod +x change_password.sh
sudo ./change_password.sh
```

**Done!** New password is simply `ctfplayer`

### Manual Method:

```bash
sudo passwd ctfplayer
# When prompted, enter: ctfplayer
# Confirm: ctfplayer
```

---

## 2️⃣ CUSTOM STEGANOGRAPHY IMAGE

You want to use **kpop_demon_hunters_metadata.jpg** instead of a generated image.

### Step 1: Copy Your Image

```bash
# Switch to ctfplayer user
su - ctfplayer

# Copy your image to the challenge directory
cp /path/to/your/kpop_demon_hunters_metadata.jpg ~/ctf_challenges/challenge4_steganography/
```

### Step 2: Add Flag to Metadata

```bash
cd ~/ctf_challenges/challenge4_steganography/

# Add the flag to the image metadata
exiftool -Comment="FLAG{3x1f_d4t4_1s_3v3rywh3r3}" kpop_demon_hunters_metadata.jpg

# Remove backup file
rm -f kpop_demon_hunters_metadata.jpg_original
```

### Step 3: Verify It Worked

```bash
exiftool kpop_demon_hunters_metadata.jpg | grep Comment
```

Should show: `Comment  : FLAG{3x1f_d4t4_1s_3v3rywh3r3}`

### Step 4: Copy Image to Web Static Folder

```bash
# So it displays on the web page
cp kpop_demon_hunters_metadata.jpg ~/ctf_web_interface/static/
```

### Step 5: Update Web App

```bash
cd ~/ctf_web_interface/

# Backup original
cp ctf_web_app.py ctf_web_app_original.py

# Copy the customized version
```

Then replace `ctf_web_app.py` with `ctf_web_app_custom.py` (from the downloads)

---

## 3️⃣ ENHANCED OSINT CHALLENGE

The new version adds:
- **Displays your custom landmark image**
- **4 bonus research questions (25 points each)**
- **Total: 200 points** (100 for GPS + 100 for research)

### Step 1: Add Your Landmark Image

```bash
su - ctfplayer
cd ~/ctf_web_interface/static/

# Copy your landmark image and name it:
cp /path/to/your/image.jpg landmark_challenge.jpg
```

### Step 2: Customize GPS Coordinates and Answers

Edit the `ctf_web_app_custom.py` file and find this section (around line 56):

```python
"flag": "37.8199,-122.4783",  # CUSTOMIZE THIS - Your landmark's GPS
"research_questions": {
    "year": "1937",  # CUSTOMIZE - Year completed/opened
    "architect": "Joseph Strauss",  # CUSTOMIZE - Architect/designer name
    "city": "San Francisco",  # CUSTOMIZE - City name
    "nickname": "The Gate"  # CUSTOMIZE - Common nickname
}
```

**Change these to match YOUR landmark!**

Example for the Eiffel Tower:
```python
"flag": "48.8584,2.2945",  # Eiffel Tower GPS
"research_questions": {
    "year": "1889",
    "architect": "Gustave Eiffel",
    "city": "Paris",
    "nickname": "The Iron Lady"
}
```

### Step 3: Replace the Web App Files

```bash
su - ctfplayer
cd ~/ctf_web_interface/

# Backup originals
cp ctf_web_app.py ctf_web_app_original.py
cp templates/challenge.html templates/challenge_original.html

# Copy new versions (from your Downloads folder)
cp /path/to/ctf_web_app_custom.py ctf_web_app.py
cp /path/to/template_challenge_custom.html templates/challenge.html
```

### Step 4: Restart the Web Interface

```bash
# Stop the current server (CTRL+C in the terminal running it)

# Start it again
~/start_ctf_interface.sh
```

---

## 📋 COMPLETE INSTALLATION PROCESS

### Do All Three Customizations:

```bash
# ============================================
# 1. CHANGE PASSWORD
# ============================================
sudo ./change_password.sh

# ============================================
# 2. SETUP STEGANOGRAPHY IMAGE
# ============================================
su - ctfplayer

# Copy your image
cp /path/to/kpop_demon_hunters_metadata.jpg ~/ctf_challenges/challenge4_steganography/

# Add flag to metadata
cd ~/ctf_challenges/challenge4_steganography/
exiftool -Comment="FLAG{3x1f_d4t4_1s_3v3rywh3r3}" kpop_demon_hunters_metadata.jpg
rm -f kpop_demon_hunters_metadata.jpg_original

# Copy to web static folder
cp kpop_demon_hunters_metadata.jpg ~/ctf_web_interface/static/

# Verify
exiftool kpop_demon_hunters_metadata.jpg | grep Comment

# ============================================
# 3. SETUP OSINT CHALLENGE
# ============================================

# Copy your landmark image
cd ~/ctf_web_interface/static/
cp /path/to/your/landmark.jpg landmark_challenge.jpg

# Edit ctf_web_app_custom.py BEFORE copying
# (Update GPS coordinates and research answers)

# Then copy customized files
cd ~/ctf_web_interface/
cp ctf_web_app.py ctf_web_app_original.py
cp /path/to/ctf_web_app_custom.py ctf_web_app.py

cp templates/challenge.html templates/challenge_original.html
cp /path/to/template_challenge_custom.html templates/challenge.html

# ============================================
# 4. RESTART WEB INTERFACE
# ============================================

# Stop current server (CTRL+C)
# Start it again:
~/start_ctf_interface.sh
```

---

## 🎯 WHAT EACH FILE DOES

### New Files You Downloaded:

1. **change_password.sh**
   - Changes password from `ctfplayer123` to `ctfplayer`
   - Run once as root

2. **ctf_web_app_custom.py**
   - Updated web app with:
     - Displays steganography image on webpage
     - Serves image from challenge directory
     - Enhanced OSINT with 4 research questions
     - 200 points total for OSINT (was 150)
   - Replace the existing `ctf_web_app.py`

3. **template_challenge_custom.html**
   - Updated challenge page template with:
     - Research questions form for OSINT
     - Better layout for bonus questions
   - Replace the existing `templates/challenge.html`

4. **setup_stego_custom.sh**
   - Helper script to setup custom steganography image
   - Optional - you can do it manually

---

## ✅ VERIFICATION

### Test Steganography:
```bash
su - ctfplayer
cd ~/ctf_challenges/challenge4_steganography/
exiftool kpop_demon_hunters_metadata.jpg | grep Comment
# Should show: Comment : FLAG{3x1f_d4t4_1s_3v3rywh3r3}

# Check web can see it
ls ~/ctf_web_interface/static/kpop_demon_hunters_metadata.jpg
# Should exist
```

### Test OSINT:
```bash
# Check image exists
ls ~/ctf_web_interface/static/landmark_challenge.jpg
# Should exist

# Visit http://localhost:5000/challenge/challenge2
# Should see your landmark image
# After solving GPS, should see 4 research questions
```

### Test Password:
```bash
# From root, try:
su - ctfplayer
# Enter password: ctfplayer
# Should login successfully
```

---

## 🔄 REVERTING CHANGES

### Restore Original Files:

```bash
su - ctfplayer
cd ~/ctf_web_interface/

# Restore original web app
cp ctf_web_app_original.py ctf_web_app.py

# Restore original template
cp templates/challenge_original.html templates/challenge.html

# Restart server
~/start_ctf_interface.sh
```

### Change Password Back:

```bash
sudo passwd ctfplayer
# Enter: ctfplayer123
```

---

## 💡 CUSTOMIZATION TIPS

### Want Different Flags?

Edit `ctf_web_app_custom.py` and change:
- Line 29: `"flag": "FLAG{d1r3ct0ry_tr4v3rs4l_m4st3r}"`
- Line 56: `"flag": "37.8199,-122.4783"` (GPS coordinates)
- Line 83: `"flag": "FLAG{v13w_s0urc3_1s_p0w3rful}"`
- Line 123: `"flag": "FLAG{3x1f_d4t4_1s_3v3rywh3r3}"`

### Want Different Points?

Edit `ctf_web_app_custom.py` and change:
- Line 26: `"points": 100` (Challenge 1)
- Line 52: `"points": 200` (Challenge 2 - was 150)
- Line 80: `"points": 100` (Challenge 3)
- Line 120: `"points": 150` (Challenge 4)

### Want Different Research Questions?

Edit `ctf_web_app_custom.py` lines 56-61:
```python
"research_questions": {
    "year": "YOUR_ANSWER",
    "architect": "YOUR_ANSWER",
    "city": "YOUR_ANSWER",
    "nickname": "YOUR_ANSWER"
}
```

---

## 📞 TROUBLESHOOTING

### Steganography image not showing on webpage?

```bash
# Make sure it's in both places:
ls ~/ctf_challenges/challenge4_steganography/kpop_demon_hunters_metadata.jpg
ls ~/ctf_web_interface/static/kpop_demon_hunters_metadata.jpg

# If missing from static folder:
cd ~/ctf_challenges/challenge4_steganography/
cp kpop_demon_hunters_metadata.jpg ~/ctf_web_interface/static/
```

### OSINT landmark not showing?

```bash
ls ~/ctf_web_interface/static/landmark_challenge.jpg
# If missing, copy your image there
```

### Research questions not appearing?

Make sure you:
1. Used `ctf_web_app_custom.py`
2. Used `template_challenge_custom.html`
3. Restarted the web server

### Web server won't start?

```bash
# Check for errors
cd ~/ctf_web_interface
python3 ctf_web_app.py
# Look at error messages
```

---

## 🎉 SUMMARY

**Three customizations:**
1. ✅ Password: `ctfplayer` (simpler)
2. ✅ Steganography: Use your custom image
3. ✅ OSINT: Custom landmark + 4 bonus questions

**Files to replace:**
- `ctf_web_app.py` → Use `ctf_web_app_custom.py`
- `templates/challenge.html` → Use `template_challenge_custom.html`

**Images to add:**
- `~/ctf_web_interface/static/kpop_demon_hunters_metadata.jpg`
- `~/ctf_web_interface/static/landmark_challenge.jpg`

**Remember to restart the web server after changes!**

---

Questions? Just ask! 🚀
