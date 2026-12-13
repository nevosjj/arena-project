#############################################
## La funzione imposta l'ambiente per celebrare la vittoria di un giocatore
## Crea un stopwatch per ritardare il ritorno in lobby
##############################################

# Identificazione vincitore
## NON FUNZIONA BENE, SOLO 1V1

# Ferma l'overtime
function arenaproject:match/events/overtime/stop

# Ferma i potenziamenti (e i berserk attivi)
function arenaproject:match/events/powerup/logic/clean

# Creazione stopwatch
stopwatch create arenaproject:match/win_break

# Feedback audio
execute as @a at @s run playsound ui.toast.challenge_complete voice @s ~ ~ ~ 1 0.9

# Feedback testo
title @a times 10 80 10
execute as @a[tag=in_game] unless score @s ap.death matches 1.. run tag @s add game.winner
title @a title [{"text":"II ","obfuscated":true},{"selector":"@a[tag=game.winner]","color":"gold","bold":true,"obfuscated":false},{"text":" II","obfuscated":true}]
title @a subtitle [{"text":"ha vinto la partita!","color":"dark_gray"}]
title @a actionbar [{"text":"la partita è vinta da ","color":"gray","bold":false},{"selector":"@a[tag=game.winner,limit=1]","color":"gold","bold":true},{"text":"!","color":"gray","bold":false}]
tellraw @a [{"text":"VINCITORE","bold":true,"color":"dark_gray"},{"text":" >> ","color":"gray","bold":false}, \
    {"selector":"@a[tag=game.winner]","color":"gold","bold":false},\
    {"text":"!","color":"gray","bold":false}]

## REGISTRAZIONE PARTITA
# Fine dell'ultimo round
function arenaproject:recording/rounds/end
# Salvataggio
function arenaproject:recording/actions/start_recording

# Pacchetto di risultato per la lobby (prima del cleanup, che toglie game.winner)
function arenaproject:lobby/result

# Pulizia
execute as @a[tag=in_game] run function arenaproject:match/end/cleanup
# Score di Arena: dopo vincitore, registrazione e cleanup di tutti
function arenaproject:match/end/reset_scores