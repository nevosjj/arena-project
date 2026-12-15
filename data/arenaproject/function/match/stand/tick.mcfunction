##########################################################
## Chiamata da arenaproject:tick/stopwatches            ##
## (stopwatch arenaproject:match/stand)                 ##
## Mannequin che ruotano e ogni 5 tick colpiscono       ##
## l'aria; fuochi d'artificio attorno allo stand        ##
##########################################################

# Rotazione (un giro ogni 3 secondi)
execute as @e[type=mannequin,tag=ap.stand.winner] at @s run tp @s ~ ~ ~ ~6 ~

# Colpo nell'aria ogni 5 tick (in un file a parte: se /swing non va, non si ferma il resto)
execute as @e[type=mannequin,tag=ap.stand.winner] if predicate {"type":"minecraft:entity_properties","entity":"this","predicate":{"minecraft:periodic_tick":5}} run function arenaproject:match/stand/swing

# Fuochi: uno ogni 8 tick (il ritmo lo dà il primo mannequin: periodic_tick vuole un'entità)
execute as @e[type=mannequin,tag=ap.stand.winner,limit=1] if predicate {"type":"minecraft:entity_properties","entity":"this","predicate":{"minecraft:periodic_tick":8}} positioned 114.5 8 24.5 run function arenaproject:match/fireworks/burst
