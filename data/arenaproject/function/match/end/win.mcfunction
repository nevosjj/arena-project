#########################################################
## Chiamata da arenaproject:match/round/check_life ||  ##
## arenaproject:lobby/leave/forfeit                    ##
## Vittoria della squadra con round.winner (messo da   ##
## arenaproject:match/round/team_check o dal forfeit): ##
## game.winner a tutti i suoi membri, anche ai morti.  ##
## Squadra vincente in arenaproject:lobby match.winner ##
## (pacchetto di risultato). Crea uno stopwatch per    ##
## ritardare il ritorno in lobby                       ##
#########################################################

# Vincitori: la squadra che ha vinto l'ultimo round
tag @a[tag=in_game,tag=round.winner] add game.winner
execute if data storage arenaproject:lobby match as @a[tag=game.winner,limit=1] store result storage arenaproject:lobby match.winner int 1 run scoreboard players get @s ap.teamID

# Ferma l'overtime
function arenaproject:match/overtime/stop

# Cielo: lampo e oro, se non è già partito con l'ultimo colpo
function arenaproject:sky/victory

# Ferma i potenziamenti (e i berserk attivi)
function arenaproject:powerup/logic/clean

# Creazione stopwatch
stopwatch create arenaproject:match/win_break

# Feedback audio
execute as @a[predicate=arenaproject:in_arena] at @s run playsound ui.toast.challenge_complete voice @s ~ ~ ~ 1 0.9

# Feedback testo
title @a[predicate=arenaproject:in_arena] times 10 40 10
title @a[predicate=arenaproject:in_arena] title [{"text":"II ","obfuscated":true},{"selector":"@a[tag=game.winner]","color":"gold","bold":true,"obfuscated":false},{"text":" II","obfuscated":true}]
title @a[predicate=arenaproject:in_arena] actionbar [{"text":"la partita è vinta da ","color":"gray","bold":false},{"selector":"@a[tag=game.winner]","color":"gold","bold":true},{"text":"!","color":"gray","bold":false}]
# Più vincitori (2v2): verbo al plurale
execute store result score #winners ap.temp if entity @a[tag=game.winner]
execute if score #winners ap.temp matches ..1 run title @a[predicate=arenaproject:in_arena] subtitle [{"text":"ha vinto la partita!","color":"dark_gray"}]
execute if score #winners ap.temp matches 2.. run title @a[predicate=arenaproject:in_arena] subtitle [{"text":"hanno vinto la partita!","color":"dark_gray"}]
execute if score #winners ap.temp matches ..1 run tellraw @a[predicate=arenaproject:in_arena] [{"text":"ᴠɪɴᴄɪᴛᴏʀᴇ","color":"gold","bold":true},{"text":" > ","color":"dark_gray","bold":false}, \
    {"selector":"@a[tag=game.winner]","color":"white","bold":false},\
    {"text":" ha vinto la partita!","color":"gray","bold":false}]
execute if score #winners ap.temp matches 2.. run tellraw @a[predicate=arenaproject:in_arena] [{"text":"ᴠɪɴᴄɪᴛᴏʀɪ","color":"gold","bold":true},{"text":" > ","color":"dark_gray","bold":false}, \
    {"selector":"@a[tag=game.winner]","color":"white","bold":false},\
    {"text":" hanno vinto la partita!","color":"gray","bold":false}]
scoreboard players reset #winners ap.temp

## STAND DELLA VITTORIA (arenaproject:match/stand/start, dopo 3s di win_break)
# Tag che il cleanup non toglie: chi giocava (ap.finalist) e chi ha vinto (ap.champion, fuochi durante l'annuncio)
tag @a[tag=in_game] add ap.finalist
tag @a[tag=game.winner] add ap.champion
# Nomi dei vincitori per i mannequin
execute as @a[tag=game.winner] run function arenaproject:match/stand/winner_name
# Fuochi dell'ultimo round attorno ai vincitori (arenaproject:tick/stopwatches): le esplosioni non tolgono vite
effect give @a[tag=ap.champion] resistance 4 4 true

## REGISTRAZIONE PARTITA
# Fine dell'ultimo round
function arenaproject:recording/rounds/end
# Salvataggio
function arenaproject:recording/actions/start_recording

# Pacchetto di risultato per la lobby (prima del cleanup, che toglie game.winner)
function arenaproject:lobby/result

# Pulizia (giocatori e tutto il resto, una volta sola)
function arenaproject:match/end/cleanup
# Score di Arena: dopo vincitore, registrazione e cleanup
function arenaproject:match/end/reset_scores