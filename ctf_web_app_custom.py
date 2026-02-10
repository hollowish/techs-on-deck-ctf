#!/usr/bin/env python3
"""
CTF Web Interface - CUSTOMIZED VERSION (FIXED)
Updated with bug fixes and enhanced GPS coordinate checking
"""

from flask import Flask, render_template, request, jsonify, send_file
import os
import json
from datetime import datetime
import re

app = Flask(__name__)

# Challenge configuration
CHALLENGES = {
    "challenge1": {
        "id": "challenge1",
        "name": "Directory Traversal",
        "category": "Linux Terminal",
        "points": 100,
        "description": """
        <h3>Mission: Find the Hidden Flag</h3>
        <p>A secret flag file is hidden deep within the directory structure.</p>
        
        <h4>What you need to do:</h4>
        <ol>
            <li>Open a terminal window</li>
            <li>Navigate to: <code>~/ctf_challenges/challenge1_directory_traversal/</code></li>
            <li>Use these commands to explore:
                <ul>
                    <li><code>ls</code> - list files and directories</li>
                    <li><code>cd directory_name</code> - change into a directory</li>
                    <li><code>pwd</code> - show current directory</li>
                    <li><code>cat filename</code> - read file contents</li>
                </ul>
            </li>
            <li>Find the file called <code>flag.txt</code></li>
            <li>Read it and submit the flag below</li>
        </ol>
        
        <p><strong>Hint:</strong> The flag is buried several directories deep. Keep exploring!</p>
        """,
        "flag": "FLAG{d1r3ct0ry_tr4v3rs4l_m4st3r}",
        "answer_type": "text"
    },
    
    "challenge2": {
        "id": "challenge2",
        "name": "OSINT: Location Hunter",
        "category": "Open Source Intelligence",
        "points": 200,  # Increased points for additional questions
        "description": """
        <h3>Mission: Answer Questions using a photo as a clue.</h3>
        <p>A hungry Merritt College student recently had a meal somewhere not too far from here. All we know is that they ate a 'famous seafood salad' that cost $38.00 very close to where this photo was taken. Can you use that information to answer these questions?</p>
        
        <div style="text-align: center; margin: 20px 0;">
            <img src="/static/landmark_challenge.jpg" alt="Mystery Landmark" style="max-width: 600px; border: 2px solid #333;">
        </div>
        
        <h4> (200 points)</h4>
        <ol>
            <li>Save the image above (right-click → Save Image As)</li>
            <li>Go to <a href="https://images.google.com" target="_blank">Google Images</a></li>
            <li>Click the camera icon to search by image</li>
            <li>Upload the image to identify the statue</li>
            <li>Use Google Maps to find the exact GPS coordinates of the statue</li>
            <li>You can right-click on a Google Map pin to find the GPS coordinates</li>
            <li>Enter the statue coordinates in format: <code>latitude,longitude</code></li>
        </ol>
        
        <p><strong>Example format:</strong> 37.7728, -122.3025</p>
        <p><strong>Note:</strong> Coordinates should be accurate to at least 2 decimal places</p>
        
        <p>After identifying the statue location, answer these questions:</p>
        
        <div style="background: #f0f8ff; padding: 15px; border-radius: 5px; margin: 15px 0;">
            <p><strong>Question 1 (25 pts):</strong> Who is the person the statue in the image depicts?</p>
            <p><strong>Question 2 (25 pts):</strong> What is the name of the sculptor who made the statue?</p>
            <p><strong>Question 3 (25 pts):</strong> Where did the subject of the statue go to high school?</p>
            <p><strong>Question 4 (25 pts):</strong> What is the name of the restaurant where the Merritt student ate a 'famous seafood salad'?</p>
        </div>
        
        <p><strong>How to submit:</strong> You can answer the GPS and research questions in any order!</p>
        """,
        "flag": "37.79446626346959, -122.27744172025942",  # Statue of Jack London
        "answer_type": "coordinates",
        "research_questions": {
            "person": "Jack London",
            "sculptor": "Cedric Wentworth",
            "school": "Oakland High School",
            "restaurant": "Scott's Seafood Grill & Bar"
        }
    },
    
    "challenge3": {
        "id": "challenge3",
        "name": "Web Exploitation: Source Code Secrets",
        "category": "Web Security",
        "points": 100,
        "description": """
        <h3>Mission: Find the Hidden Flag</h3>
        <p>Sometimes secrets are hidden in plain sight... if you know where to look!</p>
        
        <h4>Your task:</h4>
        <ol>
            <li>Visit the vulnerable website: <a href="http://localhost:8080" target="_blank">http://localhost:8080</a></li>
            <li>The flag is hidden somewhere in the HTML source code</li>
            <li>Use your browser's developer tools to find it:
                <ul>
                    <li><strong>Firefox/Chrome:</strong> Press <code>F12</code> or right-click → "Inspect Element"</li>
                    <li>Look through the HTML source code carefully</li>
                    <li>Check comments, hidden divs, and meta tags</li>
                </ul>
            </li>
            <li>Submit the flag you find below</li>
        </ol>
        
        <p><strong>Hint:</strong> Look for HTML comments <!-- like this --> in the source code</p>
        <p><strong>Note:</strong> Make sure the vulnerable website is running first!</p>
        """,
        "flag": "FLAG{v13w_s0urc3_1s_p0w3rful}",
        "answer_type": "text"
    },
    
    "challenge4": {
        "id": "challenge4",
        "name": "Steganography: Hidden Metadata",
        "category": "Digital Forensics",
        "points": 150,
        "description": """
        <h3>Mission: Extract Hidden Data from Image</h3>
        <p>Images contain more than meets the eye. Metadata can hide secrets!</p>
        
        <div style="text-align: center; margin: 20px 0;">
            <img src="/static/kpop_demon_hunters_metadata.jpg" alt="Challenge Image" style="max-width: 600px; border: 2px solid #333;">
        </div>
        
        <h4>What you need to do:</h4>
        <ol>
            <li>Open a terminal window</li>
            <li>Navigate to: <code>~/ctf_challenges/challenge4_steganography/</code></li>
            <li>The image file is named: <code>kpop_demon_hunters_metadata.jpg</code></li>
            <li>Use exiftool to examine the image metadata:
                <pre>exiftool kpop_demon_hunters_metadata.jpg</pre>
            </li>
            <li>Look through ALL metadata fields carefully</li>
            <li>Find the flag and submit it below</li>
        </ol>
        
        <p><strong>Hint:</strong> The flag is hidden in one of the metadata fields. Read through them all carefully!</p>
        <p><strong>Note:</strong> If exiftool is not installed, run: <code>sudo apt install libimage-exiftool-perl</code></p>
        """,
        "flag": "FLAG{3x1f_d4t4_1s_3v3rywh3r3}",
        "answer_type": "text"
    }
}

