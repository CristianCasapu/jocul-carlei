"""Generează iconița adaptivă Android din ilustrația aleasă (design/iconita/varianta-1.svg).

Ieșiri în design/iconita/aleasa/: foreground.png, background.png, monochrome.png (432×432 = 108 dp × 4),
legacy-<px>.png (iconițe rotunjite pentru launchere vechi), play-512.png, previzualizare-cerc.png.
Rulare: python tool/gen_icon.py [cale-svg]
"""
import re
import sys
from pathlib import Path

import resvg_py

ROOT = Path(__file__).resolve().parent.parent
SRC = Path(sys.argv[1]) if len(sys.argv) > 1 else ROOT / 'design/iconita/varianta-1.svg'
OUT = ROOT / 'design/iconita/aleasa'

FUNDAL = '#FBD480'      # galbenul-unt din ilustrație: fundalul se contopește cu dreptunghiul ei
SCARA = 0.86            # cât din cutia de 108 dp ocupă ilustrația (pătratul ei de 4358 de unități)
COBOARA = 5.0           # cât coboară ilustrația față de centru, în dp (urechile intră în cercul vizibil)


def arta() -> tuple[str, str]:
    """(viewBox, conținutul ilustrației) fără fundalul alb și fără metadate."""
    svg = SRC.read_text(encoding='utf-8')
    svg = re.sub(r'<metadata>.*?</metadata>', '', svg, flags=re.S)
    svg = re.sub(r'<path[^>]*fill="rgb\(255,255,255\)"[^>]*d="M 0 0 L \d+ 0 L \d+ \d+ L 0 \d+ L 0 0 z"\s*/>', '', svg)
    # Dreptunghiul galben al ilustrației (contur + umplere, același traseu) dublează fundalul: îl scot.
    svg = re.sub(r'<path[^>]*d="M 942\.773 3261\.82[^"]*"\s*/>', '', svg)
    vb = re.search(r'viewBox="([^"]+)"', svg).group(1)
    corp = svg[svg.index('>', svg.index('<svg')) + 1: svg.rindex('</svg>')]
    return vb, corp


def compune(fundal: str | None, monocrom: bool = False) -> str:
    vb, corp = arta()
    lat = float(vb.split()[2])
    s = 108 * SCARA / lat
    dx = (108 - lat * s) / 2
    if monocrom:
        corp = re.sub(r'fill="rgb\([^)]*\)"', 'fill="#000"', corp)
    bg = f'<rect width="108" height="108" fill="{fundal}"/>' if fundal else ''
    return (f'<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 108 108">{bg}'
            f'<g transform="translate({dx:.3f},{dx + COBOARA:.3f}) scale({s:.6f})">{corp}</g></svg>')


def png(svg: str, px: int) -> bytes:
    return bytes(resvg_py.svg_to_bytes(svg_string=svg, width=px, height=px))


def rotunjit(svg: str, raza: float) -> str:
    """Taie compoziția într-un pătrat rotunjit (iconițe legacy, Play, previzualizare)."""
    interior = svg[svg.index('>') + 1: svg.rindex('</svg>')]
    return ('<svg xmlns="http://www.w3.org/2000/svg" viewBox="18 18 72 72">'
            f'<clipPath id="c"><rect x="18" y="18" width="72" height="72" rx="{raza}"/></clipPath>'
            f'<g clip-path="url(#c)">{interior}</g></svg>')


def main() -> None:
    OUT.mkdir(parents=True, exist_ok=True)
    (OUT / 'foreground.png').write_bytes(png(compune(None), 432))
    (OUT / 'background.png').write_bytes(png(f'<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 108 108">'
                                             f'<rect width="108" height="108" fill="{FUNDAL}"/></svg>', 432))
    (OUT / 'monochrome.png').write_bytes(png(compune(None, monocrom=True), 432))
    plin = compune(FUNDAL)
    for px in (48, 72, 96, 144, 192):
        (OUT / f'legacy-{px}.png').write_bytes(png(rotunjit(plin, 16), px))
    (OUT / 'play-512.png').write_bytes(png(rotunjit(plin, 0), 512))
    (OUT / 'previzualizare-cerc.png').write_bytes(png(rotunjit(plin, 36), 192))
    print('ok', sorted(p.name for p in OUT.iterdir()))


if __name__ == '__main__':
    main()
