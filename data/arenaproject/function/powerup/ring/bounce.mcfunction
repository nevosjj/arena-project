###################################################################
## Chiamata da arenaproject:powerup/ring/tick                    ##
## Macro: start (tick d'inizio), length (tick in aria), height   ##
## (blocchi nel punto più alto)                                  ##
## Un salto: altezza = 4 * height * x * (length - x) / length^2, ##
## con x = tick - start                                          ##
###################################################################

$data modify storage arenaproject:game_memory powerup_ring.y set compute default float {type:"minecraft:div",left:{type:"minecraft:mul",inputs:[4,$(height),{type:"minecraft:sub",left:{type:"minecraft:storage",storage:"arenaproject:game_memory",path:"powerup_ring.tick",fallback:0},right:$(start)},{type:"minecraft:sub",left:{type:"minecraft:add",inputs:[$(start),$(length)]},right:{type:"minecraft:storage",storage:"arenaproject:game_memory",path:"powerup_ring.tick",fallback:0}}]},right:{type:"minecraft:mul",inputs:[$(length),$(length)]}}
function arenaproject:powerup/ring/place with storage arenaproject:game_memory powerup_ring
