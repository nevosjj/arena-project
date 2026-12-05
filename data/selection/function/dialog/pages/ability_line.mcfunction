###############################################################
## Chiamata da selection:dialog/pages/ability e da sé stessa ##
## Una riga "➤ testo" per ogni stringa di                    ##
## selection:view lines (display.description)                ##
###############################################################

execute unless data storage selection:view lines[0] run return 0
data modify storage selection:view dialog.body[-1].contents append value {text:"\n➤ ",color:"dark_gray"}
data modify storage selection:view dialog.body[-1].contents append value {text:"",color:"gray"}
data modify storage selection:view dialog.body[-1].contents[-1].text set from storage selection:view lines[0]
data remove storage selection:view lines[0]
function selection:dialog/pages/ability_line
