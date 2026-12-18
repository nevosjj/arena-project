##############################################################
## Chiamata da arenaproject:health/auxiliary/actionbar_item ##
## Macro: arenaproject:game_memory bar.effect               ##
## (sprite, seconds, color)                                 ##
##############################################################

$data modify storage arenaproject:game_memory bar.effects.extra append value {text:"",extra:[{type:"object",object:"atlas",atlas:"minecraft:items",sprite:"item/$(sprite)"},{text:" "},{text:"$(seconds)",color:"$(color)",shadow_color:-11184811},{text:" "}]}
