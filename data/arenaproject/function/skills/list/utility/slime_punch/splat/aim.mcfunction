##############################################################
## Chiamata da slime_punch/splat/start                      ##
## Esecutore: il marker. Raggio di 30 passi da 0.05 blocchi ##
##############################################################

scoreboard players set @s ap.temp2 30
return run function arenaproject:skills/list/utility/slime_punch/splat/ray
