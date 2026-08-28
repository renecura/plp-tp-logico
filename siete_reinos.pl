% Base de datos: Los Siete Reinos (inspirada en Game of Thrones / Cancion de Hielo y Fuego)
% Mezcla libremente elementos de libros y serie, y simplifica varias ramas.
% Cada persona puede tener dos progenitores. Hay dos fuentes de riqueza/complejidad:
%   1. Incesto: los Targaryen y los Lannister (gemelos) tienen hijos entre hermanos.
%   2. Paternidad oculta: los hijos de Cersei figuran con DOS padres posibles,
%      el oficial (Robert) y el biologico y secreto (Jaime, su hermano gemelo).
% Esto plantea una pregunta interesante para ancestro/2 y heredero/2:
% la linea de sucesion "oficial" no coincide con la linea de sangre real.

% --- Casa Targaryen (incesto entre hermanos) ---
progenitor(aerys, rhaegar).
progenitor(rhaella, rhaegar).
progenitor(aerys, viserys).
progenitor(rhaella, viserys).
progenitor(aerys, daenerys).
progenitor(rhaella, daenerys).

% Rhaegar (Targaryen) + Lyanna (Stark) -> Jon, parentesco oculto hasta su muerte.
progenitor(rhaegar, jon).
progenitor(lyanna, jon).

% --- Casa Stark ---
progenitor(rickard_stark, ned).
progenitor(rickard_stark, lyanna).

progenitor(hoster_tully, catelyn).

progenitor(ned, robb).
progenitor(catelyn, robb).
progenitor(ned, sansa).
progenitor(catelyn, sansa).
progenitor(ned, arya).
progenitor(catelyn, arya).
progenitor(ned, bran).
progenitor(catelyn, bran).

% --- Casa Lannister (Cersei y Jaime son gemelos) ---
progenitor(tywin_lannister, cersei).
progenitor(joanna_lannister, cersei).
progenitor(tywin_lannister, jaime).
progenitor(joanna_lannister, jaime).
progenitor(tywin_lannister, tyrion).
progenitor(joanna_lannister, tyrion).

% --- Casa Baratheon ---
progenitor(steffon_baratheon, robert).

% Hijos de Cersei: padre oficial (Robert) y padre biologico oculto (Jaime, incesto).
progenitor(robert, joffrey).
progenitor(cersei, joffrey).
progenitor(jaime, joffrey).

progenitor(robert, myrcella).
progenitor(cersei, myrcella).
progenitor(jaime, myrcella).

progenitor(robert, tommen).
progenitor(cersei, tommen).
progenitor(jaime, tommen).

rey(aerys).

muerto(aerys).
muerto(rhaella).
muerto(rhaegar).
muerto(viserys).
muerto(lyanna).
muerto(rickard_stark).
muerto(ned).
muerto(hoster_tully).
muerto(catelyn).
muerto(robb).
muerto(tywin_lannister).
muerto(joanna_lannister).
muerto(steffon_baratheon).
muerto(robert).
muerto(joffrey).
muerto(myrcella).
muerto(tommen).

vivo(daenerys).
vivo(jon).
vivo(sansa).
vivo(arya).
vivo(bran).
vivo(cersei).
vivo(jaime).
vivo(tyrion).
