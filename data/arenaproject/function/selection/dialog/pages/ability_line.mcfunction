############################################################################
## Chiamata da arenaproject:selection/dialog/pages/ability e da sé stessa ##
## Una riga "➤ testo" per ogni stringa di                                 ##
## arenaproject:selection view.lines (display.description)                ##
############################################################################

execute unless data storage arenaproject:selection view.lines[0] run return 0
data modify storage arenaproject:selection view.dialog.body[-1].contents append value {text:"\n➤ ",color:"dark_gray"}
data modify storage arenaproject:selection view.dialog.body[-1].contents append value {text:"",color:"gray"}
data modify storage arenaproject:selection view.dialog.body[-1].contents[-1].text set from storage arenaproject:selection view.lines[0]
data remove storage arenaproject:selection view.lines[0]
function arenaproject:selection/dialog/pages/ability_line
