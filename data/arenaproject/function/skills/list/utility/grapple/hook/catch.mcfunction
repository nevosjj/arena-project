######################################################################
## Chiamata da arenaproject:skills/list/utility/grapple/hook/search ##
## Esecutore: il gancio | Macro: i suoi data (ID, hookWindow)       ##
## Bersaglio: target.selected. Il gancio lo segue (hook/follow)     ##
## finché il caster non riattiva o scade il tempo                   ##
######################################################################

tag @s add grapple.set
tag @s add grapple.hooked
scoreboard players set @s ap.temp 0
execute store result entity @s data.victim int 1 run scoreboard players get @a[tag=target.selected,limit=1] ap.ID
function arenaproject:skills/list/utility/grapple/hook/follow
data modify storage arenaproject:game_memory grapple_base.rotation set value [0f,0f,0f,1f]
function arenaproject:skills/list/utility/grapple/hook/base with entity @s data
data remove storage arenaproject:game_memory grapple_base

# Feedback
execute as @a[tag=target.selected,limit=1] at @s run function arenaproject:head_text/status {id:"hooked",text:"AGGANCIATO",color:"#8FA3B0"}
execute at @s run playsound item.trident.hit player @a ~ ~ ~ 2 0.7
execute at @s run playsound block.anvil.land player @a ~ ~ ~ 1 1.6
execute at @s run playsound item.lead.tied player @a ~ ~ ~ 2 0.8
execute at @s run particle crit ~ ~ ~ 0.3 0.4 0.3 0.3 20 force

$execute as @a[tag=in_game,scores={ap.ID=$(ID)},limit=1] run function arenaproject:skills/list/utility/grapple/ready {time:$(hookWindow)}
