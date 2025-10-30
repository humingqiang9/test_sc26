% Hechos sobre ciudades y países
pais(espana, madrid).
pais(francia, paris).
pais(italia, roma).
pais(alemania, berlin).
pais(reino_unido, londres).
pais(portugal, lisboa).
pais(holanda, amsterdam).
pais(suecia, estocolmo).

ciudad(madrid, espana, 3200000).
ciudad(paris, francia, 2200000).
ciudad(roma, italia, 2800000).
ciudad(berlin, alemania, 3700000).
ciudad(londres, reino_unido, 9000000).
ciudad(lisboa, portugal, 500000).
ciudad(amsterdam, holanda, 800000).
ciudad(estocolmo, suecia, 900000).

% Relaciones de frontera entre países
frontera(espana, francia).
frontera(espana, portugal).
frontera(francia, alemania).
frontera(alemania, holanda).
frontera(alemania, suecia).
frontera(italia, alemania).
frontera(reino_unido, alemania).  % a través del mar del norte