##########################################################
## Chiamata da #nevlobby:load (nevlobby:load/load)      ##
## Caricamento di Arena, dentro quello della lobby:     ##
## messaggi come ramo dell'albero (├─┬ titolo, │ ├─     ##
## righe, │ └─ fine), titolo minuscolo senza grassetto ##
##########################################################

# Feedback
tellraw @a [{"text":" ├─┬ ","color":"dark_gray"},{"text":"[","color":"dark_gray"},{"text":"Arena Project","color":"red"},\
    {"text":"]","color":"dark_gray","bold":false},{"text":" Inizio del caricamento.","color":"gray"}]

# Gamerule del mondo: li imposta la lobby (nevlobby:load/gamerules)
function arenaproject:load/scores

# Chunk della mappa, nella dimensione della partita
function arenaproject:map/load

# Feedback finale
tellraw @a [{"text":" │ └─ ","color":"dark_gray"},{"text":"[","color":"dark_gray"},{"text":"Arena Project","color":"green"},\
    {"text":"]","color":"dark_gray","bold":false},{"text":" Caricamento concluso.","color":"gray"}]
