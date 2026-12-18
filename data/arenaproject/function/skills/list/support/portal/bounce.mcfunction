###################################################################
## Chiamata da arenaproject:skills/list/support/portal/visual    ##
## Esecutore e posizione: il marker del portale                  ##
## Macro: start (tick d'inizio), length (tick in aria), height   ##
## (blocchi nel punto più alto)                                  ##
## Un salto: altezza = 4 * height * x * (length - x) / length^2, ##
## con x = tick - start                                          ##
###################################################################

$data modify storage arenaproject:game_memory portal_view.y set compute default float {type:"minecraft:div",left:{type:"minecraft:mul",inputs:[4,$(height),{type:"minecraft:sub",left:{type:"minecraft:storage",storage:"arenaproject:game_memory",path:"portal_view.tick",fallback:0},right:$(start)},{type:"minecraft:sub",left:{type:"minecraft:add",inputs:[$(start),$(length)]},right:{type:"minecraft:storage",storage:"arenaproject:game_memory",path:"portal_view.tick",fallback:0}}]},right:{type:"minecraft:mul",inputs:[$(length),$(length)]}}
function arenaproject:skills/list/support/portal/ring with storage arenaproject:game_memory portal_view
