##########################################################
## Chiamata da root:ticks/main                          ##
## Esecutore: il giocatore con recording.nav >= 1       ##
## Un pulsante del dialog ha usato il trigger:          ##
## mostra la pagina e riabilita il trigger              ##
## Pulizia della pagina anche dopo un dialog clear      ##
##########################################################

function recording:dialog/route
function recording:dialog/clean
scoreboard players reset @s recording.nav
scoreboard players enable @s recording.nav
