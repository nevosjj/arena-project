##########################################################
## Chiamata da arenaproject:tick/main (anello attivo)   ##
## Macro: arenaproject:match_data/1v1 list.1v1          ##
## (overtimePoisonTicks)                                ##
## Veleno a chi è fuori dall'anello con almeno 2 HP,    ##
## ogni overtimePoisonTicks tick (il ritmo lo dà l'età  ##
## del giocatore: periodic_tick)                        ##
##########################################################

$execute as @a[tag=overtime.outside] if score @s ap.stat.current_health matches 2.. if predicate {"type":"minecraft:entity_properties","entity":"this","predicate":{"minecraft:periodic_tick":$(overtimePoisonTicks)}} at @s run function arenaproject:match/overtime/poison
