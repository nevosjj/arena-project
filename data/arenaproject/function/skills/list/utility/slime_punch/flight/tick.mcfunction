##########################################################
## Chiamata da arenaproject:tick/skills                 ##
## Esecutore e posizione: il marker del volo            ##
## Macro: i suoi data (victim)                          ##
## Finisce se la vittima muore o esce, e a round finito ##
##########################################################

execute if data storage arenaproject:game_memory round{ended:1b} run return run function arenaproject:skills/list/utility/slime_punch/flight/land with entity @s data
$execute unless entity @a[tag=in_game,tag=!round.dead,scores={ap.ID=$(victim)}] run return run function arenaproject:skills/list/utility/slime_punch/flight/land with entity @s data

$tag @a[tag=in_game,scores={ap.ID=$(victim)},limit=1] add slime_punch.target
scoreboard players add @s ap.temp 1
execute at @a[tag=slime_punch.target,limit=1] rotated as @s run function arenaproject:skills/list/utility/slime_punch/flight/step
tag @a[tag=slime_punch.target] remove slime_punch.target
