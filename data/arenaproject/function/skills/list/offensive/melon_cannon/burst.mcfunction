######################################################################
## Chiamata da arenaproject:skills/list/offensive/melon_cannon/tick ##
## Esecutore, posizione e rotazione: il melone                      ##
## Macro: i suoi data (teamID, sliceXp, sliceDuration, sliceRange)  ##
## Si spacca, anche a vuoto, e lascia 3 angurie: una per ogni       ##
## terzo di giro, in un punto a caso                                ##
######################################################################

particle block{block_state:"minecraft:melon"} ~ ~ ~ 0.3 0.3 0.3 0 50 force
particle item{item:"minecraft:melon_slice"} ~ ~ ~ 0.15 0.15 0.15 0.18 25 force
particle dust{color:[0.9,0.16,0.18],scale:1.6} ~ ~ ~ 0.4 0.4 0.4 0 15 force
playsound block.wood.break player @a ~ ~ ~ 2 0.5
playsound block.slime_block.break player @a ~ ~ ~ 2 0.8
playsound block.honey_block.break player @a ~ ~ ~ 2 0.6

$function arenaproject:skills/list/offensive/melon_cannon/slice/spawn {from:-40,to:40,teamID:$(teamID),xp:$(sliceXp),duration:$(sliceDuration),range:$(sliceRange)}
$function arenaproject:skills/list/offensive/melon_cannon/slice/spawn {from:80,to:160,teamID:$(teamID),xp:$(sliceXp),duration:$(sliceDuration),range:$(sliceRange)}
$function arenaproject:skills/list/offensive/melon_cannon/slice/spawn {from:200,to:280,teamID:$(teamID),xp:$(sliceXp),duration:$(sliceDuration),range:$(sliceRange)}

function arenaproject:skills/list/offensive/melon_cannon/remove
