###############################################################
## Chiamata da arenaproject:skills/list/support/portal/close ##
## Esecutore e posizione: il marker del portale              ##
## Macro: i suoi data (teamID)                               ##
## Il portale sparisce: feedback solo per la squadra         ##
###############################################################

$playsound block.beacon.deactivate player @a[tag=in_game,gamemode=!spectator,scores={ap.teamID=$(teamID)}] ~ ~ ~ 2 1.7
$particle witch ~ ~0.1 ~ 0.5 0.05 0.5 0 20 force @a[tag=in_game,gamemode=!spectator,scores={ap.teamID=$(teamID)}]
kill @s
