############################################################
## Chiamata da arenaproject:powerup/logic/melody (tick 8) ##
## Esecutore: il marker in anteprima                      ##
## Suono della Furia: chiude la melodia dell'annuncio,    ##
## sentito da tutti                                       ##
############################################################

execute as @a at @s run playsound entity.piglin_brute.angry voice @s ~ ~ ~ 1 1.5
