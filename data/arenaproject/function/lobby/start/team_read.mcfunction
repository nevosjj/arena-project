######################################################
## Chiamata da arenaproject:lobby/start/team        ##
## Esecutore: un giocatore della partita            ##
## Macro: arenaproject:lobby temp (pid)             ##
## Team 1 o 2 del pacchetto in ap.teamID. Un valore ##
## diverso (team assente o strano) resta vuoto      ##
######################################################

$execute if data storage nevlobby:outbox request.players[{pid:$(pid),team:1}] run scoreboard players set @s ap.teamID 1
$execute if data storage nevlobby:outbox request.players[{pid:$(pid),team:2}] run scoreboard players set @s ap.teamID 2
