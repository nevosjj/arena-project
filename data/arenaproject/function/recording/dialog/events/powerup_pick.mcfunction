################################################################
## Chiamata da arenaproject:recording/dialog/pages/round_loop ##
## "X ha bevuto la Pozione Y"                                 ##
################################################################

data modify storage arenaproject:recording_view icon set value "minecraft:golden_pickaxe"
data modify storage arenaproject:recording_view line append value {text:"",color:"aqua"}
data modify storage arenaproject:recording_view line[-1].text set from storage arenaproject:recording_view loop.entry.player
data modify storage arenaproject:recording_view line append value {text:" ha bevuto la ",color:"gray"}
function arenaproject:recording/dialog/events/powerup_name
