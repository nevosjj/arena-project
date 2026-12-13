#################################################
## Chiamato da arenaproject:root/ticks/1second ##
## La funzione aumenta di 1 secondo la durata  ##
## della partita e aggiorna lo stato           ##
#################################################

# Aumento secondi
scoreboard players add #match ap.match.seconds 1

# Calcolo minuti
execute if score #match ap.match.seconds matches 60.. run function arenaproject:match/display/time/get

# Orologio del round (azzerato da arenaproject:recording/rounds/start all'apertura dei cancelli)
scoreboard players add #match ap.round.seconds 1
execute if score #match ap.round.seconds matches 60.. run scoreboard players add #match ap.round.minutes 1
execute if score #match ap.round.seconds matches 60.. run scoreboard players set #match ap.round.seconds 0

# Immissione dati
execute store result storage arenaproject:game_memory displayTime.minutes int 1.0 run scoreboard players get #match ap.match.minutes
execute store result storage arenaproject:game_memory displayTime.seconds int 1.0 run scoreboard players get #match ap.match.seconds

# Controllo del doppio zero (per renderlo più fancy)
execute if score #match ap.match.minutes matches ..9 run function arenaproject:match/display/time/fix_minutes with storage arenaproject:game_memory displayTime
execute if score #match ap.match.seconds matches ..9 run function arenaproject:match/display/time/fix_seconds with storage arenaproject:game_memory displayTime

# Aggiornamento
function arenaproject:match/display/time/update with storage arenaproject:game_memory displayTime

# Reset
data remove storage arenaproject:game_memory displayTime