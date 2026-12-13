#####################################################
## Chiamata da arenaproject:root/ticks/skills      ##
## Esecutore: giocatore con flame_sword.energy     ##
#####################################################

execute if score @s ap.duration.offensive matches ..0 at @s run return run function arenaproject:skills/list/offensive/flame_sword/reset
scoreboard players remove @s ap.duration.offensive 1

# Aura di fuoco
function arenaproject:skills/list/offensive/flame_sword/visual_ring
