# Dessine l'icône de l'application à partir du modèle : le corps en points lumineux, sur fond de nuit.
# Usage : python3 outils/fabriquer-icone.py     (demande Pillow ; écrit godot/icone*.png et store/fiche/icone-512.png)
#   godot/icone.png         512 × 512, opaque : icône du projet, icône Android, écran de lancement
#   godot/icone_avant.png   432 × 432, fond transparent : premier plan de l'icône adaptative (sujet dans les 66 % du centre)
#   godot/icone_fond.png    432 × 432 : arrière-plan de l'icône adaptative
import json, os, struct, random
from PIL import Image, ImageChops, ImageDraw, ImageFilter

racine = os.path.join(os.path.dirname(os.path.abspath(__file__)), '..')
godot = os.path.join(racine, 'godot')
modele = json.load(open(os.path.join(godot, 'modele.json'), encoding='utf-8'))
corps = modele['noeuds'][modele['racines']['femme']]
with open(os.path.join(godot, 'modele.bin'), 'rb') as f:
    f.seek(corps['pos'])
    brut = f.read(corps['n'] * 12)
pts = [struct.unpack_from('<3f', brut, 12 * i) for i in range(corps['n'])]
ys = [p[1] for p in pts]
bas, haut = min(ys), max(ys)
milieu_x = sum(p[0] for p in pts) / len(pts)
NUIT = (5, 6, 14)


def figure(taille, part, fond):
    """Le corps debout, centré, occupant `part` de la hauteur ; `fond` : couleur opaque, ou None pour la transparence."""
    k = 4                                  # dessiné quatre fois plus grand, puis réduit : points lissés
    g = taille * k
    lueur = Image.new('RGB', (g, g), (0, 0, 0))
    d = ImageDraw.Draw(lueur)
    ech = g * part / (haut - bas)
    hasard = random.Random(7)              # même image à chaque fabrication
    pas = max(1, len(pts) // 9000)
    for x, y, _z in pts[::pas]:
        px = g / 2 + (x - milieu_x) * ech
        py = g / 2 + ((haut + bas) / 2 - y) * ech
        t = (y - bas) / (haut - bas)       # des pieds (bleu) à la tête (blanc chaud)
        c = (int(90 + 150 * t), int(130 + 90 * t), int(255 - 60 * t))
        r = k * taille / 512 * hasard.choice((1.0, 1.0, 1.4, 2.0))
        d.ellipse((px - r, py - r, px + r, py + r), fill=c)
    halo = lueur.filter(ImageFilter.GaussianBlur(g / 60))
    lueur = ImageChops.add(lueur, halo).resize((taille, taille), Image.LANCZOS)
    if fond is not None:
        return ImageChops.add(Image.new('RGB', (taille, taille), fond), lueur)
    alpha = lueur.convert('L').point(lambda v: min(255, v * 3))
    return Image.merge('RGBA', (*lueur.split(), alpha))


figure(512, 0.86, NUIT).save(os.path.join(godot, 'icone.png'))
figure(432, 0.58, None).save(os.path.join(godot, 'icone_avant.png'))
Image.new('RGB', (432, 432), NUIT).save(os.path.join(godot, 'icone_fond.png'))
os.makedirs(os.path.join(racine, 'store', 'fiche'), exist_ok=True)
figure(512, 0.86, NUIT).save(os.path.join(racine, 'store', 'fiche', 'icone-512.png'))
print('icônes écrites')
