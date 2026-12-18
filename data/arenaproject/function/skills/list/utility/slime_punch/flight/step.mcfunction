##########################################################################
## Chiamata da arenaproject:skills/list/utility/slime_punch/flight/tick ##
## Esecutore: il marker | Posizione: la vittima (slime_punch.target)    ##
## Rotazione: la direzione del volo                                     ##
## Prima il giocatore nemico, poi il muro, poi l'atterraggio.           ##
## Dopo l'impatto (slime_punch.impacted) resta solo per lasciar         ##
## finire il rimbalzo                                                   ##
##########################################################################

# Avanzamento dall'ultimo tick (il marker è ancora alla posizione di prima)
data modify storage arenaproject:game_memory slime_flight.yaw set from entity @s Rotation[0]
data modify storage arenaproject:game_memory slime_flight.x0 set from entity @s Pos[0]
data modify storage arenaproject:game_memory slime_flight.z0 set from entity @s Pos[2]
data modify storage arenaproject:game_memory slime_flight.x1 set from entity @a[tag=slime_punch.target,limit=1] Pos[0]
data modify storage arenaproject:game_memory slime_flight.z1 set from entity @a[tag=slime_punch.target,limit=1] Pos[2]
data modify storage arenaproject:game_memory slime_flight.forward set compute default float arenaproject:skills/slime_punch/forward
execute store result score @s ap.temp3 run data get storage arenaproject:game_memory slime_flight.forward 1000
data remove storage arenaproject:game_memory slime_flight
tp @s ~ ~ ~

# Impatto
execute unless entity @s[tag=slime_punch.impacted] run function arenaproject:skills/list/utility/slime_punch/flight/trail
execute unless entity @s[tag=slime_punch.impacted] if function arenaproject:skills/list/utility/slime_punch/flight/contact run return run function arenaproject:skills/list/utility/slime_punch/flight/impact_player
execute unless entity @s[tag=slime_punch.impacted] if function arenaproject:skills/list/utility/slime_punch/flight/wall run return run function arenaproject:skills/list/utility/slime_punch/flight/impact_wall

# Atterraggio. Non prima di 6 tick: con un po' di ritardo di rete la vittima risulta ancora a terra
execute if score @s ap.temp matches 6.. if entity @a[tag=slime_punch.target,nbt={OnGround:1b}] run return run function arenaproject:skills/list/utility/slime_punch/flight/land with entity @s data
execute if score @s ap.temp matches 40.. run function arenaproject:skills/list/utility/slime_punch/flight/land with entity @s data
