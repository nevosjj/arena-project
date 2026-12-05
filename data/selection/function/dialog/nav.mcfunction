##########################################################
## Chiamata da root:ticks/main                          ##
## Esecutore: il giocatore con selection.nav >= 1       ##
## Un pulsante del dialog ha usato il trigger:          ##
## risponde e riabilita il trigger (solo in selezione)  ##
##########################################################

function selection:dialog/route
scoreboard players reset @s selection.nav
scoreboard players enable @s[tag=selecting] selection.nav
