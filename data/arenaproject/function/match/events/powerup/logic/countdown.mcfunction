#################################################################
## Chiamata da arenaproject:match/events/powerup/logic/preview ##
## Esecutore e posizione: il marker in anteprima               ##
## Macro: pitch (sale a ogni colpo)                            ##
## Un colpo del conto alla rovescia: suono sul                 ##
## posto (volume 2, si sente entro 32 blocchi),                ##
## scintille sulla zona.                                       ##
#################################################################

scoreboard players add @s ap.powerup.countdown 1

# Feedback (sorgente il marker, ascoltatori tutti i giocatori)
$playsound block.note_block.hat voice @a ~ ~ ~ 2 $(pitch)
particle electric_spark ~ ~0.5 ~ 0.6 0.3 0.6 0.1 20 force
