##########################################################
## Chiamata da arenaproject:lobby/recording_page        ##
## Esecutore: il giocatore                              ##
## Pagine della partita caricata in                     ##
## arenaproject:recording_view match. Codici di         ##
## nevlobby.rec (la lobby lascia al gioco 10..999):     ##
## 10 Partita (pagina di apertura), 11 Statistiche,     ##
## 12 Equipaggiamento, 13 Timeline,                     ##
## 200+p giocatore p, 300+r round r (indici)            ##
## Codici della lobby: 1 elenco delle partite, 9 Chiudi ##
## Ogni ramo risponde con un dialog: il client aspetta  ##
## una risposta (wait_for_response)                     ##
##########################################################

execute if score @s nevlobby.rec matches 11 run return run function arenaproject:recording/dialog/pages/stats
execute if score @s nevlobby.rec matches 12 run return run function arenaproject:recording/dialog/pages/equipment
execute if score @s nevlobby.rec matches 13 run return run function arenaproject:recording/dialog/pages/timeline
execute if score @s nevlobby.rec matches 200..299 run return run function arenaproject:recording/dialog/pages/player
execute if score @s nevlobby.rec matches 300..399 run return run function arenaproject:recording/dialog/pages/round

# Apertura (10) o codice sconosciuto
function arenaproject:recording/dialog/pages/match
