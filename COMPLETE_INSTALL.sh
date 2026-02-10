#!/bin/bash

# COMPLETE CTF Installation Script for Kali Linux USB Boot
# Includes all customizations: custom password, steganography image, enhanced OSINT
# Run this on each computer after booting from USB

set -e  # Exit on error

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

clear
echo -e "${BLUE}╔══════════════════════════════════════════════════════════╗${NC}"
echo -e "${BLUE}║     Kali Linux CTF Platform - Complete Setup            ║${NC}"
echo -e "${BLUE}║     With All Customizations Built-In                    ║${NC}"
echo -e "${BLUE}╔══════════════════════════════════════════════════════════╗${NC}"
echo ""

# Check if running as root
if [ "$EUID" -ne 0 ]; then 
    echo -e "${RED}ERROR: Please run as root (use sudo)${NC}"
    echo "Usage: sudo ./COMPLETE_INSTALL.sh"
    exit 1
fi

# Get the script directory
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
echo -e "${GREEN}Installation directory: $SCRIPT_DIR${NC}"
echo ""

# ============================================
# STEP 1: CREATE CTF USER
# ============================================
echo -e "${YELLOW}[Step 1/5] Creating CTF user...${NC}"

if id "ctfplayer" &>/dev/null; then
    echo -e "${GREEN}    ✓ User ctfplayer already exists${NC}"
else
    useradd -m -s /bin/bash "ctfplayer"
    echo -e "${GREEN}    ✓ User created${NC}"
fi

# Set password to 'ctfplayer' (customization #1)
echo "ctfplayer:ctfplayer" | chpasswd
echo -e "${GREEN}    ✓ Password set to: ctfplayer${NC}"

# Set up directory structure
mkdir -p /home/ctfplayer/ctf_challenges/challenge1_directory_traversal
mkdir -p /home/ctfplayer/ctf_challenges/challenge2_osint
mkdir -p /home/ctfplayer/ctf_challenges/challenge3_web_exploit
mkdir -p /home/ctfplayer/ctf_challenges/challenge4_steganography
mkdir -p /home/ctfplayer/ctf_web_interface/templates
mkdir -p /home/ctfplayer/ctf_web_interface/static

echo -e "${GREEN}    ✓ Directory structure created${NC}"

# Challenge 1: Directory Traversal
mkdir -p /home/ctfplayer/ctf_challenges/challenge1_directory_traversal/data/hidden/deep/secret
mkdir -p /home/ctfplayer/ctf_challenges/challenge1_directory_traversal/data/hidden/deep/nothing_in_here
mkdir -p /home/ctfplayer/ctf_challenges/challenge1_directory_traversal/data/totally_normal_data
cat > /home/ctfplayer/ctf_challenges/challenge1_directory_traversal/data/hidden/deep/secret/flag.txt << 'EOF'
Congratulations! You found the flag!

FLAG{d1r3ct0ry_tr4v3rs4l_m4st3r}

Well done navigating the directory structure!
EOF
cat > /home/ctfplayer/ctf_challenges/challenge1_directory_traversal/data/hidden/deep/nothing_in_here/nothing.txt << 'EOF'
No flags in here!!

