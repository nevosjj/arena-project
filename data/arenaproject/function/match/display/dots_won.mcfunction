## Chiamata da arenaproject:match/display/dots (ricorsiva): un ● per round vinto
execute unless score #dots ap.temp matches 1.. run return 0
function arenaproject:match/display/dots_add {key:"won",dot:"●"}
scoreboard players remove #dots ap.temp 1
function arenaproject:match/display/dots_won
