#############################################################
## Chiamata da arenaproject:root/ticks/main                ##
## Esecutore e posizione: il marker in anteprima           ##
## Vortice cilindrico di fuochi d'artificio sul punto in   ##
## cui apparirà il potenziamento.                          ##
## Suona la melodia dell'annuncio (ap.powerup.melody conta ##
## i tick dall'annuncio, la melodia ne dura 8).            ##
#############################################################

# Melodia dell'annuncio
scoreboard players add @s ap.powerup.melody 1
execute if score @s ap.powerup.melody matches ..8 run function arenaproject:match/events/powerup/logic/melody with entity @s data

# Rotazione del vortice (il marker ha pitch 0, i ^ restano orizzontali)
tp @s ~ ~ ~ ~9 ~

# 2 filamenti verticali opposti (r = 1.4), 8 livelli fino a 4 blocchi
particle firework ^ ^0.5 ^1.4 0 0 0 0 1 force
particle firework ^ ^0.5 ^-1.4 0 0 0 0 1 force
particle firework ^ ^1 ^1.4 0 0 0 0 1 force
particle firework ^ ^1 ^-1.4 0 0 0 0 1 force
particle firework ^ ^1.5 ^1.4 0 0 0 0 1 force
particle firework ^ ^1.5 ^-1.4 0 0 0 0 1 force
particle firework ^ ^2 ^1.4 0 0 0 0 1 force
particle firework ^ ^2 ^-1.4 0 0 0 0 1 force
particle firework ^ ^2.5 ^1.4 0 0 0 0 1 force
particle firework ^ ^2.5 ^-1.4 0 0 0 0 1 force
particle firework ^ ^3 ^1.4 0 0 0 0 1 force
particle firework ^ ^3 ^-1.4 0 0 0 0 1 force
particle firework ^ ^3.5 ^1.4 0 0 0 0 1 force
particle firework ^ ^3.5 ^-1.4 0 0 0 0 1 force
particle firework ^ ^4 ^1.4 0 0 0 0 1 force
particle firework ^ ^4 ^-1.4 0 0 0 0 1 force
particle firework ^ ^4.5 ^1.4 0 0 0 0 1 force
particle firework ^ ^4.5 ^-1.4 0 0 0 0 1 force
particle firework ^ ^5 ^1.4 0 0 0 0 1 force
particle firework ^ ^5 ^-1.4 0 0 0 0 1 force