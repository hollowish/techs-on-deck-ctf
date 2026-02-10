# 📦 COMPLETE USB DEPLOYMENT PACKAGE
## Everything You Need for 4 Computers

---

## ✅ REQUIRED FILES (Copy These to USB)

### Core Installation Files (8 files)

1. **COMPLETE_INSTALL.sh** ⭐⭐⭐
   - **THIS IS THE ONE TO RUN**
   - All-in-one installer with customizations built-in
   - Run on each computer after USB boot

2. **ctf_web_app_custom.py**
   - Main web application (customized version)
   - Includes steganography image display
   - Includes enhanced OSINT with research questions

3. **template_index.html**
   - Homepage template (challenge grid)

4. **template_challenge_custom.html**
   - Challenge detail page template
   - Includes research questions form

5. **vulnerable_website.html**
   - Challenge 3 vulnerable website

6. **vulnerable_web_server.py**
   - Challenge 3 HTTP server

7. **kpop_demon_hunters_metadata.jpg** 🖼️
   - Your custom steganography image
   - **IMPORTANT:** Must be in same folder as COMPLETE_INSTALL.sh

8. **landmark_challenge.jpg** 🖼️
   - Your custom OSINT landmark image
   - **IMPORTANT:** Must be in same folder as COMPLETE_INSTALL.sh

---

## 📝 OPTIONAL DOCUMENTATION FILES

9. **DEPLOYMENT_INSTRUCTIONS.md**
   - Step-by-step deployment guide
   - Keep for reference

10. **CUSTOMIZATION_GUIDE.md**
    - How to customize further
    - Keep for future changes

---

## 🗂️ USB FOLDER STRUCTURE

Create this structure on your USB:

```
USB_Drive/
├── CTF_Platform/
│   ├── COMPLETE_INSTALL.sh                    ⭐ RUN THIS
│   ├── ctf_web_app_custom.py
│   ├── template_index.html
│   ├── template_challenge_custom.html
│   ├── vulnerable_website.html
│   ├── vulnerable_web_server.py
│   ├── kpop_demon_hunters_metadata.jpg        🖼️ YOUR IMAGE
│   ├── landmark_challenge.jpg                 🖼️ YOUR IMAGE
│   ├── DEPLOYMENT_INSTRUCTIONS.md             📖 (optional)
│   └── CUSTOMIZATION_GUIDE.md                 📖 (optional)
```

---

## ⚡ DEPLOYMENT ON EACH COMPUTER

### Every Time You Boot from USB:

```bash
# 1. Boot Kali from USB

# 2. Copy CTF_Platform folder to computer
cp -r /path/to/USB/CTF_Platform ~/

# 3. Run complete installer
cd ~/CTF_Platform
chmod +x COMPLETE_INSTALL.sh
sudo ./COMPLETE_INSTALL.sh

# 4. Start the CTF (opens automatically in 2 terminals)
# Terminal 1:
su - ctfplayer
~/start_ctf_interface.sh

# Terminal 2:
su - ctfplayer
~/start_challenge3_website.sh

# 5. Open Firefox → http://localhost:5000
```

**Total Time:** ~5 minutes per computer

---

## 🔍 WHAT COMPLETE_INSTALL.sh DOES

✅ Creates ctfplayer user (password: ctfplayer)  
✅ Sets up all 4 challenge directories  
✅ Installs Challenge 1 (Directory Traversal)  
✅ Checks/installs Flask  
✅ Installs customized web interface  
✅ Installs Challenge 3 files  
✅ Installs tools (exiftool, imagemagick)  
✅ Copies & prepares steganography image  
✅ Copies OSINT landmark image  
✅ Creates startup scripts  
✅ Sets all permissions  
✅ Ready to use!

---

## ✅ CUSTOMIZATIONS INCLUDED

### 1. Password Changed
- Username: `ctfplayer`
- Password: `ctfplayer` (not ctfplayer123)
- ✅ **Built into COMPLETE_INSTALL.sh**

### 2. Custom Steganography Image
- Uses: `kpop_demon_hunters_metadata.jpg`
- Flag added to metadata automatically
- Displays on challenge webpage
- ✅ **Built into COMPLETE_INSTALL.sh**

### 3. Enhanced OSINT Challenge
- Displays your landmark image
- 4 bonus research questions (25 pts each)
- Total: 200 points (100 GPS + 100 research)
- ✅ **Built into ctf_web_app_custom.py**

---

## 📋 PRE-DEPLOYMENT CHECKLIST

Before copying to USB:

- [ ] Have all 8 required files
- [ ] `kpop_demon_hunters_metadata.jpg` in same folder
- [ ] `landmark_challenge.jpg` in same folder
- [ ] Edited `ctf_web_app_custom.py` with YOUR GPS coordinates (line 56)
- [ ] Edited `ctf_web_app_custom.py` with YOUR research answers (lines 57-62)
- [ ] Made `COMPLETE_INSTALL.sh` executable
- [ ] Tested on one computer first

---

