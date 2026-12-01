
from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer
import json
import os


class HealthHandler(BaseHTTPRequestHandler):

    def do_GET(self):

        if self.path == "/":
            response = {
                "application": "Dockerized Health Monitor",
                "status": "running"
            }

        elif self.path == "/health":
            response = {
                "status": "healthy"
            }

        else:
            self.send_response(404)
            self.end_headers()
            return

        self.send_response(200)
        self.send_header("Content-Type", "application/json")
        self.end_headers()

        self.wfile.write(json.dumps(response).encode())

    def log_message(self, format, *args):
        print(
            "%s - %s" % (self.address_string(), format % args),
            flush=True
        )


if __name__ == "__main__":

    port = int(os.environ.get("PORT", "8000"))

    server = ThreadingHTTPServer(
        ("0.0.0.0", port),
        HealthHandler
    )

    print(f"Server running on port {port}", flush=True)

    server.serve_forever()

