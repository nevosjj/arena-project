#########################################################################
## Chiamata da arenaproject:match/events/powerup/logic/melody (tick 8) ##
## Esecutore: il marker in anteprima                                   ##
## Suono della Cura: chiude la melodia dell'annuncio,                  ##
## sentito da tutti                                                    ##
#########################################################################

execute as @a at @s run playsound entity.wandering_trader.drink_milk voice @s ~ ~ ~ 1 1
