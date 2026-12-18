#######################################################################################
## Chiamata da arenaproject:skills/list/ultimate/cactus_shield/tick, dopo readyDelay ##
## Esecutore e posizione: il caster                                                  ##
## Sboccia il fiore: da adesso le spine si possono sparare.                          ##
## Il tasto va prima rilasciato (cactus_shield.armed), se era                        ##
## ancora premuto                                                                    ##
#######################################################################################

tag @s add cactus_shield.ready
scoreboard players set @s ap.cactus.hold 5

# Fiore sulla testa: nasce piccolo e cresce (cactus_shield/petals al tick dopo, se no il client non lo anima)
summon block_display ~ ~ ~ {Tags:["cactus_shield.part","cactus_shield.flower","cactus_shield.new"],teleport_duration:1,interpolation_duration:6,block_state:{id:"minecraft:cactus_flower"},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,1.9f,0f],scale:[0.01f,0.01f,0.01f]}}
scoreboard players operation @e[type=block_display,tag=cactus_shield.new] ap.ID = @s ap.ID
tag @e[type=block_display,tag=cactus_shield.new] remove cactus_shield.new

# Oggetto di riattivazione al posto del vetro IN USO
function arenaproject:skills/restore/reactivation {itemIndex:3,itemDye:"minecraft:orange_dye",itemNameColor:"gold",skillTYPE_txt:"ultimate"}
data remove storage arenaproject:game_memory temporary

# Feedback
playsound block.cactus_flower.place player @a ~ ~ ~ 2 1.3
playsound block.note_block.bell player @a ~ ~ ~ 1 1.5
particle cherry_leaves ~ ~2.3 ~ 0.3 0.2 0.3 0 12 force
