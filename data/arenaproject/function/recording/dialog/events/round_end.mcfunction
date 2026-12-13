################################################################
## Chiamata da arenaproject:recording/dialog/pages/round_loop ##
## "Fine del round, vince X"                                  ##
################################################################

data modify storage arenaproject:recording_view icon set value "minecraft:diamond"
data modify storage arenaproject:recording_view line append value {text:"Fine del round",color:"yellow"}
execute unless data storage arenaproject:recording_view loop.entry.player run return 1
data modify storage arenaproject:recording_view line append value {text:", vince ",color:"gray"}
data modify storage arenaproject:recording_view line append value {text:"",color:"gold"}
data modify storage arenaproject:recording_view line[-1].text set from storage arenaproject:recording_view loop.entry.player
