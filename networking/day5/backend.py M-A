from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer
import sys
import time
import json

name = sys.argv[1]
port = int(sys.argv[2])

class Handler(BaseHTTPRequestHandler):

    def do_GET(self):

        status = 200

        if self.path == "/health":
            body = {"status": "healthy", "server": name}

        elif self.path == "/maintenance":
            status = 503
            body = {"status": "maintenance", "server": name}

        elif self.path == "/slow":
            time.sleep(8)
            body = {"status": "completed", "server": name}

        else:
            body = {"message": "Hello from " + name}

        data = json.dumps(body).encode()

        self.send_response(status)
        self.send_header("Content-Type", "application/json")
        self.send_header("Content-Length", str(len(data)))
        self.send_header("X-Backend-Server", name)
        self.end_headers()

        try:
            self.wfile.write(data)
        except (BrokenPipeError, ConnectionResetError):
            pass

server = ThreadingHTTPServer(("127.0.0.1", port), Handler)

print(f"{name} running on port {port}", flush=True)

server.serve_forever()
