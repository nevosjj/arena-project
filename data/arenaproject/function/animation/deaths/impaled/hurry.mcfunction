###############################################
## Chiamata da animation/deaths/impaled/tick ##
## Esecutore: il marker, a partita finita    ##
## Salta a quando la stalagmite rientra      ##
###############################################

scoreboard players set @s ap.animation 120
data modify entity @s data.t set value 120
tag @s remove death.imp_hurry
