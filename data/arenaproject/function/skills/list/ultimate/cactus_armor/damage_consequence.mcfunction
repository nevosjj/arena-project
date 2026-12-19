##################################################################
## Chiamata da                                                  ##
## arenaproject:skills/auxiliary/targeting/apply_damage         ##
## Esecutore e posizione: il bersaglio (giocatore o evocazione) ##
##################################################################

playsound enchant.thorns.hit player @a ~ ~ ~ 2 1
particle block{block_state:"minecraft:cactus"} ~ ~1 ~ 0.3 0.4 0.3 0 20 force
particle crit ~ ~1 ~ 0.3 0.4 0.3 0.2 12 force
