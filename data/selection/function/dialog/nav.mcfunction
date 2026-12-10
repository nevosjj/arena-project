##########################################################
## Chiamata da root:ticks/main                          ##
## Esecutore: il giocatore con selection.nav >= 1       ##
## Un pulsante del dialog ha usato il trigger:          ##
## risponde e riabilita il trigger (solo in selezione)  ##
## Pulizia della pagina anche quando la risposta non    ##
## è un dialog (release)                                ##
##########################################################

function selection:dialog/route
function selection:dialog/clean
scoreboard players reset @s selection.nav
scoreboard players enable @s[tag=selecting] selection.nav
