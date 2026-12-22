##########################################################
## Chiamata da arenaproject:tick/main                   ##
## Solo ad arena libera e con arenaproject:admin        ##
## preview (admin/execution/preview)                    ##
## Muove gli attori dei giustiziamenti come il tick     ##
## della partita. Dopo 10 secondi dall'ultima anteprima ##
## toglie tutto (macchie di sangue comprese)            ##
##########################################################

execute if stopwatch arenaproject:admin/preview 10.. run return run function arenaproject:admin/execution/end

execute as @e[type=mannequin,tag=death.actor] at @s run function arenaproject:animation/deaths/general/actor with entity @s data
execute as @e[type=marker,tag=death.actor] at @s run function arenaproject:animation/deaths/general/actor with entity @s data
