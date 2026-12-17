# Personaje — stil Recraft

- Stil Recraft privat: **Jocul Carlei - personaje**, ID `b5768add-b240-4ea9-89da-560787a16d71` (model recraftv4_1_vector).
- Prompt de stil: ilustrație vectorială plată de carte pentru copii, forme rotunjite, contur maro-cald închis, paletă pastel caldă, fețe simple cu ochi-punct și obraji rumeni, fundal alb, fără text.
- Cost: 4 credite per imagine vectorială (2026-12-17).
- Toate personajele noi se generează cu `input_style_id` de mai sus, câte un personaj per imagine („single character only”).
- Expresiile educatoarei (vorbește, bucuroasă) se fac din animație în aplicație, nu din imagini separate (variantele generate nu au ieșit consecvente).

| Fișier | Ce e |
|---|---|
| `educatoare/educatoare-1..4.svg` | înfățișările alese de proprietar (șatenă cu cardigan albastru, blondă cu ochelari, roșcată, brunetă cu împletitură) |
| `mascota/vulpita.svg` | mascota jocului |
| `copii/fetita.svg`, `copii/baietel.svg` | copii pentru avatare și scene |
| `animale/iepuras.svg`, `ursulet.svg`, `pisicuta.svg` | primii prieteni din telefon |

Fișierele au fundal alb (un path pe toată suprafața) și metadate C2PA; pregătirea pentru aplicație (fundal transparent, metadate scoase) se face la import.

## Obiecte pentru fișe (2026-12-17)

31 de obiecte noi (124 de credite) cu același stil, prompt „A single …, single object only, centered, children's book flat illustration, no text, white background”; sursele în `design/obiecte/surse.txt`. `vulpe` și `iepure` refolosesc personajele. Pregătire: `python tool/importa_obiecte.py` → `assets/obiecte/` și foaia `_contact.png`.
