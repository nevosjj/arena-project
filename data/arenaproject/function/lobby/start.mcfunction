##########################################################
## Chiamata da nevlobby:match/call_api (API start),     ##
## dopo arenaproject:lobby/setup                        ##
## Legge: nevlobby:outbox request (players)             ##
## Giocatori: tag nevlobby.handoff, controllati sul pid ##
## Avvia la partita: memoria, squadre (campo team del   ##
## pacchetto, arenaproject:lobby/start/team), score,    ##
## attributi, poi la presentazione sullo stand          ##
## (arenaproject:match/intro/start). Teletrasporto,     ##
## cancelli e selezione dopo, in match/intro/end.       ##
## Copia modalità e giocatori in arenaproject:lobby     ##
## match (per il risultato), poi toglie pacchetto e     ##
## tag nevlobby.handoff.                                ##
## Restituisce 1 se la partita parte, fail se no        ##
##########################################################

# Dimensione: nuova, compare solo dopo il riavvio del mondo. Chunk: pronti qualche tick dopo il load
execute unless function arenaproject:map/exists run return run function arenaproject:lobby/abort {text:"serve il riavvio del mondo"}
execute unless function arenaproject:map/loaded run return run function arenaproject:lobby/abort {text:"l'arena si sta caricando, riprova tra poco"}

# Giocatori: in_game solo se il pid è nel pacchetto; se non tornano, partita annullata
execute unless function arenaproject:lobby/start/verify run return run function arenaproject:lobby/abort {text:"giocatori non validi"}

# Feedback sonoro (dopo i tag: prima nessuno aveva in_game). Niente chat: la presentazione annuncia già la partita
execute as @a[tag=in_game] at @s run playsound block.note_block.pling voice @s ~ ~ ~ 1 0.9

# Memoria del gioco
execute as @a[tag=in_game] run function arenaproject:selection/memory/create

# Squadre (ap.teamID 1 o 2): dal pacchetto (custom con i team), se no nella squadra con meno giocatori.
# Poi il team di ognuno torna nel pacchetto, così arriva anche nel risultato (arenaproject:lobby/result)
scoreboard players reset @a[tag=in_game] ap.teamID
execute as @a[tag=in_game] run function arenaproject:lobby/start/team
execute as @a[tag=in_game,sort=random] unless score @s ap.teamID matches 1.. run function arenaproject:lobby/start/team_fill
execute as @a[tag=in_game] run function arenaproject:lobby/start/team_save

# Score della partita
function arenaproject:match/setup/objectives

# Impostazioni dei giocatori (score ap.pref.*)
execute as @a[tag=in_game] run function arenaproject:lobby/start/prefs

# Attributi (vite già raddoppiate in setup)
execute as @a[tag=in_game] run function arenaproject:match/setup/attributes with storage arenaproject:match_data mode

# Presentazione sullo stand (poi mappa, teletrasporto, cancelli e selezione: arenaproject:match/intro/end)
execute in arenaproject:world run function arenaproject:match/intro/start

# Per il pacchetto di risultato (arenaproject:lobby/result): modalità e giocatori della partita
data modify storage arenaproject:lobby match.mode set from storage nevlobby:outbox request.mode
data modify storage arenaproject:lobby match.players set from storage nevlobby:outbox request.players

# Pacchetto letto: si toglie insieme al tag
tag @a remove nevlobby.handoff
data remove storage nevlobby:outbox request
return 1
