###############################################################
## Chiamata da arenaproject:skills/list/support/portal/press ##
## Esecutore: il giocatore che torna (portal.traveler)       ##
## Macro: arenaproject:game_memory portal (ID)               ##
## Trova il suo portale                                      ##
###############################################################

$execute as @e[type=marker,tag=portal.marker,scores={ap.ID=$(ID)},limit=1] at @s run function arenaproject:skills/list/support/portal/travel with entity @s data
