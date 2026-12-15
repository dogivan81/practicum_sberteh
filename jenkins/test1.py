from http.server import HTTPServer
from threading import Thread
from urllib.request import urlopen
from src.__main__ import Handler


def test_health():
    server = HTTPServer(("localhost", 0), Handler)
    Thread(target=server.serve_forever, daemon=True).start()

    with urlopen(f"http://localhost:{server.server_port}/health") as response:
        assert response.status == 200
        assert response.read() == b"OK"

    server.shutdown()
    server.server_close()