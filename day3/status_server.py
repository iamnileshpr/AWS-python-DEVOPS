from http.server import BaseHTTPRequestHandler, HTTPServer
import time


class Handler(BaseHTTPRequestHandler):

    def do_GET(self):
        routes = {
            "/": (200, "Application Running"),
            "/health": (200, "Service Healthy"),
            "/unauthorized": (401, "Unauthorized"),
            "/forbidden": (403, "Forbidden"),
            "/error": (500, "Internal Server Error"),
            "/gateway": (502, "Bad Gateway"),
            "/maintenance": (503, "Service Unavailable"),
            "/timeout": (504, "Gateway Timeout")
        }

        if self.path == "/slow":
            time.sleep(5)
            status, message = 200, "Slow Response"
        else:
            status, message = routes.get(
                self.path, (404, "Not Found")
            )

        self.send_response(status)
        self.send_header("Content-Type", "text/plain")
        self.end_headers()

        try:
            self.wfile.write(message.encode())
        except BrokenPipeError:
            pass


server = HTTPServer(("127.0.0.1", 9095), Handler)

print("Server running on port 9095")
server.serve_forever()
