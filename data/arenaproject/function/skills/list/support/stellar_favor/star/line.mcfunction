##############################################################################
## Chiamata da arenaproject:skills/list/support/stellar_favor/star/ring     ##
## Esecutore e posizione: il caster                                         ##
## Macro: ID, i e end (le due stelle unite: data a, b), line (direzione del ##
## centro della linea), reach (sua distanza dal corpo), length, start       ##
## (-length / 2). La linea si ferma ai gusci: 0,2 in meno per parte         ##
##############################################################################

$summon block_display ~ ~0.9 ~ {Tags:["stellar_favor.part","stellar_favor.line","stellar_favor.seed","stellar_favor.new"],Rotation:[$(line)f,0f],teleport_duration:1,brightness:{sky:15,block:15},\
    block_state:{id:"minecraft:ochre_froglight"},\
    transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,$(reach)f],scale:[0.01f,0.01f,0.01f]},\
    data:{ID:$(ID),a:$(i),b:$(end),open:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[$(start)f,-0.0125f,$(reach)f],scale:[$(length)f,0.025f,0.025f]}}}

$scoreboard players set @e[type=block_display,tag=stellar_favor.new] ap.ID $(ID)
tag @e[type=block_display,tag=stellar_favor.new] remove stellar_favor.new
