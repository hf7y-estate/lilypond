# Stamp play buttons with links to the Drive audio clips onto the short score.
# usage: python3 audio-links.py IN.pdf OUT.pdf CLIPS_DIR FULL.mp3 [EMBED.pdf]
# EMBED.pdf: the same page with the mp3s inside it, so it plays with no network: each
# round button is a FileAttachment annotation, and the clips are in the viewer's
# attachments list. The words beside a button keep the Drive link, for viewers that
# ignore attachments; the two must not overlap (Evince would open both).
#   (needs pypdf and reportlab: spencer.sh archive uses ~/.cache/eris-render/venv)
# The Drive file ids below are the clips from audio-clips.sh, uploaded to the Drive
# folder "Propreantepenultimatum audio" (shared with Spencer, view only).
# Badge positions are read off the short score itself (pdftotext -bbox): the pass
# numbers 1-5 in A's names, the A watermark, and B's and C's first bar numbers
# (66, 81; the B and C letters are not in the text layer). Durations from the clips.
import sys, io, os, re, subprocess
from pypdf import PdfReader, PdfWriter
from pypdf.annotations import Link
from pypdf.generic import ArrayObject, FloatObject, NumberObject, DictionaryObject, NameObject, StreamObject, TextStringObject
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
blue = Color(0.12, 0.38, 0.78)
src, dst, clips, full = sys.argv[1:5]
_box = PdfReader(src).pages[0].mediabox  # the page's size (letter since Dec 24; was A4)
W, H = float(_box.width), float(_box.height)

def words():  # (text, xMin, yMin, xMax, yMax), y from the top; the white outlines repeat words, keep the first
    out = subprocess.run(["pdftotext", "-bbox", "-f", "1", "-l", "1", src, "-"], capture_output=True, text=True, check=True).stdout
    for m in re.finditer(r'xMin="([\d.]+)" yMin="([\d.]+)" xMax="([\d.]+)" yMax="([\d.]+)">([^<]*)<', out):
        yield (m.group(5),) + tuple(float(v) for v in m.group(1, 2, 3, 4))
def first(pred):
    for w in words():
        if pred(w): return w
    sys.exit("audio-links.py: anchor not found on the short score")
def secs(path):
    return float(subprocess.run(["ffprobe", "-v", "error", "-show_entries", "format=duration", "-of", "csv=p=0", path],
                                capture_output=True, text=True, check=True).stdout)
