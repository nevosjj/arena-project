#############################################################
## Chiamata da arenaproject:animation/deaths/general/actor ##
## Esecutore e posizione: il marker                        ##
## 1 salto, 8 la stalagmite spunta, 11 infilza, 24-104     ##
## scivola giù, 120 rientra, 126 fine.                     ##
## Fine partita (match/end/reset_scores toglie ap.         ##
## animation): rientra subito, prima dello stand           ##
#############################################################

execute unless score @s ap.animation = @s ap.animation run tag @s add death.imp_hurry
function arenaproject:animation/deaths/general/clock
execute if entity @s[tag=death.imp_hurry] if score @s ap.animation matches 12..119 run function arenaproject:animation/deaths/impaled/hurry

execute if score @s ap.animation matches 1 run function arenaproject:animation/deaths/impaled/hop
execute if score @s ap.animation matches 8 run function arenaproject:animation/deaths/impaled/erupt
execute if score @s ap.animation matches 11 run function arenaproject:animation/deaths/impaled/pierce
execute if score @s ap.animation matches 24 run function arenaproject:animation/deaths/impaled/slide
execute if score @s ap.animation matches 120 run function arenaproject:animation/deaths/impaled/retract
execute if score @s ap.animation matches 126.. run return run function arenaproject:animation/deaths/impaled/end

# Sangue che cola lungo la punta, e lo scivolare
execute store result score @s ap.temp2 run compute entity @s integer {type:"minecraft:mod",left:{type:"minecraft:score",score:"ap.animation",target:{type:"context",target:"this"},fallback:0},right:3}
execute if score @s ap.animation matches 12..118 if score @s ap.temp2 matches 0 run particle falling_dust{block_state:"minecraft:redstone_block"} ~ ~3.3 ~ 0.12 0.25 0.12 0 1 force
execute if score @s ap.animation matches 12..118 if score @s ap.temp2 matches 1 run particle dust{color:[0.45,0.0,0.03],scale:0.9} ~ ~2.4 ~ 0.1 0.9 0.1 0 2 force
execute store result score @s ap.temp2 run compute entity @s integer {type:"minecraft:mod",left:{type:"minecraft:score",score:"ap.animation",target:{type:"context",target:"this"},fallback:0},right:12}
execute if score @s ap.animation matches 24..104 if score @s ap.temp2 matches 0 run playsound block.honey_block.slide player @a ~ ~3 ~ 1 0.6
execute if score @s ap.animation matches 24..104 if score @s ap.temp2 matches 6 run playsound entity.slime.squish_small player @a ~ ~3 ~ 0.6 0.5
