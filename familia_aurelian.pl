% Base de datos: Casa Aurelian (reino ficticio)
% A diferencia de las bases anteriores, aqui cada persona puede tener DOS
% progenitores. Hay matrimonios entre hermanos y entre primos, por lo que
% el arbol genealogico es en realidad un grafo (DAG): un mismo ancestro
% puede alcanzarse por mas de un camino. Esto complica el calculo de
% grado/3, que debe encontrar la distancia MINIMA entre todos los caminos
% posibles, en lugar de asumir un unico camino como en familia_ashford.pl.

% Generacion 0: fundadores
% Generacion 1: cassia y tarquin, hijos de magnus y livia, son hermanos.
progenitor(magnus, cassia).
progenitor(livia, cassia).
progenitor(magnus, tarquin).
progenitor(livia, tarquin).

% Generacion 2: cassia y tarquin se casan entre si (incesto de hermanos).
% nero y drusilla son, a la vez, hermanos e hijos de un matrimonio entre hermanos.
progenitor(cassia, nero).
progenitor(tarquin, nero).
progenitor(cassia, drusilla).
progenitor(tarquin, drusilla).

% Generacion 3: nero y drusilla se casan con personas externas a la familia.
progenitor(nero, octavia).
progenitor(flavia, octavia).
progenitor(drusilla, cornelius).
progenitor(servius, cornelius).

% Generacion 4: octavia y cornelius son primos, pero doblemente emparentados
% (sus padres nero y drusilla ya eran hermanos completos). Se casan entre si.
progenitor(octavia, valeria).
progenitor(cornelius, valeria).

rey(magnus).

muerto(magnus).
muerto(livia).
muerto(cassia).
muerto(tarquin).

vivo(nero).
vivo(drusilla).
vivo(flavia).
vivo(servius).
vivo(octavia).
vivo(cornelius).
vivo(valeria).
