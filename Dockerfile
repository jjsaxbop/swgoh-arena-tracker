FROM iprobedroid/swgoh-arena-tracker:beta-24
RUN apk add --no-cache python3
EXPOSE 8080
ENTRYPOINT ["/bin/sh", "-c", "python3 -u -c \"from http.server import HTTPServer, BaseHTTPRequestHandler\nclass H(BaseHTTPRequestHandler):\n def do_GET(s): s.send_response(200); s.end_headers(); s.wfile.write(b'OK')\n def do_HEAD(s): s.send_response(200); s.end_headers()\n def log_message(s,*a): pass\nHTTPServer(('0.0.0.0', 8080), H).serve_forever()\" & exec dotnet ./SimpleTracker.dll"]
