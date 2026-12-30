#!/usr/bin/env python3
"""EL CONTENIDO de la web de este juego: lo unico que es de este juego. Las cifras las comprueba tests/test_web.py."""

NOMBRE = 'Randar II'
EDITOR = 'Compile'
ANIO = 1989
REPOSITORIO = 'https://github.com/antxiko/Randar2-disassembly'
SHA1 = 'bb6083643277d38c76eda5744cb93e3779306b14'
TAM = 70280
CODIGO = 17977
DATOS = 52303
RUTINAS = 1208
INSTRUCCIONES = 9416
COMENTARIOS = 4189


def densidad(idioma):
    """El porcentaje comentado, con la coma o el punto de cada idioma."""
    d = "%.1f" % (100.0 * COMENTARIOS / INSTRUCCIONES)
    return d.replace(".", ",") if idioma == "es" else d


PIE_LEGAL = {'es': '<em>Randar II</em> es un juego de Compile de 1989 para MSX. Todos los derechos sobre el juego siguen siendo de sus '
       'titulares. Este trabajo es de preservaci&oacute;n, estudio y documentaci&oacute;n, y la imagen del original no se '
       'distribuye.',
 'en': '<em>Randar II</em> is a 1989 Compile game for the MSX. All rights in the game remain with their holders. This is '
       'preservation, study and documentation work, and the image of the original is not distributed.'}

PORTADA = {'es': {'titulo': 'Randar II - desensamblado comentado',
        'claim': 'Un juego de rol en el que una bola azul pilota un robot por ocho planetas. Aqu&iacute; est&aacute;n <b>los '
                 'once mapas enteros, con todos los cofres</b>, <b>los sesenta enemigos en movimiento</b>, toda la historia '
                 'traducida y <b>la gu&iacute;a para acabarlo</b>, sacada del propio programa. Y lo que no se ve jugando: <b>un '
                 'cofre de 40.000 GOLD que se vuelve a llenar</b>, <b>un taller que te deja con dinero negativo</b> y <b>una '
                 'm&uacute;sica escondida que ning&uacute;n programa toca</b>.',
        'ficha': ['<b>Compile</b>', '<b>1989</b>', '<b>disquete</b>, en BASIC', '<b>MSX2</b>', 'Volcado <b>bb608364...</b>'],
        'aviso': '<b>Aqu&iacute; no hay capturas de otro emulador.</b> Cada imagen sale de <b>leer el disquete</b> o de '
                 '<b>ejecutarlo</b> en un emulador nuestro. A casi todas las escenas se llega con una partida preparada; donde '
                 'adem&aacute;s hemos tocado algo, est&aacute; dicho.'},
 'en': {'titulo': 'Randar II - commented disassembly',
        'claim': 'A role-playing game in which a blue ball pilots a robot across eight planets. Here are <b>the eleven maps, '
                 'whole, with every chest</b>, <b>all sixty enemies moving</b>, the whole story translated and <b>a '
                 'walkthrough</b> taken from the program itself. And what you do not see by playing: <b>a 40,000 GOLD chest that '
                 'fills up again</b>, <b>a workshop that leaves you with negative money</b> and <b>a hidden tune no program ever '
                 'plays</b>.',
        'ficha': ['<b>Compile</b>', '<b>1989</b>', '<b>disk</b>, in BASIC', '<b>MSX2</b>', 'Dump <b>bb608364...</b>'],
        'aviso': '<b>There are no screenshots from another emulator here.</b> Every picture comes from <b>reading the disk</b> '
                 'or <b>running it</b> on an emulator of ours. Almost every scene is reached with a prepared saved game; where '
                 'we changed anything else, it says so.'}}

PAGINAS = [[('THE-GAME.html',
   'EL-JUEGO.html',
   'The game',
   'El juego',
   'what it is, the controls, the screen and how you grow stronger',
   'qu&eacute; es, los mandos, la pantalla y c&oacute;mo te haces m&aacute;s fuerte'),
  ('THE-WALKTHROUGH.html',
   'LA-GUIA.html',
   'The walkthrough',
   'La gu&iacute;a',
   'from the first planet to the last boss, step by step',
   'del primer planeta al &uacute;ltimo jefe, paso a paso'),
  ('THE-MAPS.html',
   'LOS-MAPAS.html',
   'The maps',
   'Los mapas',
   'space, five lands and six caves, with every chest and stairway',
   'el espacio, cinco campos y seis cuevas, con cada cofre y cada escalera'),
  ('THE-ENEMIES.html',
   'LOS-ENEMIGOS.html',
   'The enemies',
   'Los enemigos',
   'all sixty, moving, with their numbers',
   'los sesenta, en movimiento y con sus n&uacute;meros'),
  ('THE-PARTS.html',
   'LAS-PIEZAS.html',
   'The parts',
   'Las piezas',
   'every weapon, armour, shield and engine: what it does, what it costs and where it is',
   'cada arma, armadura, escudo y motor: qu&eacute; hace, qu&eacute; cuesta y d&oacute;nde est&aacute;'),
  ('THE-STORY.html',
   'LA-HISTORIA.html',
   'The story',
   'La historia',
   'scene by scene, translated, up to the credits',
   'escena a escena, traducida, hasta los cr&eacute;ditos'),
  ('THE-SOUND.html',
   'EL-SONIDO.html',
   'The sound',
   'El sonido',
   'every tune and effect, on both chips',
   'todas las m&uacute;sicas y los ruidos, por los dos chips'),
  ('THE-TEXTS.html',
   'LOS-TEXTOS.html',
   'The texts',
   'Los textos',
   'all 403, in Japanese and translated',
   'los 403, en japon&eacute;s y traducidos')],
 [('SECRETS-AND-BUGS.html',
   'SECRETOS-Y-FALLOS.html',
   'Secrets and bugs',
   'Secretos y fallos',
   'easy money, the hidden tune and what the authors got wrong',
   'dinero f&aacute;cil, la m&uacute;sica escondida y en qu&eacute; se equivocaron')],
 [('THE-DISK.html',
   'EL-DISQUETE.html',
   'The disk',
   'El disquete',
   'who made it, and the modified copy that is going around',
   'qui&eacute;n lo hizo, y la copia retocada que circula'),
  ('UNDER-THE-HOOD.html',
   'POR-DENTRO.html',
   'Under the hood',
   'Por dentro',
   'rebuilding the disk, how twenty-eight programs pass the game along, and the figures',
   'rehacer el disquete, c&oacute;mo se pasan la partida veintiocho programas, y las cifras')]]

VIEJAS = {}

LOGOTIPO = 'logotipo.png'
