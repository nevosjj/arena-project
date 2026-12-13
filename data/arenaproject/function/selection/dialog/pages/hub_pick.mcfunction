##############################################################
## Chiamata da arenaproject:selection/dialog/pages/hub_type ##
## Macro: arenaproject:selection view.type (id, ID)         ##
## Nel pulsante del tipo: nome dell'abilità scelta,         ##
## spunta e riassunto nel tooltip                           ##
##############################################################

data modify storage arenaproject:selection view.button.label[4] set value {text:"",color:"white"}
$data modify storage arenaproject:selection view.button.label[4].text set from storage arenaproject:game_memory players[{ID:$(ID)}].skills.$(id).display.name
data modify storage arenaproject:selection view.button.label append value {text:" ✔",color:"green"}
data modify storage arenaproject:selection view.button.tooltip set value {text:"",color:"gray"}
$data modify storage arenaproject:selection view.button.tooltip.text set from storage arenaproject:game_memory players[{ID:$(ID)}].skills.$(id).display.summary
