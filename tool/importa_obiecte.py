"""Pregătește obiectele ilustrate pentru aplicație: design/obiecte/*.svg → assets/obiecte/*.svg.

Scoate metadatele C2PA și dreptunghiul alb de fundal, apoi strânge viewBox-ul pe conținut
(pătrat, cu o margine mică), ca obiectele să aibă aceeași mărime vizuală în fișe.
Scrie și o foaie de contact PNG în design/obiecte/_contact.png pentru verificare.
Rulare: python tool/importa_obiecte.py
"""
import re
from io import BytesIO
from pathlib import Path

import resvg_py
from PIL import Image

ROOT = Path(__file__).resolve().parent.parent
SRC = ROOT / 'design/obiecte'
OUT = ROOT / 'assets/obiecte'
MARGINE = 0.04  # din latura pătratului final


def curata(svg: str) -> str:
    svg = re.sub(r'<metadata>.*?</metadata>', '', svg, flags=re.S)
    svg = re.sub(r'\s*xmlns:c2pa="[^"]*"', '', svg)
    svg = re.sub(r'<path[^>]*fill="rgb\(25[0-5],25[0-5],25[0-5]\)"[^>]*d="M 0 0 L (\d+) 0 L \1 \1 L 0 \1 L 0 0 z"\s*/>', '', svg)
    return svg


def cutie(svg: str, latura: float) -> tuple[float, float, float, float]:
    png = bytes(resvg_py.svg_to_bytes(svg_string=svg, width=512, height=512))
    im = Image.open(BytesIO(png)).convert('RGBA')
    x0, y0, x1, y1 = im.getchannel('A').point(lambda a: 255 if a > 8 else 0).getbbox()
    k = latura / 512
    return x0 * k, y0 * k, x1 * k, y1 * k


def main() -> None:
    OUT.mkdir(parents=True, exist_ok=True)
    miniaturi = []
    for f in sorted(SRC.glob('*.svg')):
        svg = curata(f.read_text(encoding='utf-8'))
        latura = float(re.search(r'viewBox="0 0 (\d+)', svg).group(1))
        x0, y0, x1, y1 = cutie(svg, latura)
        l = max(x1 - x0, y1 - y0) * (1 + 2 * MARGINE)
        cx, cy = (x0 + x1) / 2, (y0 + y1) / 2
        vb = f'{cx - l / 2:.1f} {cy - l / 2:.1f} {l:.1f} {l:.1f}'
        svg = re.sub(r'viewBox="[^"]+"', f'viewBox="{vb}"', svg, count=1)
        svg = re.sub(r'\s(width|height)="\d+"', '', svg, count=2)
        svg = svg.replace(' preserveAspectRatio="none"', '')
        (OUT / f.name).write_text(svg, encoding='utf-8', newline='\n')
        png = bytes(resvg_py.svg_to_bytes(svg_string=svg, width=160, height=160))
        miniaturi.append(Image.open(BytesIO(png)).convert('RGBA'))
    col = 8
    foaie = Image.new('RGBA', (col * 170, ((len(miniaturi) + col - 1) // col) * 170), (253, 246, 232, 255))
    for i, m in enumerate(miniaturi):
        foaie.alpha_composite(m, (i % col * 170 + 5, i // col * 170 + 5))
    foaie.save(SRC / '_contact.png')
    print(f'{len(miniaturi)} obiecte')


if __name__ == '__main__':
    main()
