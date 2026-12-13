################################################################
## Chiamata da arenaproject:recording/dialog/pages/round_loop ##
## "X è stato ucciso da Y" (+ "con Z" se abilità)             ##
################################################################

data modify storage arenaproject:recording_view icon set value "minecraft:skeleton_skull"
data modify storage arenaproject:recording_view line append value {text:"",color:"red"}
data modify storage arenaproject:recording_view line[-1].text set from storage arenaproject:recording_view loop.entry.player

# Senza uccisore registrato
execute unless data storage arenaproject:recording_view loop.entry.killer run return run data modify storage arenaproject:recording_view line append value {text:" è morto",color:"gray"}

data modify storage arenaproject:recording_view line append value {text:" è stato ucciso da ",color:"gray"}
data modify storage arenaproject:recording_view line append value {text:"",color:"aqua"}
data modify storage arenaproject:recording_view line[-1].text set from storage arenaproject:recording_view loop.entry.killer

# Abilità
execute unless data storage arenaproject:recording_view loop.entry.ability run return 1
data modify storage arenaproject:recording_view line append value {text:" con ",color:"gray"}
data modify storage arenaproject:recording_view line append value {text:"",color:"gold"}
data modify storage arenaproject:recording_view line[-1].text set from storage arenaproject:recording_view loop.entry.ability