# Store solved challenges (in production, use database)
solved_challenges = {}
research_answers = {}  # Store research question answers
attempt_log = []

def parse_coordinates(coord_string):
    """
    Parse GPS coordinates from various formats and return rounded values
    Returns (lat, lon) rounded to 2 decimal places, or None if invalid
    """
    try:
        # Remove spaces and split by comma
        coord_string = coord_string.strip().replace(' ', '')
        parts = coord_string.split(',')
        
        if len(parts) != 2:
            return None
        
        # Try to convert to floats
        lat = float(parts[0])
        lon = float(parts[1])
        
        # Round to 2 decimal places for comparison
        lat_rounded = round(lat, 2)
        lon_rounded = round(lon, 2)
        
        # Validate ranges
        if not (-90 <= lat <= 90) or not (-180 <= lon <= 180):
            return None
            
        return (lat_rounded, lon_rounded)
    except (ValueError, AttributeError):
        return None

@app.route('/')
def index():
    """Main page showing all challenges"""
    return render_template('index.html', challenges=CHALLENGES)

@app.route('/challenge/<challenge_id>')
def challenge_detail(challenge_id):
    """Individual challenge page"""
    if challenge_id not in CHALLENGES:
        return "Challenge not found", 404
    
    challenge = CHALLENGES[challenge_id]
    is_solved = challenge_id in solved_challenges
    # CHANGE: Always show research questions for OSINT challenge
    has_research = challenge_id == "challenge2"
    
    return render_template('challenge.html', 
                         challenge=challenge, 
                         is_solved=is_solved,
                         has_research=has_research)

@app.route('/api/submit', methods=['POST'])
def submit_flag():
    """Handle flag submission"""
    data = request.json
    challenge_id = data.get('challenge_id')
    submitted_flag = data.get('flag', '').strip()
    
    if challenge_id not in CHALLENGES:
        return jsonify({'success': False, 'message': 'Invalid challenge'}), 400
    
    challenge = CHALLENGES[challenge_id]
    correct_flag = challenge['flag']
    
    # Log attempt
    attempt_log.append({
        'timestamp': datetime.now().isoformat(),
        'challenge_id': challenge_id,
        'submitted': submitted_flag,
        'correct': False
    })
    
    # Check if answer is correct
    if challenge['answer_type'] == 'coordinates':
        # CHANGE: Use flexible coordinate parsing
        submitted_coords = parse_coordinates(submitted_flag)
        correct_coords = parse_coordinates(correct_flag)
        
        if submitted_coords is None:
            return jsonify({
                'success': False,
                'message': '❌ Invalid format! Your entry should be numbers with at least two decimal places in format: latitude, longitude (e.g., 37.79, -122.28)'
            })
        
        is_correct = submitted_coords == correct_coords
    else:
        # Exact match for text flags
        is_correct = submitted_flag == correct_flag
    
    if is_correct:
        # Mark challenge as solved
        if challenge_id not in solved_challenges:
            # Award base points
            base_points = 100 if challenge_id == "challenge2" else challenge['points']
            solved_challenges[challenge_id] = {
                'solved_at': datetime.now().isoformat(),
                'points': base_points
            }
        
        attempt_log[-1]['correct'] = True
        
        message = f'🎉 Correct! You earned {solved_challenges[challenge_id]["points"]} points!'
        if challenge_id == "challenge2":
            message += ' Now answer the research questions below for 100 more points!'
        
        return jsonify({
            'success': True,
            'message': message,
            'points': solved_challenges[challenge_id]['points'],
            'show_research': challenge_id == "challenge2"
        })
    else:
        return jsonify({
            'success': False,
            'message': '❌ Incorrect answer. Try again!'
        })