def mmss(path):
    s = round(secs(path)); return "%d:%02d" % (s // 60, s % 60)
clip = lambda n: "%s/Propreantepenultimatum-%s.mp3" % (clips, n)

wA = first(lambda w: w[0] == "A" and w[3] - w[1] > 50)          # the A watermark
num = [first(lambda w, n=n: w[0] == str(n) and w[1] < 100 and w[2] < wA[4] + 60) for n in range(1, 6)]
drums = first(lambda w: w[0] == "Drums")
b76 = first(lambda w: w[0] == "66"); b92 = first(lambda w: w[0] == "81")  # (names kept from 76, 92)
# (clip, x, y-from-top of badge centre, label, extra link rect (x0, top0, x1, top1) or None)
badges = [
    ("full", 24, 22, "play the whole piece (%s)" % mmss(full), None),
    ("A", 24, wA[2] - 4, "A (%s)" % mmss(clip("A")), (wA[1], wA[2] + 6, wA[1] + 36, wA[4] + 6)),
]
for k, w in enumerate(num):   # A1-A5: left of each pass number; the link spans its names
    bottom = num[k + 1][2] - 3 if k < 4 else drums[4] + 3
    badges.append(("A%d" % (k + 1), w[1] - 9, (w[2] + w[4]) / 2, None, (w[1] - 14, w[2] - 3, 160, bottom)))
badges += [
    ("B", 24, b76[2] + 4, "B (%s)" % mmss(clip("B")), (16, b76[2] + 14, 52, b76[2] + 140)),
    ("C", 24, b92[2] + 4, "C (%s)" % mmss(clip("C")), (16, b92[2] + 14, 52, H - 8)),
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

w = PdfWriter(clone_from=src); page = w.pages[0]
buf = io.BytesIO(); c = canvas.Canvas(buf, pagesize=(W, H))
rects = []; buttons = []
for clip, x, top, label, extra in badges:
    rects.append((clip, badge(c, x, H - top, label)))
    buttons.append((clip, (x - 5.2, H - top - 5.2, x + 5.2, H - top + 5.2)))
    if extra:
        x0, t0, x1, t1 = extra
        rects.append((clip, (x0, H - t1, x1, H - t0)))
c.save(); buf.seek(0)
page.merge_page(PdfReader(buf).pages[0])
links = []
for clip, r in rects:
    a = Link(rect=r, url=url[clip])
    a[NameObject("/Border")] = ArrayObject([NumberObject(0), NumberObject(0), NumberObject(0)])
    links.append((clip, w.add_annotation(page_number=0, annotation=a)))
w.add_metadata({"/Title": "Propreantepenultimatum (with audio links)"})
w.write(dst)
print(len(rects), "links")

if len(sys.argv) > 5:
    def stream(data, **entries):
        s = StreamObject(); s.set_data(data)
        s.update({NameObject("/" + k): v for k, v in entries.items()})
        return s
    spec = {}  # clip -> its file, embedded once: its buttons and the attachments list share it
    for clip in url:
        path = full if clip == "full" else "%s/Propreantepenultimatum-%s.mp3" % (clips, clip)
        data = open(path, "rb").read(); name = TextStringObject(os.path.basename(path))
        f = w._add_object(stream(data, Type=NameObject("/EmbeddedFile"), Subtype=NameObject("/audio/mpeg"),
                                 Params=DictionaryObject({NameObject("/Size"): NumberObject(len(data))})))
        spec[clip] = w._add_object(DictionaryObject({
            NameObject("/Type"): NameObject("/Filespec"), NameObject("/F"): name, NameObject("/UF"): name,
            NameObject("/Desc"): TextStringObject("the whole piece" if clip == "full" else clip),
            NameObject("/EF"): DictionaryObject({NameObject("/F"): f, NameObject("/UF"): f})}))
    for clip, a in links:  # the Drive links start right of the button
        x0, y0, x1, y1 = (float(v) for v in a["/Rect"])
        for b, (_, by0, bx1, by1) in buttons:
            if b == clip and by0 < y1 and by1 > y0:
                x0 = max(x0, bx1)
        if x1 > x0:
            a[NameObject("/Rect")] = ArrayObject([FloatObject(v) for v in (x0, y0, x1, y1)])
        else:  # the button alone (A1-A5): its names have a link of their own
            page["/Annots"].remove(a.indirect_reference)
    for clip, r in buttons:
        box = ArrayObject([FloatObject(v) for v in r])
        # an empty appearance: the button is already drawn, the viewer adds no paperclip
        none = w._add_object(stream(b"", Type=NameObject("/XObject"), Subtype=NameObject("/Form"), BBox=box))
        button = DictionaryObject({
            NameObject("/Type"): NameObject("/Annot"), NameObject("/Subtype"): NameObject("/FileAttachment"),
            NameObject("/Rect"): box, NameObject("/F"): NumberObject(4), NameObject("/FS"): spec[clip],
            NameObject("/AP"): DictionaryObject({NameObject("/N"): none})})
        # Evince opens an empty note with every attachment it plays; a 1 pt popup keeps the note small
        button[NameObject("/Popup")] = w._add_object(DictionaryObject({
            NameObject("/Type"): NameObject("/Annot"), NameObject("/Subtype"): NameObject("/Popup"),
            NameObject("/Rect"): ArrayObject([FloatObject(v) for v in (r[2], r[1] - 1, r[2] + 1, r[1])]),
            NameObject("/Parent"): w._add_object(button)}))
        page["/Annots"].extend([button.indirect_reference, button.raw_get("/Popup")])
    names = ArrayObject()
    for s in sorted(spec.values(), key=lambda s: s.get_object()["/UF"]):  # a name tree is sorted
        names += [s.get_object()["/UF"], s]
    w._root_object[NameObject("/Names")] = DictionaryObject({
        NameObject("/EmbeddedFiles"): DictionaryObject({NameObject("/Names"): names})})
    w.write(sys.argv[5])
    print(len(spec), "clips embedded")
