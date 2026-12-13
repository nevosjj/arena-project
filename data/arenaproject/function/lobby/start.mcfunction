##########################################################
## Chiamata da nevlobby:match/call_api (API start),     ##
## dopo arenaproject:lobby/setup                        ##
## Legge: nevlobby:outbox request (players)             ##
## Giocatori: tag nevlobby.handoff, controllati sul pid ##
## Avvia la partita: memoria, squadre, score,           ##
## attributi, teletrasporto, cancelli, selezione.       ##
## Copia modalità e giocatori in arenaproject:lobby     ##
## match (per il risultato), poi toglie pacchetto e     ##
## tag nevlobby.handoff.                                ##
## Restituisce 1 se la partita parte, fail se no        ##
##########################################################

# Giocatori: in_game solo se il pid è nel pacchetto; se non tornano, partita annullata
execute unless function arenaproject:lobby/start/verify run return run function arenaproject:lobby/abort

# Feedback (dopo i tag: prima nessuno aveva in_game)
tellraw @a[tag=in_game] [{"text":"\n> ","color":"gray","bold":true},{"text":"Partita cominciata.","color":"dark_green","bold":false}]
execute as @a[tag=in_game] at @s run playsound block.note_block.pling voice @s ~ ~ ~ 1 0.9

# Memoria del gioco
execute as @a[tag=in_game] run function arenaproject:selection/memory/create

# teamID
execute as @a[tag=in_game] run scoreboard players operation @s ap.teamID = @s ap.ID

# Score della partita
function arenaproject:matchmaking/create/objectives

# Impostazioni dei giocatori (score ap.pref.*)
execute as @a[tag=in_game] run function arenaproject:lobby/start/prefs

# Attributi (vite già raddoppiate in setup)
execute as @a[tag=in_game] run function arenaproject:matchmaking/create/attributes with storage arenaproject:match_data/1v1 list.1v1

# Teletrasporto
function arenaproject:match/map_editor/teleport with storage arenaproject:map_data/1v1 temporary

# Cancelli
function arenaproject:match/map_editor/bars with storage arenaproject:map_data/1v1 temporary

# Inizio partita (selezione delle abilità)
function arenaproject:match/events/start

# Per il pacchetto di risultato (arenaproject:lobby/result): modalità e giocatori della partita
data modify storage arenaproject:lobby match.mode set from storage nevlobby:outbox request.mode
data modify storage arenaproject:lobby match.players set from storage nevlobby:outbox request.players

# Pacchetto letto: si toglie insieme al tag
tag @a remove nevlobby.handoff
data remove storage nevlobby:outbox request
return 1
