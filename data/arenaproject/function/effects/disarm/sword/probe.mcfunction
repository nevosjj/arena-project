################################################################
## Chiamata da arenaproject:effects/disarm/sword/spot         ##
## Esecutore e posizione: il giocatore disarmato              ##
## Un punto a caso entro spread blocchi (hx, hz: metà strada) ##
## Restituisce 1 se la spada ci può cadere                    ##
################################################################

data modify storage arenaproject:game_memory disarm_sword.dx set compute default float arenaproject:effects/disarm/offset
data modify storage arenaproject:game_memory disarm_sword.dz set compute default float arenaproject:effects/disarm/offset
data modify storage arenaproject:game_memory disarm_sword.hx set compute default float {type:"minecraft:mul",inputs:[0.5,{type:"minecraft:storage",storage:"arenaproject:game_memory",path:"disarm_sword.dx",fallback:0}]}
data modify storage arenaproject:game_memory disarm_sword.hz set compute default float {type:"minecraft:mul",inputs:[0.5,{type:"minecraft:storage",storage:"arenaproject:game_memory",path:"disarm_sword.dz",fallback:0}]}
return run function arenaproject:effects/disarm/sword/probe_at with storage arenaproject:game_memory disarm_sword
