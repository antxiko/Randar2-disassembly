# Secretos y fallos

Todo lo de esta página está ejecutado en nuestro emulador, salvo donde se dice.

## 40.000 GOLD, las veces que quieras

El mapa se vuelve a cargar cada vez que entras, y con él **los cofres llenos otra vez**. El de Nantoka lleva 40.000 GOLD: ábrelo, entra en el pueblo, sal y ábrelo de nuevo. Lo hemos hecho dos veces seguidas: 40.000 y 80.000.

En el [mapa de Nantoka](LOS-MAPAS.html) es el número 2. Para llegar a ese planeta hace falta el rango Excellent. Antes, los mejores son los de los campos de Shizukani y de Jin, con 200.

## Dinero negativo

El taller de Nantoka cobra 20 GOLD por cada 1 % de daño, pero **solo mira si llevas la mitad**. Si te falta, repara igual y te deja en números rojos: con 1.500 GOLD y 99 % de daño nos quedamos en **-480**.

![dinero negativo](../imagenes/taller_nantoka.gif)

## En tierra no se falla

Cada rango tiene un tanto por ciento de fallar el tiro, pero esos números solo se escriben en los programas del espacio. En los campos y en las cuevas valen cero: **no se falla nunca**, seas quien seas.

De 60 disparos con el rango más bajo, en el campo fallamos 0 y en el espacio, 24.

## Dead Randar no necesita la Sadameja

Contra el último jefe solo sirve la opción オプション. Se supone que es la Sadameja o el amuleto, pero el programa **no mira si los llevas**: sin Sadameja, sin amuleto y sin un solo repuesto, la luz sale igual y se gana.

Y si intentas huir:

![huir](../imagenes/huir_del_jefe.gif)

*«¡Huir ahora sería de locos!»* En la nave pirata riñen más: *«¿Y tú te llamas policía del espacio?»*

![huir de los piratas](../imagenes/pirata.gif)

## Escribe en kana

Al poner el nombre, una letra latina se lleva una bronca: **かなでうてって いったでしょ!**, «¡Que lo escribas en kana, te he dicho!».

![el nombre](../imagenes/nombre.gif)

*El teclado, puesto en letras latinas desde la memoria.*

## La barrera, de malas

Si fallas la palabra, la barrera pierde la paciencia y hasta la voz de máquina: «¡Márchese! ¡Que se marche!».

![la barrera](../imagenes/barrera_mal.gif)

## El botón que no va

En los pueblos, después de cada frase hay una espera que se corta con la barra. **Con el botón del mando no**, porque está mal escrito: pone `STIRG(1)` en vez de `STRIG(1)`. El BASIC no se queja: cree que es una lista de números, y como está vacía, vale cero. Hay que esperar los tres segundos o mover la palanca.

## El escudo que cambia de nombre

El Large Shield de Otto se apunta con el número del Square Shield. Protege bien, 150, pero al cargar la partida el marcador dirá *Square Shield*. *El número está comprobado; el rótulo, leído en el programa.*

## Rebajas

El Square Shield cuesta 1.000 GOLD en Shizukani y 1.800 en Otto, y es el mismo. El Thick Armor, al revés: 500 y 300.

## Lo que quedó de copiar programas

Los campos y las cuevas son el mismo programa, copiado y retocado. Por eso hay **tres saltos a líneas que no existen**, en Nantoka, en Uru y en la nave pirata. Si se llegase a uno, el juego se pararía con un error, pero en esos sitios nunca se da el caso. *Leído, no ejecutado.*

En el combate final también quedó, sin usar, la forma en que aparecen los enemigos de la nave pirata.
