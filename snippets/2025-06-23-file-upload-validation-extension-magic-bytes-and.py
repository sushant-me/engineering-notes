# File upload validation: extension, magic bytes and storage path (2025-06-23)

from PIL import Image
from uuid import uuid4

Image.open(upload.stream).verify()            # parses the header, raises on junk
stored = f"/srv/uploads/{uuid4().hex}.png"    # server-chosen name, fixed type
