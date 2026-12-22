########################################################
## Chiamata da animation/deaths/incineration/tick     ##
## Esecutore e posizione: la testa conficcata         ##
## ap.animation = tick da quando si è conficcata.     ##
## 10 scintilla, 13 fuoco, 18 brucia la decorazione,  ##
## 28 teschio di scheletro, 40 teschio wither e fuoco ##
## delle anime, 48 sprofonda, 76 fine                 ##
########################################################

execute if score @s ap.animation matches 10 run function arenaproject:animation/deaths/incineration/spark
execute if score @s ap.animation matches 13 run function arenaproject:animation/deaths/incineration/ignite
execute if score @s ap.animation matches 14 run function arenaproject:animation/deaths/incineration/blaze
execute if score @s ap.animation matches 18 run function arenaproject:animation/deaths/incineration/hat
execute if score @s ap.animation matches 28 run function arenaproject:animation/deaths/incineration/skull
execute if score @s ap.animation matches 40 run function arenaproject:animation/deaths/incineration/wither
execute if score @s ap.animation matches 48 run function arenaproject:animation/deaths/incineration/sink
execute if score @s ap.animation matches 76.. run return run function arenaproject:animation/deaths/incineration/end

# Fiamme e fumo, ogni tick finché brucia
execute if score @s ap.animation matches 13..39 run particle flame ~ ~0.35 ~ 0.18 0.3 0.18 0.02 2 force
execute if score @s ap.animation matches 40..60 run particle soul_fire_flame ~ ~0.35 ~ 0.18 0.3 0.18 0.02 2 force
execute if score @s ap.animation matches 48..74 run particle soul ~ ~0.1 ~ 0.25 0.05 0.25 0.02 1 force
execute store result score @s ap.temp2 run compute entity @s integer {type:"minecraft:mod",left:{type:"minecraft:score",score:"ap.animation",target:{type:"context",target:"this"},fallback:0},right:4}
execute if score @s ap.temp2 matches 0 if score @s ap.animation matches 13..60 run particle large_smoke ~ ~0.8 ~ 0.15 0.2 0.15 0.01 1 force
execute if score @s ap.temp2 matches 0 if score @s ap.animation matches 20..44 run playsound block.fire.ambient player @a ~ ~ ~ 1.5 1
