######################################################################################
## Chiamata da arenaproject:skills/list/ultimate/cactus_armor/tick, dopo readyDelay ##
## Esecutore e posizione: il caster                                                 ##
## Sbocciano i fiori: da adesso le spine si possono sparare.                        ##
## Il tasto va prima rilasciato (cactus_armor.armed), se era                        ##
## ancora premuto                                                                   ##
######################################################################################

tag @s add cactus_armor.ready
scoreboard players set @s ap.cactus.hold 5

# Un fiore in cima a ogni cactus
function arenaproject:skills/list/ultimate/cactus_armor/part {stage:"seed",block:"cactus_flower",cx:0.78,cy:1.678,cz:-0.6,x:0.602,z:-0.778,w:0.357,h:0.357,d:0.357}
function arenaproject:skills/list/ultimate/cactus_armor/part {stage:"seed",block:"cactus_flower",cx:-0.78,cy:1.678,cz:-0.6,x:-0.959,z:-0.778,w:0.357,h:0.357,d:0.357}
# Già girati come il caster
execute at @s as @e[type=block_display,tag=cactus_armor.new] run tp @s ~ ~ ~ ~ 0
scoreboard players operation @e[type=block_display,tag=cactus_armor.new] ap.ID = @s ap.ID
tag @e[type=block_display,tag=cactus_armor.new] remove cactus_armor.new

# Raggio dello scoppio
function arenaproject:skills/list/ultimate/cactus_armor/ring

# Oggetto di riattivazione al posto del vetro IN USO
function arenaproject:skills/restore/reactivation {itemIndex:3,itemDye:"minecraft:orange_dye",itemNameColor:"gold",skillTYPE_txt:"ultimate"}
data remove storage arenaproject:game_memory temporary

# Feedback
playsound block.cactus_flower.place player @a ~ ~ ~ 2 1.3
playsound block.note_block.bell player @a ~ ~ ~ 1 1.5
execute rotated ~ 0 run particle cherry_leaves ^0.78 ^2 ^-0.6 0.15 0.1 0.15 0 6 force
execute rotated ~ 0 run particle cherry_leaves ^-0.78 ^2 ^-0.6 0.15 0.1 0.15 0 6 force
