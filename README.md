# TP 2 - Paradigma Lógico

## Prolog

[SWI-Prolog](https://www.swi-prolog.org/)

[Learn Prolog Now](https://lpn.swi-prolog.org/lpnpage.php?pageid=online)

## Ejercicio 1: Pertenencia

Definir `pertenece(X, L)`, verdadero si X es un elemento de la lista L.

- `pertenece(b, [a,b,c])` -> true
- `pertenece(a, [a,b,c])` -> true
- `pertenece(d, [a,b,c])` -> false
- `pertenece(X, [a,b,c])` -> X = a (primera solucion, con mas por backtracking)

## Ejercicio 2: Longitud

Definir `longitud(L, N)`, verdadero si N es la cantidad de elementos de L.

- `longitud([a,b,c], 3)` -> true
- `longitud([], 0)` -> true
- `longitud([a,b,c], 4)` -> false
- `longitud([a,b,c], N)` -> N = 3

## Ejercicio 3: Concatenacion

Definir `concatena(L1, L2, L3)`, verdadero si L3 es la concatenacion de L1 y L2.

- `concatena([1,2],[3,4],[1,2,3,4])` -> true
- `concatena([],[a,b],[a,b])` -> true
- `concatena([1,2],[3,4],[1,2,3])` -> false
- `concatena([1,2],[3,4],L3)` -> L3 = [1,2,3,4]

## Ejercicio 4: Division en un punto dado

Definir `divide(N, Lista, Prefijo, Sufijo)`, verdadero si Prefijo tiene los primeros N elementos de Lista y Sufijo el resto.

- `divide(2, [a,b,c,d], [a,b], [c,d])` -> true
- `divide(0, [a,b,c], [], [a,b,c])` -> true
- `divide(2, [a,b,c,d], [a,b], [c])` -> false
- `divide(2, [a,b,c,d], P, S)` -> P = [a,b], S = [c,d]

## Ejercicio 5: Todas las divisiones posibles

Definir `division(Lista, Prefijo, Sufijo)`, que genere por backtracking todas las formas de partir Lista en Prefijo y Sufijo, usando `concatena/3`.

- `division([a,b,c], [a], [b,c])` -> true
- `division([a,b,c], [], [a,b,c])` -> true
- `division([a,b,c], [a,b], [a])` -> false
- `division([a,b,c], P, S)` -> P = [], S = [a,b,c] (primera solucion, con mas por backtracking)

## Ejercicio 6: Rotacion

Definir `rotacion(L1, L2)`, verdadero si L2 es una rotacion de L1, usando `division/3` y `concatena/3`.

- `rotacion([1,2,3],[2,3,1])` -> true
- `rotacion([a,b,c,d],[c,d,a,b])` -> true
- `rotacion([a,b,c,d],[d,c,b,d])` -> false
- `rotacion([1,2,3], L2)` -> L2 = [1,2,3] (primera solucion, con mas por backtracking)

## Segunda parte: propiedades de las relaciones (relaciones de familia)

Base de hechos:

```prolog
progenitor(juan, maria).
progenitor(juan, pedro).
progenitor(maria, ana).
progenitor(maria, luis).
progenitor(pedro, sofia).
```

## Ejercicio 7: Hijo

Definir `hijo(X, Y)`, verdadero si X es hijo de Y (inversa de `progenitor`).

- `hijo(maria, juan)` -> true
- `hijo(ana, maria)` -> true
- `hijo(juan, maria)` -> false
- `hijo(X, juan)` -> X = maria (con mas por backtracking)

Estudiar: es reflexiva, simetrica o transitiva.

## Ejercicio 8: Ancestro

Definir `ancestro(X, Y)`, verdadero si X es ancestro de Y (progenitor directo o indirecto), usando recursion sobre `progenitor/2`.

- `ancestro(juan, ana)` -> true
- `ancestro(juan, sofia)` -> true
- `ancestro(ana, juan)` -> false
- `ancestro(juan, X)` -> X = maria (con mas por backtracking)

Estudiar: es transitiva, reflexiva o simetrica.

## Ejercicio 9: Hermano

Definir `hermano(X, Y)`, verdadero si X e Y comparten al menos un progenitor y X es distinto de Y.

- `hermano(ana, luis)` -> true
- `hermano(maria, pedro)` -> true
- `hermano(ana, sofia)` -> false
- `hermano(ana, X)` -> X = luis (con mas por backtracking)

Estudiar: es simetrica, reflexiva o transitiva. Buscar un caso (con hechos adicionales de medios hermanos) donde falle la transitividad aunque se mantenga la simetria.

## Ejercicio 10: Pariente (relacion de equivalencia)

Definir `pariente(X, Y)`, verdadero si X e Y tienen un ancestro comun (incluyendo el caso X = Y), de forma que resulte reflexiva, simetrica y transitiva.

- `pariente(ana, luis)` -> true
- `pariente(ana, ana)` -> true
- `pariente(ana, juan)` -> true
- `pariente(ana, X)` con X sin relacion alguna en la base -> false

Estudiar: verificar explicitamente las tres propiedades y discutir por que esta es una relacion de equivalencia mientras que `ancestro/2` no lo es.

## Ejercicio 11: El heredero

Base de hechos, inspirada en una monarquia ficticia de la cultura popular:

```prolog
progenitor(aerys, rhaegar).
progenitor(aerys, viserys).
progenitor(aerys, daenerys).
progenitor(rhaegar, jon).
progenitor(rhaegar, rhaenys).
progenitor(viserys, maegor).

rey(aerys).

muerto(aerys).
muerto(rhaegar).
muerto(viserys).
muerto(daenerys).

vivo(jon).
vivo(rhaenys).
vivo(maegor).
```

Se busca determinar quien hereda el trono de un rey ya fallecido. Para eso hace falta definir que tan "cercano" es un parentesco.

Definir `grado(X, Y, N)`, verdadero si N es la distancia minima entre X e Y, contando los saltos de `progenitor/2` necesarios desde X y desde Y hasta un ancestro comun (0 si X = Y).

- `grado(aerys, daenerys, 1)` -> true
- `grado(aerys, jon, 2)` -> true
- `grado(jon, rhaenys, 2)` -> true

Definir `heredero(Rey, H)`, verdadero si H esta vivo, es distinto de Rey, y no existe otro pariente vivo con un grado de parentesco menor respecto a Rey.

- `heredero(aerys, jon)` -> true
- `heredero(aerys, viserys)` -> false (esta muerto)
- `heredero(aerys, aerys)` -> false (es el mismo rey)
- `heredero(aerys, H)` -> H = jon (con mas soluciones por backtracking: H = rhaenys, H = maegor)

Notar que en este caso `heredero/2` tiene varias soluciones validas: jon, rhaenys y maegor estan todos al mismo grado de parentesco (2) respecto de aerys, ya que daenerys, el pariente mas cercano en vida, murio. Discutir que criterio de desempate se podria agregar (por ejemplo, orden de nacimiento) si se quisiera una unica solucion.

## Ejercicio 12: Matrimonio
 
Agregar hechos `matrimonio(X, Y)` a la base de datos. Por ejemplo, en `siete_reinos.pl`:
 
```prolog
matrimonio(aerys, rhaella).
matrimonio(tywin_lannister, joanna_lannister).
matrimonio(ned, catelyn).
matrimonio(robert, cersei).
```
 
Notar que no hay hecho `matrimonio(jaime, cersei)` (son amantes, no esposos) ni `matrimonio(rhaegar, lyanna)` (Jon no nace de un matrimonio reconocido). Esto es intencional para el ejercicio siguiente.
 
Definir `casado(X, Y)`, verdadero si X e Y estan casados, contemplando que `matrimonio/2` puede estar declarado en un solo sentido.
 
- `casado(aerys, rhaella)` -> true
- `casado(rhaella, aerys)` -> true (aunque el hecho este solo en un sentido)
- `casado(jaime, cersei)` -> false
- `casado(X, catelyn)` -> X = ned (con mas por backtracking)

## Ejercicio 13: Legitimo y bastardo
 
Definir `legitimo(X)`, verdadero si X tiene dos progenitores distintos que estan casados entre si.
 
Definir `bastardo(X)`, verdadero si X tiene progenitores registrados pero no cumple `legitimo/1`.
 
- `legitimo(robb)` -> true (ned y catelyn estan casados)
- `legitimo(tyrion)` -> true (tywin y joanna estan casados)
- `legitimo(jon)` -> false
- `bastardo(jon)` -> true
- `bastardo(joffrey)` -> true (su padre biologico es jaime, quien no esta casado con cersei, aunque publicamente pase por hijo legitimo de robert)
- `bastardo(daenerys)` -> false
El caso de joffrey es el punto interesante: usando la genealogia oficial (robert) pareceria legitimo, pero con la genealogia real (jaime) resulta bastardo. Buen disparador para discutir que progenitor usa el predicado y por que.
 
 ## Entrega

 Para la entrega deberán subirse un archivo principal con todas las reglas definidas, las bases de datos modificadas y la lista de ejemplos a probar con el resultado esperado.

