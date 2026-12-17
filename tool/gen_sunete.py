"""Generează sunetele butoanelor (sinteză proprie, CC0) în assets/sunete/butoane.

Rețetele urmează prototipul (design/prototip/proto.js, obiectul Sunet).
Fiecare set are 4 variante. Cere ffmpeg (libvorbis) în PATH.
Rulare: python tool/gen_sunete.py
"""
import math, os, struct, subprocess, tempfile, wave

SR = 44100
OUT = os.path.join(os.path.dirname(__file__), '..', 'assets', 'sunete', 'butoane')


def ton(buf, f0, f1=None, t=0.0, d=0.15, g=0.4, a=0.005, tip='sine', vib=0.0, vib_f=12.0):
    start = int(t * SR)
    n = int((d + 0.05) * SR)
    need = start + n
    if len(buf) < need:
        buf.extend([0.0] * (need - len(buf)))
    faza = 0.0
    for i in range(n):
        x = i / SR
        if f1:
            k = min(x / (d * 0.8), 1.0)
            f = f0 * (f1 / f0) ** k
        else:
            f = f0
        if vib:
            f += vib * math.sin(2 * math.pi * vib_f * x)
        faza += 2 * math.pi * f / SR
        if tip == 'triangle':
            s = 2 / math.pi * math.asin(math.sin(faza))
        else:
            s = math.sin(faza)
        if x < a:
            env = 0.0001 * (g / 0.0001) ** (x / a)
        elif x < d:
            env = g * (0.0001 / g) ** ((x - a) / (d - a))
        else:
            env = 0.0
        buf[start + i] += s * env


def clopot(buf, f, t=0.0, g=0.25):
    for m, gg, d in ((1, 1, 0.9), (2.76, 0.35, 0.45), (5.4, 0.15, 0.25)):
        ton(buf, f * m, t=t, d=d, g=g * gg, a=0.003)


def bule(v):
    b = []
    k = 1 + 0.08 * v
    ton(b, 380 * k, 980 * k, d=0.1, g=0.5)
    if v % 2:
        ton(b, 520 * k, 1350 * k, t=0.09, d=0.1, g=0.45)
    return b


def xilofon(v):
    b = []
    f = [523.25, 659.25, 783.99, 880.0][v]
    ton(b, f, d=0.45, g=0.5, a=0.002, tip='triangle')
    ton(b, f * 4, d=0.12, g=0.08, a=0.002)
    return b


def animalute(v):
    b = []
    k = 1 + 0.07 * v
    ton(b, 1800 * k, 2700 * k, d=0.07, g=0.25)
    ton(b, 1900 * k, 2900 * k, t=0.1, d=0.07, g=0.25)
    if v >= 2:
        ton(b, 2100 * k, 3200 * k, t=0.2, d=0.08, g=0.25)
    return b


def boing(v):
    b = []
    k = 1 + 0.12 * v
    ton(b, 130 * k, 420 * k, d=0.32, g=0.5, vib=28, vib_f=14)
    return b


def clopotei(v):
    b = []
    clopot(b, [1318.5, 1568.0, 1760.0, 2093.0][v])
    return b


SETURI = {'bule': bule, 'xilofon': xilofon, 'animalute': animalute, 'boing': boing, 'clopotei': clopotei}


def scrie(buf, cale):
    varf = max(1e-9, max(abs(s) for s in buf))
    scara = min(1.0, 0.89 / varf)
    with tempfile.TemporaryDirectory() as tmp:
        wav = os.path.join(tmp, 'x.wav')
        with wave.open(wav, 'wb') as w:
            w.setnchannels(1); w.setsampwidth(2); w.setframerate(SR)
            w.writeframes(b''.join(struct.pack('<h', int(s * scara * 32767)) for s in buf))
        subprocess.run(['ffmpeg', '-y', '-loglevel', 'error', '-i', wav, '-c:a', 'libvorbis',
                        '-q:a', '4', '-map_metadata', '-1', cale], check=True)


if __name__ == '__main__':
    for nume, fn in SETURI.items():
        d = os.path.join(OUT, nume)
        os.makedirs(d, exist_ok=True)
        for v in range(4):
            scrie(fn(v), os.path.join(d, f'{nume}-{v + 1}.ogg'))
    print('gata')
