############################################################################################
## Chiamata da arenaproject:effects/disarm/sword/spot || sword/probe_at, poi da sé stessa ##
## Esecutore: il giocatore disarmato (ap.temp = passi fatti)                              ##
## Posizione: il punto da cui scendere | Macro: max (passi)                               ##
## Scende di mezzo blocco alla volta e lascia il marker sulla faccia di                   ##
## sopra del primo blocco solido (lastre basse: a metà).                                  ##
## Restituisce 1 se lo trova                                                              ##
############################################################################################

$execute if score @s ap.temp matches $(max).. run return fail

execute if block ~ ~-0.05 ~ #minecraft:slabs[type=bottom] positioned ~ ~-0.05 ~ align y run return run execute positioned ~ ~0.5 ~ summon marker run tag @s add disarm.spot
execute if block ~ ~-0.05 ~ #minecraft:blocks_motion positioned ~ ~-0.05 ~ align y run return run execute positioned ~ ~1 ~ summon marker run tag @s add disarm.spot

scoreboard players add @s ap.temp 1
$execute positioned ~ ~-0.5 ~ run return run function arenaproject:effects/disarm/sword/ground {max:$(max)}
