##########################################################
## Chiamata da arenaproject:root/ticks/main             ##
## Esecutore: il giocatore con ap.selection.nav >= 1    ##
## Un pulsante del dialog ha usato il trigger:          ##
## risponde e riabilita il trigger (solo in selezione)  ##
## Pulizia della pagina anche quando la risposta non    ##
## è un dialog (release)                                ##
##########################################################

function arenaproject:selection/dialog/route
function arenaproject:selection/dialog/clean
scoreboard players reset @s ap.selection.nav
scoreboard players enable @s[tag=selecting] ap.selection.nav
