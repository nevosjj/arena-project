#################################################################
## Chiamata da arenaproject:match/overtime/ring/damage         ##
## Esecutore e posizione: un giocatore portato a 0 di vita     ##
## dall'anello chiuso. Stesso flusso di                        ##
## arenaproject:health/math/incoming_damage, ma senza uccisore ##
#################################################################

scoreboard players reset @s ap.killer

# Registrazione: morte senza uccisore (timestamps)
function arenaproject:recording/timestamps/kill

# Uovo di fenice: se ne ha uno rinasce (mette round.dead, e la morte qui sotto si salta)
function arenaproject:skills/list/ultimate/phoenix_egg/check_death
execute if entity @s[tag=!round.dead] run function arenaproject:health/deaths/health
