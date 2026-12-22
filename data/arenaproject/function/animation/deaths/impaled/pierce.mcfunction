######################################################
## Chiamata da animation/deaths/impaled/tick        ##
## Esecutore e posizione: il marker                 ##
## Infilzata: storta sulla punta, schizzo di sangue ##
######################################################

function arenaproject:animation/deaths/general/tilt {lo:-15,hi:15,min:20,max:35}
function arenaproject:animation/deaths/impaled/heads {y:3.65,d:2}
particle block{block_state:"minecraft:redstone_block"} ~ ~3.65 ~ 0.25 0.25 0.25 0 35 force
particle dust{color:[0.55,0.0,0.02],scale:1.8} ~ ~3.65 ~ 0.35 0.3 0.35 0 20 force
playsound item.trident.hit player @a ~ ~3 ~ 1.5 0.5
playsound entity.player.hurt player @a ~ ~3 ~ 1.2 0.6
playsound block.honey_block.break player @a ~ ~3 ~ 1.5 0.5
playsound entity.slime.squish player @a ~ ~3 ~ 1.2 0.5
