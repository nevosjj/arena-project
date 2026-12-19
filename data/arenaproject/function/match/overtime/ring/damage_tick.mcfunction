#############################################################
## Chiamata da arenaproject:tick/main (anello attivo)      ##
## Macro: arenaproject:match_data mode                     ##
## (ringDamageTicks)                                       ##
## Danno Anello a chi è fuori dall'anello con almeno 2 HP, ##
## ogni ringDamageTicks tick (il ritmo lo dà l'età         ##
## del giocatore: periodic_tick)                           ##
#############################################################

$execute as @a[tag=overtime.outside] if score @s ap.stat.current_health matches 2.. if predicate {"type":"minecraft:entity_properties","entity":"this","predicate":{"minecraft:periodic_tick":$(ringDamageTicks)}} at @s run function arenaproject:match/overtime/ring/damage
