#########################################################################
## Chiamata da arenaproject:selection/dialog/pages/type e da sé stessa ##
## Un pulsante per ogni abilità in                                     ##
## arenaproject:selection view.skills                                  ##
## (copia di ability_data), consumando la lista                        ##
#########################################################################

execute unless data storage arenaproject:selection view.skills[0] run return 0
data modify storage arenaproject:selection view.loop.code set compute default integer arenaproject:selection/view/ability_code
function arenaproject:selection/dialog/pages/type_button with storage arenaproject:selection view.loop
data remove storage arenaproject:selection view.skills[0]
data modify storage arenaproject:selection view.loop.k set compute default integer arenaproject:selection/view/next_k
function arenaproject:selection/dialog/pages/type_loop
