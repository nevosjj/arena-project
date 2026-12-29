######################################################################
## Chiamata da arenaproject:effects/barrier/absorb, sotto un quarto ##
## Macro: ID                                                        ##
## Le crepe si allargano, una volta sola                            ##
######################################################################

$execute unless entity @e[type=item_display,tag=barrier.glass,tag=!barrier.worn,scores={ap.ID=$(ID)}] run return 0
$tag @e[type=item_display,tag=barrier.glass,scores={ap.ID=$(ID)}] add barrier.worn
$execute as @e[type=text_display,tag=barrier.crack_a,scores={ap.ID=$(ID)}] run data modify entity @s text set value {type:"object",object:"atlas",atlas:"minecraft:blocks",sprite:"block/destroy_stage_6"}
$execute as @e[type=text_display,tag=barrier.crack_b,scores={ap.ID=$(ID)}] run data modify entity @s text set value {type:"object",object:"atlas",atlas:"minecraft:blocks",sprite:"block/destroy_stage_7"}
playsound block.glass.break player @a ~ ~ ~ 1 1.4
particle block{block_state:"minecraft:yellow_stained_glass"} ~ ~1.1 ~ 0.45 0.6 0.45 0 25 force
