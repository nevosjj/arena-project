#############################################################
## Chiamata da arenaproject:tick/skills                    ##
## Esecutore e posizione: il giocatore con Favore Stellare ##
## Scala la durata; a 0, o alla morte, finisce             ##
#############################################################

execute if entity @s[tag=round.dead] run return run function arenaproject:skills/list/support/stellar_favor/end

scoreboard players remove @s ap.duration.support 1
execute if score @s ap.duration.support matches ..0 run return run function arenaproject:skills/list/support/stellar_favor/end

# Ciondolio, ogni secondo
execute if predicate arenaproject:skills/stellar_favor/second run function arenaproject:skills/list/support/stellar_favor/jingle
