###############################################################
## Chiamata da selection:dialog/pages/ability e da sé stessa ##
## Una riga "➤ label: value" per ogni elemento di            ##
## selection:view lines (display.stats)                      ##
###############################################################

execute unless data storage selection:view lines[0] run return 0
data modify storage selection:view dialog.body[-1].contents append value {text:"\n➤ ",color:"dark_gray"}
data modify storage selection:view dialog.body[-1].contents append value {text:"",color:"gray"}
data modify storage selection:view dialog.body[-1].contents[-1].text set from storage selection:view lines[0].label
data modify storage selection:view dialog.body[-1].contents append value {text:": ",color:"gray"}
data modify storage selection:view dialog.body[-1].contents append value {text:"",color:"white"}
data modify storage selection:view dialog.body[-1].contents[-1].text set from storage selection:view lines[0].value
data remove storage selection:view lines[0]
function selection:dialog/pages/ability_stat
