#############################################################
## Chiamata da arenaproject:tick/main (anello attivo)      ##
## Macro: arenaproject:match_data mode                     ##
## (ringDamageTicks)                                       ##
## Danno Anello a chi è fuori dall'anello, ogni            ##
## ringDamageTicks tick (il ritmo lo dà l'età              ##
## del giocatore: periodic_tick). Finché l'anello è aperto ##
## si ferma a 1 HP, chiuso (0x0) diventa letale            ##
#############################################################

$execute unless data storage arenaproject:game_memory ring{closed:1b} as @a[tag=overtime.outside] if score @s ap.stat.current_health matches 2.. if predicate {"type":"minecraft:entity_properties","entity":"this","predicate":{"minecraft:periodic_tick":$(ringDamageTicks)}} at @s run function arenaproject:match/overtime/ring/damage
$execute if data storage arenaproject:game_memory ring{closed:1b} as @a[tag=overtime.outside] if score @s ap.stat.current_health matches 1.. if predicate {"type":"minecraft:entity_properties","entity":"this","predicate":{"minecraft:periodic_tick":$(ringDamageTicks)}} at @s run function arenaproject:match/overtime/ring/damage
