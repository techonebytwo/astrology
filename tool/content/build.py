# -*- coding: utf-8 -*-
import json, os, sys
sys.path.insert(0, os.path.dirname(__file__))
from part1 import LAGNA, RASI
from part2 import NAK, NAV_EN, NAV_TA
from part3 import YOGAM, REASONS, PORUTHAM, TERMS
from part4 import PIH
RASI_EN = ['Mesham','Rishabam','Mithunam','Kadagam','Simmam','Kanni','Thulam','Viruchigam','Dhanusu','Magaram','Kumbam','Meenam']
RASI_TA = ['மேஷ','ரிஷப','மிதுன','கடக','சிம்ம','கன்னி','துலா','விருச்சிக','தனுசு','மகர','கும்ப','மீன']
out = sys.argv[1]
assert len(LAGNA)==12 and len(RASI)==12 and len(NAK)==27 and len(PIH)==9
for p,v in PIH.items(): assert len(v)==12, p
for lang, i in (('en',0),('ta',1)):
    d = os.path.join(out, lang); os.makedirs(d, exist_ok=True)
    def dump(name, obj):
        with open(os.path.join(d,name),'w',encoding='utf-8') as f:
            json.dump(obj, f, ensure_ascii=False, indent=1); f.write('\n')
    note = "Original text written for Jathagam. reviewed=false until a human Tamil editor approves it."
    dump('lagna_palan.json', {"note": note, "entries": [{"title": e[i], "text": e[2+i], "reviewed": False} for e in LAGNA]})
    dump('rasi_palan.json', {"note": note, "entries": [{"title": e[i], "text": e[2+i], "reviewed": False} for e in RASI]})
    entries = []
    for n, e in enumerate(NAK):
        padam = []
        for p in range(4):
            nav = (n*4 + p) % 12
            if lang == 'en':
                padam.append(f"Padam {p+1} falls in the {RASI_EN[nav]} navamsa, {NAV_EN[nav]}.")
            else:
                padam.append(f"{p+1}-ஆம் பாதம் {RASI_TA[nav]} நவாம்சத்தில் அமைகிறது; {NAV_TA[nav]}.")
        entries.append({"title": e[i], "text": e[2+i], "padam": padam, "reviewed": False})
    dump('nakshatra_palan.json', {"note": note, "entries": entries})
    dump('yogam.json', {"note": note,
        "items": {k: {"name": v[i], "text": v[2+i], "reviewed": False} for k,v in YOGAM.items()},
        "reasons": {k: v[i] for k,v in REASONS.items()}})
    dump('porutham_explanations.json', {"note": note,
        "kinds": {k: {"name": v[i], "about": v[2+i], "reviewed": False,
                      "reasons": {r: t[i] for r,t in v[4].items()}} for k,v in PORUTHAM.items()},
        "terms": {g: {k: t[i] for k,t in m.items()} for g,m in TERMS.items()}})
    dump('planet_in_house.json', {"note": note,
        "planets": {p: {"houses": [h[i] for h in v], "reviewed": False} for p,v in PIH.items()}})
print('ok')
