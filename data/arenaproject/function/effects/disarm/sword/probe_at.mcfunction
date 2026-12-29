###########################################################################
## Chiamata da arenaproject:effects/disarm/sword/probe                   ##
## Esecutore e posizione: il giocatore disarmato                         ##
## Macro: arenaproject:game_memory disarm_sword (dx, dz, hx, hz)         ##
## Buono se non c'è un muro in mezzo e il terreno è al massimo 4 blocchi ##
## più in basso: oltre un bordo non sarebbe raggiungibile                ##
###########################################################################

$execute unless block ~$(hx) ~0.6 ~$(hz) #arenaproject:skills/raycast run return fail
$execute unless block ~$(hx) ~1.6 ~$(hz) #arenaproject:skills/raycast run return fail
$execute unless block ~$(dx) ~0.6 ~$(dz) #arenaproject:skills/raycast run return fail
$execute unless block ~$(dx) ~1.6 ~$(dz) #arenaproject:skills/raycast run return fail

scoreboard players set @s ap.temp 0
$execute positioned ~$(dx) ~ ~$(dz) run return run function arenaproject:effects/disarm/sword/ground {max:8}
