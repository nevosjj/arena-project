#####################################################################
## Chiamata da arenaproject:recording/rounds/end                   ##
## Esecutore: un giocatore in partita (score ap.temp e ap.temp2)   ##
## Danni e cure del round, di tutti i giocatori, anche di chi è    ##
## uscito: rounds[-1].recap [{name, total, count, healed, killer?, ##
## hits:[{who, what, damage, count, percent, color, icon}],        ##
## heals:[{who, what, damage, percent, color, icon}]}].            ##
## Icone, colori e ordine si salvano ora: dalla lobby i dati       ##
## delle abilità non ci sono. Pagina in arenaproject:recap         ##
#####################################################################

data modify storage arenaproject:match_recorder actual_match.rounds[-1].recap set value []
data modify storage arenaproject:recap queue set from storage arenaproject:game_memory players
function arenaproject:recording/recap/player

data remove storage arenaproject:recap queue
data remove storage arenaproject:recap out
data remove storage arenaproject:recap sorted
function arenaproject:health/recap/clean
scoreboard players reset @s ap.temp
scoreboard players reset @s ap.temp2
