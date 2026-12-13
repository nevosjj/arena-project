##########################################################
## Chiamata da arenaproject:selection/npc/spawn         ##
## Macro: spawn ("x y z yaw pitch"), distance           ##
## Un marker prende posizione e rotazione dello spawn,  ##
## avanza di distance blocchi dove guarda il giocatore, ##
## si gira di 180° (verso il giocatore) e lascia lì     ##
## mannequin e interaction                              ##
##########################################################

# Ancora (evocata su un giocatore in partita, così il chunk è caricato)
execute at @a[tag=in_game,limit=1] run summon marker ~ ~ ~ {Tags:["selection.npc.anchor"]}

# Posizione e rotazione dello spawn
$tp @e[type=marker,tag=selection.npc.anchor,limit=1] $(spawn)

# Avanti di distance blocchi, girata verso lo spawn, al centro del blocco
$execute as @e[type=marker,tag=selection.npc.anchor,limit=1] at @s run tp @s ^ ^ ^$(distance) ~180 0
execute as @e[type=marker,tag=selection.npc.anchor,limit=1] at @s align xz run tp @s ~0.5 ~ ~0.5

# Evocazione con la rotazione dell'ancora
data modify storage arenaproject:selection_npc rotation set from entity @e[type=marker,tag=selection.npc.anchor,limit=1] Rotation
execute at @e[type=marker,tag=selection.npc.anchor,limit=1] run function arenaproject:selection/npc/summon with storage arenaproject:selection_npc

# Pulizia
kill @e[type=marker,tag=selection.npc.anchor]
data remove storage arenaproject:selection_npc rotation