@app.route('/api/submit_research', methods=['POST'])
def submit_research():
    """Handle research question submissions for OSINT challenge"""
    data = request.json
    
    # CHANGE: Don't require GPS to be solved first - allow independent submission
    person = data.get('person', '').strip()
    sculptor = data.get('sculptor', '').strip()
    school = data.get('school', '').strip()
    restaurant = data.get('restaurant', '').strip().lower()
    
    correct_answers = CHALLENGES["challenge2"]["research_questions"]
    points_earned = 0
    feedback = []
    
    # Check each answer
    if person.lower() == correct_answers['person'].lower():
        points_earned += 25
        feedback.append('✓ Person correct (+25 pts)')
    else:
        feedback.append('✗ Person incorrect')
    
    if sculptor.lower() == correct_answers['sculptor'].lower():
        points_earned += 25
        feedback.append('✓ Sculptor correct (+25 pts)')
    else:
        feedback.append('✗ Sculptor incorrect')
    
    if school.lower() == correct_answers['school'].lower():
        points_earned += 25
        feedback.append('✓ High School correct (+25 pts)')
    else:
        feedback.append('✗ High School incorrect')
    
    # Restaurant - accept partial matches
    correct_restaurant = correct_answers['restaurant'].lower()
    if correct_restaurant in restaurant or restaurant in correct_restaurant:
        points_earned += 25
        feedback.append('✓ Restaurant correct (+25 pts)')
    else:
        feedback.append('✗ Restaurant incorrect')
    
    # Update points - create challenge2 entry if it doesn't exist
    if "challenge2" not in solved_challenges:
        # If GPS hasn't been solved yet, just award research points
        solved_challenges["challenge2"] = {
            'solved_at': datetime.now().isoformat(),
            'points': points_earned
        }
        research_answers["challenge2"] = {
            'person': person,
            'sculptor': sculptor,
            'school': school,
            'restaurant': restaurant,
            'points': points_earned
        }
    else:
        # GPS already solved, add research points
        current_points = solved_challenges["challenge2"]["points"]
        # Don't double-count if they already got research points
        if "challenge2" not in research_answers:
            solved_challenges["challenge2"]["points"] = current_points + points_earned
            research_answers["challenge2"] = {
                'person': person,
                'sculptor': sculptor,
                'school': school,
                'restaurant': restaurant,
                'points': points_earned
            }
        else:
            # Update existing answers - recalculate total
            # GPS is always 100, research is variable based on correct answers
            gps_points = 100 if solved_challenges["challenge2"]["points"] >= 100 else 0
            research_answers["challenge2"].update({
                'person': person,
                'sculptor': sculptor,
                'school': school,
                'restaurant': restaurant,
                'points': points_earned
            })
            solved_challenges["challenge2"]["points"] = gps_points + points_earned
    
    message = f'Research questions scored: {points_earned}/100 points!\n' + '\n'.join(feedback)
    
    return jsonify({
        'success': points_earned > 0,
        'message': message,
        'points': points_earned,
        'feedback': feedback
    })

@app.route('/api/scoreboard')
def scoreboard():
    """Get current score and solved challenges"""
    total_points = sum(s['points'] for s in solved_challenges.values())
    total_challenges = len(CHALLENGES)
    solved_count = len(solved_challenges)
    
    return jsonify({
        'total_points': total_points,
        'solved_count': solved_count,
        'total_challenges': total_challenges,
        'solved_challenges': list(solved_challenges.keys())
    })

@app.route('/api/reset', methods=['POST'])
def reset_progress():
    """Reset all progress (useful for testing)"""
    global solved_challenges, research_answers, attempt_log
    solved_challenges = {}
    research_answers = {}
    attempt_log = []
    return jsonify({'success': True, 'message': 'Progress reset!'})

# Serve steganography image
@app.route('/static/kpop_demon_hunters_metadata.jpg')
def serve_stego_image():
    """Serve the steganography challenge image"""
    image_path = os.path.expanduser('~/ctf_challenges/challenge4_steganography/kpop_demon_hunters_metadata.jpg')
    if os.path.exists(image_path):
        return send_file(image_path, mimetype='image/jpeg')
    else:
        return "Image not found", 404

if __name__ == '__main__':
    # Create templates and static directories if they don't exist
    os.makedirs('templates', exist_ok=True)
    os.makedirs('static', exist_ok=True)
    
    print("=" * 50)
    print("CTF Web Interface Starting...")
    print("=" * 50)
    print("\nAccess the challenges at: http://localhost:5000")
    print("\nPress CTRL+C to stop the server")
    print("=" * 50)
    
    # Run the Flask app
    app.run(host='0.0.0.0', port=5000, debug=True)
