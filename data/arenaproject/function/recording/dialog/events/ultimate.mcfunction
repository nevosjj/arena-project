################################################################
## Chiamata da arenaproject:recording/dialog/pages/round_loop ##
## "X ha attivato la ultimate Y"                              ##
################################################################

data modify storage arenaproject:recording_view icon set value "minecraft:nether_star"
data modify storage arenaproject:recording_view line append value {text:"",color:"aqua"}
data modify storage arenaproject:recording_view line[-1].text set from storage arenaproject:recording_view loop.entry.player
data modify storage arenaproject:recording_view line append value {text:" ha attivato la ultimate ",color:"gray"}
data modify storage arenaproject:recording_view line append value {text:"",color:"gold"}
data modify storage arenaproject:recording_view line[-1].text set from storage arenaproject:recording_view loop.entry.skill
