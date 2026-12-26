#########################################################
## Chiamata da arenaproject:tick/main                  ##
## Esecutore: il giocatore con ap.selection.nav >= 1   ##
## Un pulsante del dialog ha usato il trigger:         ##
## risponde e riabilita il trigger (solo in selezione) ##
## Pulizia della pagina anche quando la risposta non   ##
## è un dialog (release)                               ##
#########################################################

function nevlobby:api/stalk_click {objective:"ap.selection.nav"}
function arenaproject:selection/dialog/route
function nevlobby:api/stalk_end
function arenaproject:selection/dialog/clean
scoreboard players reset @s ap.selection.nav
scoreboard players enable @s[tag=selecting] ap.selection.nav
