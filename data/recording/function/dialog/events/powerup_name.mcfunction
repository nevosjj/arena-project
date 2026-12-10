##########################################################
## Chiamata da recording:dialog/events/powerup_*        ##
## Nome del power-up (tipo id se non è tradotto)        ##
##########################################################

data modify storage nevlobby:recording_view line append value {text:"",color:"light_purple"}
data modify storage nevlobby:recording_view line[-1].text set from storage nevlobby:recording_view loop.entry.powerup
execute if data storage nevlobby:recording_view loop.entry{powerup:"heal"} run data modify storage nevlobby:recording_view line[-1].text set value "Cura"
execute if data storage nevlobby:recording_view loop.entry{powerup:"berserk"} run data modify storage nevlobby:recording_view line[-1].text set value "Furia"
