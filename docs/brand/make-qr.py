#!/usr/bin/env python3
"""Regenerate the GTM Brain QR codes.

    pip install segno
    python3 docs/brand/make-qr.py https://gtmbrain.com

Writes qr.svg (vector, for print) and qr.png (for slides and social) next to
this file. Run it again whenever the canonical link changes.
"""
import sys, pathlib, segno

url = sys.argv[1] if len(sys.argv) > 1 else "https://github.com/alielshenawy1/gtm-brain"
here = pathlib.Path(__file__).parent
name = sys.argv[2] if len(sys.argv) > 2 else "qr"

q = segno.make(url, error="h")          # high correction: survives a logo punch-out and bad printing
q.save(here / f"{name}.svg", scale=10, border=2, dark="#0B0F17", light=None)
q.save(here / f"{name}.png", scale=12, border=2, dark="#0B0F17", light="#FFFFFF")
print(f"{name}.svg + {name}.png -> {url}")
