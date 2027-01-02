####################################################################
## Chiamata da arenaproject:skills/list/utility/grapple/hook/tick ##
## Esecutore e posizione: il gancio | Macro: i suoi data (ID)     ##
## Nessuna spinta: guarda solo come finisce il volo.              ##
## grapple.air = il caster si è staccato da terra                 ##
####################################################################

$execute if score @s ap.temp matches 3 as @a[tag=in_game,scores={ap.ID=$(ID)},limit=1] run function arenaproject:skills/list/utility/grapple/launch/ground

$function arenaproject:skills/list/utility/grapple/launch/measure {ID:$(ID),player:$(ID)}
data remove storage arenaproject:game_memory grapple_flight
$execute as @a[tag=in_game,scores={ap.ID=$(ID)},limit=1] unless predicate arenaproject:skills/grapple/on_ground run tag @e[type=marker,tag=grapple.hook,scores={ap.ID=$(ID)}] add grapple.air
$execute as @a[tag=in_game,scores={ap.ID=$(ID)},limit=1] at @s run function arenaproject:skills/list/utility/grapple/launch/still

# Arrivato: muro o soffitto a portata, oppure piedi a terra (anche lontano dal gancio)
execute if entity @s[tag=grapple.wall] if score @s ap.temp3 matches ..1500 run return run function arenaproject:skills/list/utility/grapple/launch/land with entity @s data
execute if entity @s[tag=grapple.ceiling] if score @s ap.temp3 matches ..1500 run return run function arenaproject:skills/list/utility/grapple/launch/land with entity @s data
$execute if entity @s[tag=grapple.air] if score @s ap.temp matches 6.. if entity @a[tag=in_game,scores={ap.ID=$(ID)},predicate=arenaproject:skills/grapple/on_ground] run return run function arenaproject:skills/list/utility/grapple/launch/land with entity @s data
# Fermo: vicino al gancio è arrivato, lontano e contro un blocco ha sbattuto
$execute if entity @a[tag=grapple.stopped,scores={ap.ID=$(ID)}] if score @s ap.temp3 matches ..3000 run return run function arenaproject:skills/list/utility/grapple/launch/land with entity @s data
$execute as @a[tag=grapple.stopped,scores={ap.ID=$(ID)},limit=1] at @s if function arenaproject:skills/list/utility/grapple/launch/wall run return run function arenaproject:skills/list/utility/grapple/launch/crash
# Mai partito, o volo troppo lungo
$execute if score @s ap.temp matches 20.. unless entity @s[tag=grapple.air] run return run function arenaproject:skills/list/utility/grapple/end {ID:$(ID)}
$execute if score @s ap.temp matches 80.. run return run function arenaproject:skills/list/utility/grapple/end {ID:$(ID)}

$execute at @a[tag=in_game,scores={ap.ID=$(ID)},limit=1] run particle cloud ~ ~0.9 ~ 0.15 0.3 0.15 0.01 2 force
