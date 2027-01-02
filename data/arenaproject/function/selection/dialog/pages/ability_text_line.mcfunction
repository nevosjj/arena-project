####################################################################
## Chiamata da arenaproject:selection/dialog/pages/ability_text   ##
## e da sé stessa                                                 ##
## Una riga per ogni voce di arenaproject:selection view.lines    ##
## (display.text o display.details), preceduta da view.separator. ##
## Ogni voce è una lista di pezzi di testo: quelli senza colore   ##
## restano grigi                                                  ##
####################################################################

execute unless data storage arenaproject:selection view.lines[0] run return 0
data modify storage arenaproject:selection view.dialog.body[-1].contents.extra append from storage arenaproject:selection view.separator
data modify storage arenaproject:selection view.dialog.body[-1].contents.extra append value {text:"",extra:[""]}
data modify storage arenaproject:selection view.dialog.body[-1].contents.extra[-1].extra set from storage arenaproject:selection view.lines[0]
data remove storage arenaproject:selection view.lines[0]
function arenaproject:selection/dialog/pages/ability_text_line
