## Chiamata da arenaproject:match/display/dots_won || dots_left
## Macro: key (won o left), dot (il carattere da aggiungere)
## Legge la stringa attuale e la passa a dots_concat
$data modify storage arenaproject:game_memory sidebarDots.temp.dot set value "$(dot)"
$data modify storage arenaproject:game_memory sidebarDots.temp.key set value "$(key)"
$data modify storage arenaproject:game_memory sidebarDots.temp.text set from storage arenaproject:game_memory sidebarDots.$(key)
function arenaproject:match/display/dots_concat with storage arenaproject:game_memory sidebarDots.temp
