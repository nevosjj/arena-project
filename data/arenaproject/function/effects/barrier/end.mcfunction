#######################################################
## Chiamata da arenaproject:effects/barrier/tick ||  ##
## arenaproject:effects/barrier/absorb ||            ##
## arenaproject:match/round/pause ||                 ##
## arenaproject:match/clean/skill_state              ##
## Esecutore: il giocatore                           ##
## Non aggiorna l'actionbar: skill_state gira anche  ##
## a partita finita                                  ##
#######################################################

scoreboard players reset @s ap.stat.barrier
scoreboard players reset @s ap.effect.barrier

# Suono
execute at @s run playsound minecraft:block.ice_crystal.break player @a ~ ~ ~ 2 0.8