## 🎯 WHERE TO CUSTOMIZE (Before USB Copy)

### Edit `ctf_web_app_custom.py`:

**Line 56:** Your landmark GPS coordinates
```python
"flag": "48.8584,2.2945",  # Change this to YOUR coordinates
```

**Lines 57-62:** Your research question answers
```python
"research_questions": {
    "year": "1889",              # Year landmark completed
    "architect": "Gustave Eiffel",  # Architect/designer name
    "city": "Paris",             # City name
    "nickname": "Iron Lady"      # Common nickname
}
```

---

## 🔧 IF IMAGES ARE MISSING

If you forget to include images on USB:

### For Steganography:
```bash
# Copy to challenge folder
sudo cp kpop_demon_hunters_metadata.jpg \
    /home/ctfplayer/ctf_challenges/challenge4_steganography/

# Add flag
sudo exiftool -Comment="FLAG{3x1f_d4t4_1s_3v3rywh3r3}" \
    /home/ctfplayer/ctf_challenges/challenge4_steganography/kpop_demon_hunters_metadata.jpg

# Copy to web display
sudo cp /home/ctfplayer/ctf_challenges/challenge4_steganography/kpop_demon_hunters_metadata.jpg \
    /home/ctfplayer/ctf_web_interface/static/

# Fix permissions
sudo chown ctfplayer:ctfplayer /home/ctfplayer/ctf_web_interface/static/kpop_demon_hunters_metadata.jpg
```

### For OSINT:
```bash
sudo cp landmark_challenge.jpg \
    /home/ctfplayer/ctf_web_interface/static/

sudo chown ctfplayer:ctfplayer \
    /home/ctfplayer/ctf_web_interface/static/landmark_challenge.jpg
```

---

## 💾 USB DRIVE RECOMMENDATIONS

- **Size:** 8GB minimum, 16GB recommended
- **Format:** FAT32 or exFAT (compatible with all systems)
- **Label:** "CTF_Platform" (easy to identify)
- **Backup:** Keep a second copy on another USB

---

## 🚀 QUICK START CARD (For Students)

Print this for each computer:

```
═══════════════════════════════════════════════
         CTF PLATFORM - QUICK START
═══════════════════════════════════════════════

1. Boot Kali from USB

2. Copy folder and run installer:
   cp -r /media/USB/CTF_Platform ~/
   cd ~/CTF_Platform
   sudo ./COMPLETE_INSTALL.sh

3. Start servers (2 terminals):
   Terminal 1: su - ctfplayer
               ~/start_ctf_interface.sh
   
   Terminal 2: su - ctfplayer
               ~/start_challenge3_website.sh

4. Open Firefox → http://localhost:5000

Login: ctfplayer / ctfplayer

═══════════════════════════════════════════════
```

---

## ⏱️ TIME ESTIMATES

| Task | Time |
|------|------|
| Copy files from USB | 30 seconds |
| Run COMPLETE_INSTALL.sh | 3-4 minutes |
| Start both servers | 30 seconds |
| **Total per computer** | **~5 minutes** |

For 4 computers: ~20 minutes total (if done sequentially)  
Can be done in parallel: ~5 minutes total

---

## ✅ SUCCESS INDICATORS

After installation, you should see:

1. ✓ Green success messages from installer
2. ✓ Can login as: ctfplayer / ctfplayer
3. ✓ Both servers start without errors
4. ✓ http://localhost:5000 shows 4 challenges
5. ✓ http://localhost:8080 shows vulnerable website
6. ✓ Challenge 4 shows your steganography image
7. ✓ Challenge 2 shows your landmark image
8. ✓ Can submit test flags

---

## 🆘 TROUBLESHOOTING

### Installer fails on Flask
- **Solution:** Flask already installed, ignore warning

### Images don't appear
- **Solution:** Check they're in same folder as COMPLETE_INSTALL.sh

### Can't login as ctfplayer
- **Solution:** Password is `ctfplayer` (not ctfplayer123)

### Port already in use
- **Solution:** `sudo fuser -k 5000/tcp` or `8080/tcp`

### Permission denied
- **Solution:** `sudo chown -R ctfplayer:ctfplayer /home/ctfplayer/`

---

## 📞 SUPPORT

If issues on deployment day:
1. Check files are all copied to computer
2. Check images are in CTF_Platform folder
3. Re-run COMPLETE_INSTALL.sh
4. Check error messages in terminal

---

## 🎉 FINAL CHECKLIST

**Before Event Day:**
- [ ] All 8 files on USB in CTF_Platform folder
- [ ] Customized GPS and research answers in ctf_web_app_custom.py
- [ ] Tested on one computer completely
- [ ] Backup USB drive ready
- [ ] Quick start cards printed
- [ ] This deployment guide printed/available

**On Event Day:**
- [ ] Boot each computer from Kali USB
- [ ] Run COMPLETE_INSTALL.sh on each
- [ ] Verify both servers start on each
- [ ] Test one challenge on each computer
- [ ] Students can access http://localhost:5000

---

**You're ready for deployment! 🚀**
