##########################################################
## Chiamata da nevlobby:match/call_api (API start),     ##
## dopo arenaproject:lobby/setup                        ##
## Legge: nevlobby:outbox request (players)             ##
## Giocatori: tag nevlobby.handoff, controllati sul pid ##
## Avvia la partita: memoria, squadre, score,           ##
## attributi, teletrasporto, cancelli, selezione.       ##
## Alla fine toglie pacchetto e tag nevlobby.handoff.   ##
## Restituisce 1 se la partita parte, fail se no        ##
##########################################################

# Giocatori: in_game solo se il pid è nel pacchetto; se non tornano, partita annullata
execute unless function arenaproject:lobby/start/verify run return run function arenaproject:lobby/abort

# Feedback (dopo i tag: prima nessuno aveva in_game)
tellraw @a[tag=in_game] [{"text":"\n> ","color":"gray","bold":true},{"text":"Partita cominciata.","color":"dark_green","bold":false}]
execute as @a[tag=in_game] at @s run playsound block.note_block.pling voice @s ~ ~ ~ 1 0.9

# Interaction in lobby (provvisorio: spariscono con l'NPC hub)
tag @e[type=interaction,tag=matchmaking.1v1] add can_spectate

# Memoria del gioco
execute as @a[tag=in_game] run function selection:memory/create

# teamID
execute as @a[tag=in_game] run scoreboard players operation @s teamID = @s ID

# Score della partita
function matchmaking:create/objectives

# Attributi (vite già raddoppiate in setup)
execute as @a[tag=in_game] run function matchmaking:create/attributes with storage match_data:1v1 list.1v1

# Teletrasporto
function match:map_editor/teleport with storage map_data:1v1 temporary

# Cancelli
function match:map_editor/bars with storage map_data:1v1 temporary

# Inizio partita (selezione delle abilità)
function match:events/start

# Pacchetto letto: si toglie insieme al tag
tag @a remove nevlobby.handoff
data remove storage nevlobby:outbox request
return 1
