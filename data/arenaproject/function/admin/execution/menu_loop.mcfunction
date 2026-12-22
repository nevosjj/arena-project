###########################################################
## Chiamata da arenaproject:admin/execution/menu || se   ##
## stessa                                                ##
## Scorre arenaproject:admin loop (scelte del catalogo): ##
## un pulsante per scelta, poi toglie loop               ##
###########################################################

execute unless data storage arenaproject:admin loop[0] run return run data remove storage arenaproject:admin loop
function arenaproject:admin/execution/menu_button with storage arenaproject:admin loop[0]
data remove storage arenaproject:admin loop[0]
function arenaproject:admin/execution/menu_loop
