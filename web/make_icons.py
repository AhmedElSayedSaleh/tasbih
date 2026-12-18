"""Rasterizes the tasbih-beads icon to PNG (no external deps). Run: python3 web/make_icons.py"""
import math, struct, zlib, os

BG = (0x0F, 0x36, 0x31); GOLD = (0xD4, 0xAF, 0x6A); SOFT = (0xE9, 0xD4, 0xA4); LINE = (0x8A, 0x70, 0x40)

beads = [(50 + 24 * math.sin(math.radians(i * 30)), 46 - 24 * math.cos(math.radians(i * 30))) for i in range(12) if i != 6]

def color_at(x, y):
    """x, y in the 100-unit design grid (centred so content sits in the safe zone)."""
    if (x - 50) ** 2 + (y - 70) ** 2 <= 36: return SOFT                       # imam bead
    for bx, by in beads:
        if (x - bx) ** 2 + (y - by) ** 2 <= 4.6 ** 2: return GOLD
    if 49 <= x <= 51 and 76 <= y <= 82: return GOLD                              # cord
    if 82 <= y <= 92:                                                             # tassel
        half = 4 + (y - 82) * 0.3
        if abs(x - 50) <= half: return GOLD
    if abs(math.hypot(x - 50, y - 46) - 24) <= 0.5: return LINE                   # string
    return BG

def render(size, scale, ss=3):
    """scale: fraction of the canvas the 100-unit design spans (smaller = more padding)."""
    rows = []
    span = size * scale
    ox = (size - span) / 2
    oy = (size - span) / 2 - span * 0.047   # design centre is y≈54.7, nudge up
    for py in range(size):
        row = bytearray([0])
        for px in range(size):
            r = g = b = 0
            for sy in range(ss):
                for sx in range(ss):
                    x = ((px + (sx + 0.5) / ss) - ox) / span * 100
                    y = ((py + (sy + 0.5) / ss) - oy) / span * 100
                    c = color_at(x, y)
                    r += c[0]; g += c[1]; b += c[2]
            n = ss * ss
            row += bytes((r // n, g // n, b // n))
        rows.append(bytes(row))
    raw = b"".join(rows)
    def chunk(t, d): return struct.pack(">I", len(d)) + t + d + struct.pack(">I", zlib.crc32(t + d) & 0xffffffff)
    return b"\x89PNG\r\n\x1a\n" + chunk(b"IHDR", struct.pack(">IIBBBBB", size, size, 8, 2, 0, 0, 0)) + \
        chunk(b"IDAT", zlib.compress(raw, 9)) + chunk(b"IEND", b"")

out = os.path.join(os.path.dirname(__file__), "icons")
for name, size, scale in [("icon-192.png", 192, 0.95), ("icon-512.png", 512, 0.95),
                          ("maskable-512.png", 512, 0.72), ("apple-touch-icon.png", 180, 0.9)]:
    open(os.path.join(out, name), "wb").write(render(size, scale))
    print("wrote", name)
