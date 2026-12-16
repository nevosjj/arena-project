## Chiamata da arenaproject:match/display/dots (ricorsiva): un ○ per round che manca alla vittoria
execute unless score #dots_left ap.temp matches 1.. run return 0
function arenaproject:match/display/dots_add {key:"left",dot:"○"}
scoreboard players remove #dots_left ap.temp 1
function arenaproject:match/display/dots_left
