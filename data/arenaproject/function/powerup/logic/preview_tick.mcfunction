#############################################################
## Chiamata da arenaproject:tick/main                      ##
## Esecutore e posizione: il marker in anteprima           ##
## Cerchi del colore del tipo e melodia dell'annuncio      ##
## (ap.powerup.melody conta i tick dall'annuncio, l'ultima ##
## nota è al 13)                                           ##
#############################################################

# Melodia dell'annuncio
scoreboard players add @s ap.powerup.melody 1
execute if score @s ap.powerup.melody matches ..13 run function arenaproject:powerup/logic/melody

# Cerchi
function arenaproject:powerup/ring/tick
