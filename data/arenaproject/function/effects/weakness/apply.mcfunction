#####################################################################################
## Chiamata da arenaproject:skills/list/ultimate/phoenix_egg/rebirth, o da comando ##
## Esecutore: il giocatore indebolito                                              ##
## Macro: power (percentuale, 0-100), duration (tick)                              ##
## Debolezza: riduce i danni inflitti (arenaproject:effects/weakness/reduce).      ##
## Ogni applicazione è una voce {power, end} in game_memory players[].weakness,    ##
## con la sua scadenza: le percentuali si sommano, anche oltre 100 (il limite      ##
## del 99% è solo nella formula, arenaproject:health/damage/weakness)              ##
## Punteggi:                                                                       ##
## ap.effect.weakness      -> somma delle percentuali attive                       ##
## ap.effect.weakened      -> tick rimasti alla voce che dura di più               ##
## ap.effect.weakness_next -> tick alla prossima scadenza                          ##
#####################################################################################

# Favore Stellare: una stella annulla l'effetto
execute if entity @s[tag=stellar_favor.active] run return run function arenaproject:skills/list/support/stellar_favor/absorb

$data modify storage arenaproject:game_memory weakness.new set value {power:$(power),duration:$(duration)}
execute store result storage arenaproject:game_memory weakness.now int 1 run time query gametime
data modify storage arenaproject:game_memory weakness.new.end set compute default integer arenaproject:effects/weakness/end

execute store result storage arenaproject:game_memory weakness.ID int 1 run scoreboard players get @s ap.ID
function arenaproject:effects/weakness/add with storage arenaproject:game_memory weakness
function arenaproject:effects/weakness/refresh
