#!/usr/bin/env python3
"""
Simple HTTP Server for CTF Challenge 3 (Web Exploitation)
Serves the vulnerable website on port 8080
"""

import http.server
import socketserver
import os
import sys

PORT = 8080
DIRECTORY = os.path.dirname(os.path.abspath(__file__))

class MyHTTPRequestHandler(http.server.SimpleHTTPRequestHandler):
    def __init__(self, *args, **kwargs):
        super().__init__(*args, directory=DIRECTORY, **kwargs)
    
    def do_GET(self):
        # Serve the vulnerable website as index
        if self.path == '/' or self.path == '/index.html':
            self.path = '/vulnerable_website.html'
        return super().do_GET()
    
    def log_message(self, format, *args):
        # Custom logging
        sys.stderr.write("[%s] %s\n" % (self.log_date_time_string(), format % args))

def main():
    print("=" * 60)
    print("CTF Challenge 3 - Web Exploitation Server")
    print("=" * 60)
    print(f"\nServing vulnerable website on: http://localhost:{PORT}")
    print(f"Directory: {DIRECTORY}")
    print("\nPress CTRL+C to stop the server")
    print("=" * 60)
    print()
    
    Handler = MyHTTPRequestHandler
    
    with socketserver.TCPServer(("", PORT), Handler) as httpd:
        try:
            httpd.serve_forever()
        except KeyboardInterrupt:
            print("\n\nServer stopped.")
            sys.exit(0)

if __name__ == "__main__":
    main()
