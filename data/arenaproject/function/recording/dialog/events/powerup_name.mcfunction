################################################################
## Chiamata da arenaproject:recording/dialog/events/powerup_* ##
## Nome del power-up (tipo id se non è tradotto)              ##
################################################################

data modify storage arenaproject:recording_view line append value {text:"",color:"light_purple"}
data modify storage arenaproject:recording_view line[-1].text set from storage arenaproject:recording_view loop.entry.powerup
execute if data storage arenaproject:recording_view loop.entry{powerup:"heal"} run data modify storage arenaproject:recording_view line[-1].text set value "Pozione del Ringiovanimento"
execute if data storage arenaproject:recording_view loop.entry{powerup:"berserk"} run data modify storage arenaproject:recording_view line[-1].text set value "Pozione della Furia"
execute if data storage arenaproject:recording_view loop.entry{powerup:"ice"} run data modify storage arenaproject:recording_view line[-1].text set value "Pozione del Ghiaccio"