:(

Keep looking, you're getting close!
EOF

cat > /home/ctfplayer/ctf_challenges/challenge1_directory_traversal/data/totally_normal_data/normal.txt << 'EOF'
No flags in here!!

:(

Keep looking, you're not far!
EOF

cat > /home/ctfplayer/ctf_challenges/challenge1_directory_traversal/README.txt << 'EOF'
===========================================
CHALLENGE 1: Directory Traversal
===========================================

Your mission: Find the hidden flag.txt file!

The flag is hidden somewhere in this directory structure.
Use these Linux commands to navigate:
  - ls       (list files and directories)
  - cd       (change directory)
  - pwd      (print working directory)
  - cat      (read file contents)

Hint: The flag is buried deep in nested directories.
Start exploring from this folder and work your way down!

Good luck!
EOF

echo -e "${GREEN}    ✓ Challenge 1 created${NC}"

# Challenge 2: OSINT (placeholder)
cat > /home/ctfplayer/ctf_challenges/challenge2_osint/README.txt << 'EOF'
===========================================
CHALLENGE 2: OSINT (Open Source Intelligence)
===========================================

Access this challenge through the web interface at:
http://localhost:5000

You'll receive an image of a landmark and must:
1. Use Google Reverse Image Search to identify the location of the landmark
2. Find the exact GPS coordinates using Google Maps
3. Answer 4 additional research questions

Total points: 200 (100 for GPS + 100 for research)

Good luck, detective!
EOF

# Challenge 4: Steganography - Prepare for custom image
cat > /home/ctfplayer/ctf_challenges/challenge4_steganography/README.txt << 'EOF'
===========================================
CHALLENGE 4: Steganography
===========================================

A flag is hidden in the metadata of the image file:
'kpop_demon_hunters_metadata.jpg'

Use the 'exiftool' command to examine the image metadata:
  exiftool kpop_demon_hunters_metadata.jpg

Look carefully through ALL the metadata fields.
The flag is hidden in one of them!

Good luck!
EOF

# If exiftool is not installed, run:
#  sudo apt install libimage-exiftool-perl

echo -e "${GREEN}    ✓ Challenge setup complete${NC}"
echo ""

# ============================================
# STEP 2: CHECK FLASK
# ============================================
echo -e "${YELLOW}[Step 2/5] Checking Flask...${NC}"

if python3 -c "import flask" 2>/dev/null; then
    FLASK_VERSION=$(python3 -c "import flask; print(flask.__version__)" 2>/dev/null)
    echo -e "${GREEN}    ✓ Flask already installed: version $FLASK_VERSION${NC}"
else
    echo -e "${YELLOW}    Installing Flask via apt...${NC}"
    apt update > /dev/null 2>&1
    apt install -y python3-flask > /dev/null 2>&1
    FLASK_VERSION=$(python3 -c "import flask; print(flask.__version__)" 2>/dev/null)
    echo -e "${GREEN}    ✓ Flask installed: version $FLASK_VERSION${NC}"
fi
echo ""

# ============================================
# STEP 3: INSTALL WEB INTERFACE FILES
# ============================================
echo -e "${YELLOW}[Step 3/5] Installing web interface...${NC}"

# Check if customized files exist in script directory
if [ -f "$SCRIPT_DIR/ctf_web_app_custom.py" ]; then
    cp "$SCRIPT_DIR/ctf_web_app_custom.py" /home/ctfplayer/ctf_web_interface/ctf_web_app.py
    chmod +x /home/ctfplayer/ctf_web_interface/ctf_web_app.py
    echo -e "${GREEN}    ✓ Installed customized web app${NC}"
elif [ -f "$SCRIPT_DIR/ctf_web_app.py" ]; then
    cp "$SCRIPT_DIR/ctf_web_app.py" /home/ctfplayer/ctf_web_interface/
    chmod +x /home/ctfplayer/ctf_web_interface/ctf_web_app.py
    echo -e "${GREEN}    ✓ Installed web app${NC}"
else
    echo -e "${RED}    ✗ ctf_web_app.py not found!${NC}"
fi

# Templates
if [ -f "$SCRIPT_DIR/template_challenge_custom.html" ]; then
    cp "$SCRIPT_DIR/template_challenge_custom.html" /home/ctfplayer/ctf_web_interface/templates/challenge.html
    echo -e "${GREEN}    ✓ Installed customized challenge template${NC}"
elif [ -f "$SCRIPT_DIR/template_challenge.html" ]; then
    cp "$SCRIPT_DIR/template_challenge.html" /home/ctfplayer/ctf_web_interface/templates/challenge.html
    echo -e "${GREEN}    ✓ Installed challenge template${NC}"
fi

if [ -f "$SCRIPT_DIR/template_index.html" ]; then
    cp "$SCRIPT_DIR/template_index.html" /home/ctfplayer/ctf_web_interface/templates/index.html
    echo -e "${GREEN}    ✓ Installed index template${NC}"
fi

# Challenge 3 files
if [ -f "$SCRIPT_DIR/vulnerable_website.html" ]; then
    cp "$SCRIPT_DIR/vulnerable_website.html" /home/ctfplayer/ctf_challenges/challenge3_web_exploit/
    echo -e "${GREEN}    ✓ Installed Challenge 3 website${NC}"
fi

if [ -f "$SCRIPT_DIR/vulnerable_web_server.py" ]; then
    cp "$SCRIPT_DIR/vulnerable_web_server.py" /home/ctfplayer/ctf_challenges/challenge3_web_exploit/
    chmod +x /home/ctfplayer/ctf_challenges/challenge3_web_exploit/vulnerable_web_server.py
    echo -e "${GREEN}    ✓ Installed Challenge 3 server${NC}"
fi

cat > /home/ctfplayer/ctf_challenges/challenge3_web_exploit/README.txt << 'EOF'
===========================================
CHALLENGE 3: Web Exploitation
===========================================

To start this challenge:

1. The server should already be running at http://localhost:8080
   (It starts automatically with the main interface)

2. Open Firefox and visit:
   http://localhost:8080

3. Find the flag hidden in the HTML source code!
   - Press F12 to open Developer Tools
   - Click on the "Inspector" tab
   - Look through the HTML carefully
   - Check for comments, hidden elements, etc.

4. Submit the flag in the CTF web interface at:
   http://localhost:5000

Good luck!
EOF

echo ""

# ============================================
# STEP 4: INSTALL ADDITIONAL TOOLS & IMAGES
# ============================================
echo -e "${YELLOW}[Step 4/5] Installing tools and setting up images...${NC}"

# Install exiftool and imagemagick
apt install -y libimage-exiftool-perl imagemagick > /dev/null 2>&1
echo -e "${GREEN}    ✓ Installed exiftool and imagemagick${NC}"

# Copy steganography image if it exists (customization #2)
if [ -f "$SCRIPT_DIR/kpop_demon_hunters_metadata.jpg" ]; then
    cp "$SCRIPT_DIR/kpop_demon_hunters_metadata.jpg" /home/ctfplayer/ctf_challenges/challenge4_steganography/
    
    # Add flag to metadata
    exiftool -Comment="FLAG{3x1f_d4t4_1s_3v3rywh3r3}" \
        /home/ctfplayer/ctf_challenges/challenge4_steganography/kpop_demon_hunters_metadata.jpg 2>/dev/null
    rm -f /home/ctfplayer/ctf_challenges/challenge4_steganography/kpop_demon_hunters_metadata.jpg_original
    
    # Copy to web static folder
    cp /home/ctfplayer/ctf_challenges/challenge4_steganography/kpop_demon_hunters_metadata.jpg \
        /home/ctfplayer/ctf_web_interface/static/
    
    echo -e "${GREEN}    ✓ Installed custom steganography image${NC}"
else
    echo -e "${YELLOW}    ⚠ kpop_demon_hunters_metadata.jpg not found in $SCRIPT_DIR${NC}"
    echo -e "${YELLOW}      Copy it manually later to:${NC}"
    echo -e "${YELLOW}      /home/ctfplayer/ctf_challenges/challenge4_steganography/${NC}"
fi

# Copy OSINT landmark image if it exists (customization #3)
if [ -f "$SCRIPT_DIR/landmark_challenge.jpg" ]; then
    cp "$SCRIPT_DIR/landmark_challenge.jpg" /home/ctfplayer/ctf_web_interface/static/
    echo -e "${GREEN}    ✓ Installed OSINT landmark image${NC}"
else
    echo -e "${YELLOW}    ⚠ landmark_challenge.jpg not found in $SCRIPT_DIR${NC}"
    echo -e "${YELLOW}      Copy it manually later to:${NC}"
    echo -e "${YELLOW}      /home/ctfplayer/ctf_web_interface/static/${NC}"
fi

echo ""

# ============================================
# STEP 5: CREATE STARTUP SCRIPTS
# ============================================
echo -e "${YELLOW}[Step 5/5] Creating startup scripts...${NC}"

# Create startup script for main interface
cat > /home/ctfplayer/start_ctf_interface.sh << 'EOF'
#!/bin/bash
cd ~/ctf_web_interface
python3 ctf_web_app.py
EOF

# Create startup script for Challenge 3
cat > /home/ctfplayer/start_challenge3_website.sh << 'EOF'
#!/bin/bash
cd ~/ctf_challenges/challenge3_web_exploit
python3 vulnerable_web_server.py
EOF

chmod +x /home/ctfplayer/start_ctf_interface.sh
chmod +x /home/ctfplayer/start_challenge3_website.sh

echo -e "${GREEN}    ✓ Startup scripts created${NC}"

# Create welcome message
cat > /home/ctfplayer/.bash_profile << 'EOF'
echo "========================================="
echo "Welcome to the CTF Challenge Environment"
echo "========================================="
echo ""
echo "Your challenges are located in: ~/ctf_challenges/"
echo ""
echo "Available challenges:"
echo "  1. Directory Traversal  - ~/ctf_challenges/challenge1_directory_traversal/"
echo "  2. OSINT               - Access via web interface"
echo "  3. Web Exploitation    - Access via web interface"
echo "  4. Steganography       - ~/ctf_challenges/challenge4_steganography/"
echo ""
echo "To start the CTF platform:"
echo "  Terminal 1: ~/start_ctf_interface.sh"
echo "  Terminal 2: ~/start_challenge3_website.sh"
echo ""
echo "Then open Firefox and go to: http://localhost:5000"
echo ""
echo "Good luck!"
echo ""
EOF

cat > /home/ctfplayer/.bashrc << 'EOF'
# CTF Player bashrc

# Source bash profile
if [ -f ~/.bash_profile ]; then
    . ~/.bash_profile
fi

# Basic prompt
PS1='\[\033[01;32m\]ctfplayer@kali\[\033[00m\]:\[\033[01;34m\]\w\[\033[00m\]\$ '

# Helpful aliases
alias ll='ls -lah'
alias challenges='cd ~/ctf_challenges && ls -la'
EOF

# Set all permissions
chown -R ctfplayer:ctfplayer /home/ctfplayer
chmod -R 755 /home/ctfplayer/ctf_challenges
chmod 755 /home/ctfplayer/ctf_web_interface

# Restrict sudo access
deluser ctfplayer sudo 2>/dev/null || true
deluser ctfplayer wheel 2>/dev/null || true

echo ""
echo -e "${GREEN}╔══════════════════════════════════════════════════════════╗${NC}"
echo -e "${GREEN}║              Installation Complete!                      ║${NC}"
echo -e "${GREEN}╚══════════════════════════════════════════════════════════╝${NC}"
echo ""
echo -e "${BLUE}📋 What's been set up:${NC}"
echo "  ✓ CTF user 'ctfplayer' created"
echo "  ✓ Password: ctfplayer (simple to remember!)"
echo "  ✓ 4 CTF challenges installed"
echo "  ✓ Web interface ready (port 5000)"
echo "  ✓ Challenge 3 website ready (port 8080)"
echo "  ✓ Flask $(python3 -c "import flask; print(flask.__version__)" 2>/dev/null) detected"
if [ -f "/home/ctfplayer/ctf_challenges/challenge4_steganography/kpop_demon_hunters_metadata.jpg" ]; then
    echo "  ✓ Custom steganography image installed"
fi
if [ -f "/home/ctfplayer/ctf_web_interface/static/landmark_challenge.jpg" ]; then
    echo "  ✓ Custom OSINT landmark image installed"
fi
echo ""
echo -e "${BLUE}🚀 To start the CTF:${NC}"
echo ""
echo -e "${YELLOW}1. Open FIRST terminal and run:${NC}"
echo "   su - ctfplayer"
echo "   ~/start_ctf_interface.sh"
echo ""
echo -e "${YELLOW}2. Open SECOND terminal and run:${NC}"
echo "   su - ctfplayer"
echo "   ~/start_challenge3_website.sh"
echo ""
echo -e "${YELLOW}3. Open Firefox and visit:${NC}"
echo "   ${GREEN}http://localhost:5000${NC}"
echo ""
echo -e "${BLUE}📝 Credentials:${NC}"
echo "   Username: ctfplayer"
echo "   Password: ctfplayer"
echo ""
echo -e "${BLUE}🎯 Challenges (500 points total):${NC}"
echo "   1. Directory Traversal (100 pts) - Linux terminal"
echo "   2. OSINT Location (200 pts)     - Google search + research"
echo "   3. Web Exploitation (100 pts)   - HTML source"
echo "   4. Steganography (150 pts)      - Image metadata"
echo ""
echo -e "${GREEN}Ready to hack! 🏴${NC}"
echo ""

# Offer to switch to ctfplayer
read -p "Switch to ctfplayer user now? (y/n) " -n 1 -r
echo
if [[ $REPLY =~ ^[Yy]$ ]]; then
    su - ctfplayer
fi
