#!/usr/bin/env python3
"""Build the GTM Brain share cards.

    pip install segno
    python3 docs/brand/make-cards.py https://gtmbrain.com gtmbrain.com

Arg 1 is the URL the QR encodes. Arg 2 is the link printed on the card
(defaults to arg 1 with the scheme stripped). Writes, next to this file:

    card-share.html / .png   1080x1920. Show it on your phone, or post it as a story.
    card-print.html / .pdf   3.5 x 2 in business card, 300dpi, full bleed background.

Re-run it whenever the canonical link changes. Nothing else needs editing.
"""
import pathlib, re, shutil, subprocess, sys
import segno

HERE = pathlib.Path(__file__).parent
URL = sys.argv[1] if len(sys.argv) > 1 else "https://github.com/alielshenawy1/Ali-GTM-Brain-Skill"
SHOWN = sys.argv[2] if len(sys.argv) > 2 else URL.split("://", 1)[-1].rstrip("/")

TAGLINE = "The context layer for your go-to-market."
SUB = ("Stop re-explaining your company to your AI. Free, MIT, "
       "works in Claude Code, Cursor, and any agent that reads a file.")

css = (HERE / "card-template.html").read_text()
logo = (HERE / "logo.svg").read_text().split("?>")[-1].strip()
_q = segno.make(URL, error="h")
_n = _q.symbol_size(scale=1, border=0)[0]
# segno emits width/height but no viewBox, so CSS sizing would crop instead of scale.
qr = re.sub(r'<svg width="\d+" height="\d+"',
            f'<svg viewBox="0 0 {_n} {_n}" preserveAspectRatio="xMidYMid meet"',
            _q.svg_inline(border=0, dark="#0B0F17"), count=1)

# a long link wraps badly on the card, so size it to fit
_big = 46 if len(SHOWN) <= 24 else (38 if len(SHOWN) <= 34 else 31)
_small = 27 if len(SHOWN) <= 24 else (23 if len(SHOWN) <= 34 else 19)


def wrap(body: str) -> str:
    return f"{css}\n{body}\n"


share = wrap(f"""
<div class="card">
  <div class="grid"></div>
  <div class="inner">
    {logo}
    <h1>GTM Brain</h1>
    <div class="tag">{TAGLINE}</div>
    <div class="sub">{SUB}</div>
    <div class="qrbox">{qr}</div>
    <div class="link" style="font-size:{_big}px">{SHOWN}</div>
    <div class="foot">
      <span class="pill">Claude Code</span>
      <span class="pill">Cursor</span>
      <span class="pill">Any AI agent</span>
      <span class="pill">MIT &middot; free forever</span>
    </div>
  </div>
</div>
""")

pr = wrap(f"""
<style>@page{{size:3.5in 2in;margin:0}}html,body{{margin:0}}</style>
<div class="biz">
  {logo}
  <div class="txt">
    <h2>GTM Brain</h2>
    <div class="t2">{TAGLINE}<br>Free and open source.</div>
    <div class="l2" style="font-size:{_small}px">{SHOWN}</div>
  </div>
  <div class="qr2">{qr}</div>
</div>
""")

(HERE / "card-share.html").write_text(share)
(HERE / "card-print.html").write_text(pr)

chrome = next((p for p in [
    "/opt/pw-browsers/chromium-1194/chrome-linux/chrome",
    shutil.which("chromium"), shutil.which("google-chrome"),
] if p and pathlib.Path(p).exists()), None)

if chrome:
    base = ["--headless", "--disable-gpu", "--no-sandbox", "--hide-scrollbars"]
    subprocess.run([chrome, *base, f"--screenshot={HERE/'card-share.png'}",
                    "--window-size=1080,1920", f"file://{HERE/'card-share.html'}"],
                   check=True, capture_output=True)
    subprocess.run([chrome, *base, f"--print-to-pdf={HERE/'card-print.pdf'}",
                    "--no-pdf-header-footer", f"file://{HERE/'card-print.html'}"],
                   check=True, capture_output=True)
    print("wrote card-share.png and card-print.pdf")
else:
    print("no chromium found; HTML written, render it yourself")

print(f"link: {URL}  shown as: {SHOWN}")
