# El juego

*Randar II* (ランダーの冒険・2, *revenge of death*) es un juego de rol de Compile para MSX2, escrito casi entero en BASIC. Randar es una bola azul, policía del espacio, que pilota un robot por ocho planetas. Del suyo han desaparecido casi todas las mujeres, y entre ellas Josephine.

![el título](../imagenes/titulo.gif)

*El título, según se carga.*

## Qué se hace

Se va de planeta en planeta con el robot. En cada uno hay un pueblo, y en casi todos un campo y una cueva. Se pelea por turnos para ganar puntos, con los puntos se consigue dinero y rango, y con el dinero, mejores piezas para el robot.

![andar por el campo](../imagenes/campo.gif)

*Con los enemigos quitados, para que se vea andar.*

## La pantalla

| A la derecha | Qué es |
|---|---|
| RANK | tu rango: Normal, Middle, Upper o Excellent |
| DMG | el daño del robot. **Con el 100 % se acaba** |
| HIT | los puntos |
| GOLD | el dinero |
| seis renglones | arma, espada, armadura, escudo, motor y repuestos |
| ITEM | los objetos de la historia |

No hay vida ni experiencia: el robot empieza con 0 % de daño y va subiendo.

## Los mandos

| | Teclado | Mando de juego |
|---|---|---|
| andar y elegir | los cursores | la palanca |
| aceptar, y abrir el menú | la barra | el primer botón |
| dejarlo | RETURN | el segundo botón |

En el campo y en las cuevas el menú tiene dos cosas: **しらべる**, mirar donde estás, y **オプション**, gastar un repuesto. Los cofres se abren poniéndose encima y mirando.

## Las peleas

A cada paso, una vez de cada veinte sale un enemigo; al saltar en el espacio, una de cada cinco. Se elige entre arma, espada, repuesto y huir. Tú disparas y luego él.

![una pelea](../imagenes/enemigo_kai-i_1.gif)

En el espacio se falla según el rango: 30, 20, 10 o 0 %. [En tierra no se falla nunca](SECRETOS-Y-FALLOS.html).

Lo que quita un golpe es la fuerza del arma menos una parte al azar de la defensa del otro, entre diez. La **perforación** de algunas armas se resta de esa defensa.

## Los puntos

En la policía del espacio (スペースポリス) sirven para dos cosas:

- **Subir de rango.** Cuesta 1.000, 5.000 y 10.000 puntos.
- **Cobrarlos.** Si no te llega para subir, te los compra **todos**: a 1, 2, 5 o 10 GOLD cada uno, según el rango.

En Jin y en Nantoka hay una tienda que los compra a 8 GOLD.

## Los pueblos

En un pueblo no se anda: hay un menú.

![la tienda](../imagenes/tienda.gif)

- **Tienda**: las piezas. Ver [las piezas](LAS-PIEZAS.html).
- **Taller**: quita el daño. En Alcali y en Mikan es gratis.
- **Hotel**: guarda la partida, en el disquete.
- **Bar o plaza**: gente con la que hablar.
- **Puerto**: salir al espacio.

![el bar de Shizukani](../imagenes/bar.gif)

*El tercer cliente del bar de Shizukani. Hay que oírlo para que siga la historia.*

Al morir se vuelve a la última partida guardada.

![morir](../imagenes/muerte.gif)

*Con el robot ya al 99 % de daño.*
