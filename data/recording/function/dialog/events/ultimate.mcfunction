##########################################################
## Chiamata da recording:dialog/pages/round_loop        ##
## "X ha attivato la ultimate Y"                        ##
##########################################################

data modify storage nevlobby:recording_view icon set value "minecraft:nether_star"
data modify storage nevlobby:recording_view line append value {text:"",color:"aqua"}
data modify storage nevlobby:recording_view line[-1].text set from storage nevlobby:recording_view loop.entry.player
data modify storage nevlobby:recording_view line append value {text:" ha attivato la ultimate ",color:"gray"}
data modify storage nevlobby:recording_view line append value {text:"",color:"gold"}
data modify storage nevlobby:recording_view line[-1].text set from storage nevlobby:recording_view loop.entry.skill
