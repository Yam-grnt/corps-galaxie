# Vérifie que les textes de la fiche du store tiennent dans les limites relevées dans store/EXIGENCES.md.
# Usage : python3 outils/verifier-fiche.py
import os, re, sys

LIMITES = [40, 500, 1500]      # nom, description courte, description longue (caractères)
fiche = os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', 'store', 'fiche')
ok = True
for nom in ('textes-fr.md', 'textes-en.md'):
    blocs = re.findall(r'```\n(.*?)\n```', open(os.path.join(fiche, nom), encoding='utf-8').read(), re.S)
    for texte, limite in zip(blocs, LIMITES):
        bon = len(texte) <= limite
        ok = ok and bon
        print('%s  %-14s %4d / %4d  %s' % ('ok ' if bon else 'TROP LONG', nom, len(texte), limite, texte[:40].replace('\n', ' ')))
sys.exit(0 if ok else 1)
