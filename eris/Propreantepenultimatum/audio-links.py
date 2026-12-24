# Stamp play buttons with links to the Drive audio clips onto the short score.
# usage: python3 audio-links.py IN.pdf OUT.pdf   (needs pypdf and reportlab, e.g. in a venv)
# The Drive file ids below are the clips from audio-clips.sh, uploaded to the Drive
# folder "Propreantepenultimatum audio" (shared with Spencer, view only).
# Badge positions are hand-placed against the short score layout: re-check after layout changes.
import sys, io
from pypdf import PdfReader, PdfWriter
from pypdf.annotations import Link
from pypdf.generic import ArrayObject, FloatObject, NumberObject, DictionaryObject, NameObject, TextStringObject
from reportlab.pdfgen import canvas
from reportlab.lib.colors import Color

D = "https://drive.google.com/file/d/%s/view"
url = {
    "full": D % "1Cjh8y9DHdAF1QYpAmN8Yk1d7xZmtal74",
    "A": D % "1XfSnaWYtPi9sxuAguSAPvVYSFafmhXte",
    "A1": D % "1b7hynSSbHN5GRa3LiYWshwTtnZnsjoFF",
    "A2": D % "1uZnc60cBIh1BoxtPOMZq0XcAcztKypZf",
    "A3": D % "14Eza3tDRq5MM4mNqnlf-4NHJLu9bAagT",
    "A4": D % "1kBfk6tT1T4d6KHqdrY-CL1YvdGfraG3H",
    "A5": D % "1fmE2eEanpO_N9ItzuXoybtUaujflgGwh",
    "B": D % "1KchrPr7Uh9dRp5uEpQGSgHMOmTzZIqfh",
    "C": D % "1MT-fdoNDSXJS11WaogijS3mvpJ7X3SoV",
}
H = 841.89
blue = Color(0.12, 0.38, 0.78)
# (clip, x, y-from-top of badge centre, label, extra link rect (x0, top0, x1, top1) or None)
badges = [
    ("full", 24, 22, "play the whole piece (4:17)", None),
    ("A", 24, 50, "A (1:30)", (16, 60, 52, 186)),
    ("A1", 457, 289.8, None, (450, 283, 545, 296)),
    ("A2", 457, 310.5, None, (450, 304, 545, 317)),
    ("A3", 457, 331.0, None, (450, 324, 545, 338)),
    ("A4", 457, 356.5, None, (450, 345, 545, 368)),
    ("A5", 457, 396.5, None, (450, 375, 545, 418)),
    ("B", 24, 461, "B (0:17)", (16, 470, 52, 596)),
    ("C", 24, 751, "C (0:19)", (16, 760, 52, 835)),
]

def badge(c, x, y, label):
    r = 4.2
    c.setFillColor(blue); c.circle(x, y, r, stroke=0, fill=1)
    c.setFillColorRGB(1, 1, 1)
    p = c.beginPath(); p.moveTo(x - 1.4, y - 2.2); p.lineTo(x - 1.4, y + 2.2); p.lineTo(x + 2.4, y); p.close()
    c.drawPath(p, stroke=0, fill=1)
    w = 2 * r
    if label:
        c.setFillColor(blue); c.setFont("Helvetica-Bold", 7.5)
        c.drawString(x + r + 2.5, y - 2.6, label)
        w += 2.5 + c.stringWidth(label, "Helvetica-Bold", 7.5)
    return (x - r - 1, y - r - 1, x - r + w + 1, y + r + 1)

w = PdfWriter(clone_from=sys.argv[1]); page = w.pages[0]
buf = io.BytesIO(); c = canvas.Canvas(buf, pagesize=(595.28, H))
rects = []
for clip, x, top, label, extra in badges:
    rects.append((clip, badge(c, x, H - top, label)))
    if extra:
        x0, t0, x1, t1 = extra
        rects.append((clip, (x0, H - t1, x1, H - t0)))
c.save(); buf.seek(0)
page.merge_page(PdfReader(buf).pages[0])
for clip, r in rects:
    a = Link(rect=r, url=url[clip])
    a[NameObject("/Border")] = ArrayObject([NumberObject(0), NumberObject(0), NumberObject(0)])
    w.add_annotation(page_number=0, annotation=a)
w.add_metadata({"/Title": "Propreantepenultimatum (with audio links)"})
w.write(sys.argv[2])
print(len(rects), "links")
