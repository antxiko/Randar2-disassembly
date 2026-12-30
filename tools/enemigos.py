# -*- coding: utf-8 -*-
"""Los enemigos de Randar II, leidos de los DATA de los programas del disco."""
import os,sys
sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
import basic as B
CAMPO={8210:0,8220:1,8230:2,8231:3,8232:4}; ESPACIO={8100:0,8110:1,8120:2,8125:3}
SITIOS='SPACE1 KAI-I SPACE2 SPACE3 OTO-F SIZ-F JIN-F NAN-F URU-F OTO-C SIZ-C MIK-C JIN-C URU-C ANK-C'.split()
# nombre del cuarto enemigo de las rutas, que no va en la lista: lo pone el programa a mano
APARTE={('SPACE1',8125):'トマトーンアルファ',('SPACE3',8125):'フーマ'}
def lee(prog,lineas):
    """[(linea, nombre, E(1..14), (XL,YL,LY))]"""
    T={n:t.strip() for n,t in lineas}; esp=prog in('SPACE1','SPACE2','SPACE3','KAI-I')
    N=[B.junta(x.strip()) for x in T[8130 if esp else 8240][5:].split(',')]; o=[]
    for n,i in (ESPACIO if esp else CAMPO).items():
        if n not in T or not T[n].startswith('DATA'): continue
        v=[int(x) for x in T[n][5:].split(',')]
        assert len(v)==17,(prog,n)
        o.append((n,N[i] if i<len(N) else APARTE[prog,n],v[:14],tuple(v[14:])))
    return o
def deja(lineas):
    """(de cada cien veces, cuantas deja algo; si puede ser un arma)"""
    import re
    T=dict(lineas); t=' '.join(T.get(n,'') for n in(4185,4190)); m=re.search(r'IF A>(\d+) THEN',t)
    return int(m[1]) if m else 0,'E(12)' in T.get(4205,'')
def nota(e,arma=False):
    n,nom,v,_=e
    s='%s: %d puntos, ataque %s, defensa %d, falla el %d %%'%(nom,v[1],' y '.join(str(x) for x in v[2:4] if x) or '0',v[7],v[13])
    if v[11] and arma: s+='; de lo que deja, el %d %% es un arma'%v[11]
    return s
