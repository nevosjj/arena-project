#############################################################
## Chiamata da arenaproject:animation/deaths/general/actor ##
## Esecutore e posizione: il marker                        ##
## 1-19 si gonfia a scatti, 22-38 sale ondeggiando, 40 si  ##
## buca, 42-72 zig-zag sgonfiandosi, 75 scatto in faccia   ##
## a chi ha ucciso (79 lo colpisce, 80 cade) o, senza di   ##
## lui, cade subito; 87 squittio a terra, 96 fine          ##
#############################################################

function arenaproject:animation/deaths/general/clock
execute if score @s ap.animation matches 1 run function arenaproject:animation/deaths/balloon/inflate {a:1.62,b:1.25,c:1.85,d:1.42,y:-0.86}
execute if score @s ap.animation matches 1 run playsound entity.puffer_fish.blow_up player @a ~ ~ ~ 1.3 0.7
execute if score @s ap.animation matches 4 run function arenaproject:animation/deaths/balloon/inflate {a:1.45,b:1.45,c:1.65,d:1.65,y:-0.86}
execute if score @s ap.animation matches 6 run function arenaproject:animation/deaths/balloon/inflate {a:2.02,b:1.55,c:2.28,d:1.75,y:-0.95}
execute if score @s ap.animation matches 6 run playsound entity.puffer_fish.blow_up player @a ~ ~ ~ 1.3 0.9
execute if score @s ap.animation matches 9 run function arenaproject:animation/deaths/balloon/inflate {a:1.8,b:1.8,c:2.04,d:2.04,y:-0.95}
execute if score @s ap.animation matches 11 run function arenaproject:animation/deaths/balloon/inflate {a:2.41,b:1.85,c:2.73,d:2.1,y:-1.04}
execute if score @s ap.animation matches 11 run playsound entity.puffer_fish.blow_up player @a ~ ~ ~ 1.3 1.1
execute if score @s ap.animation matches 14 run function arenaproject:animation/deaths/balloon/inflate {a:2.15,b:2.15,c:2.44,d:2.44,y:-1.04}
execute if score @s ap.animation matches 16 run function arenaproject:animation/deaths/balloon/inflate {a:2.8,b:2.15,c:3.18,d:2.44,y:-1.12}
execute if score @s ap.animation matches 16 run playsound entity.puffer_fish.blow_up player @a ~ ~ ~ 1.3 1.3
execute if score @s ap.animation matches 19 run function arenaproject:animation/deaths/balloon/inflate {a:2.5,b:2.5,c:2.84,d:2.84,y:-1.12}
execute if score @s ap.animation matches 22..38 store result score @s ap.temp2 run compute entity @s integer {type:"minecraft:mod",left:{type:"minecraft:score",score:"ap.animation",target:{type:"context",target:"this"},fallback:0},right:4}
execute if score @s ap.animation matches 22..38 if score @s ap.temp2 matches 2 run function arenaproject:animation/deaths/balloon/rise
execute if score @s ap.animation matches 40 run function arenaproject:animation/deaths/balloon/pop
execute if score @s ap.animation matches 42..72 store result score @s ap.temp2 run compute entity @s integer {type:"minecraft:mod",left:{type:"minecraft:score",score:"ap.animation",target:{type:"context",target:"this"},fallback:0},right:3}
execute if score @s ap.animation matches 42..72 if score @s ap.temp2 matches 0 run function arenaproject:animation/deaths/balloon/zig
execute if score @s ap.animation matches 75 store success score @s ap.temp run function arenaproject:animation/deaths/balloon/dash
execute if score @s ap.animation matches 75 if score @s ap.temp matches 1 run tag @s add death.bal_hit
execute if score @s ap.animation matches 75 unless entity @s[tag=death.bal_hit] run function arenaproject:animation/deaths/balloon/drop
execute if score @s ap.animation matches 79 if entity @s[tag=death.bal_hit] run function arenaproject:animation/deaths/balloon/smack
execute if score @s ap.animation matches 80 if entity @s[tag=death.bal_hit] run function arenaproject:animation/deaths/balloon/drop
execute if score @s ap.animation matches 87 run function arenaproject:animation/deaths/balloon/squeak
execute if score @s ap.animation matches 96.. run return run function arenaproject:animation/deaths/balloon/end

# Fischio che scende, ogni 2 tick, mentre si sgonfia
execute if score @s ap.animation matches 42..74 store result score @s ap.temp2 run compute entity @s integer {type:"minecraft:mod",left:{type:"minecraft:score",score:"ap.animation",target:{type:"context",target:"this"},fallback:0},right:2}
execute if score @s ap.animation matches 42..74 unless score @s ap.temp2 matches 0 run return 0
execute if score @s ap.animation matches 42..74 store result storage arenaproject:game_memory deathHead.pitch float 0.001 run compute entity @s integer {type:"minecraft:add",inputs:[3890,{type:"minecraft:mul",inputs:[-45,{type:"minecraft:score",score:"ap.animation",target:{type:"context",target:"this"},fallback:0}]}]}
execute if score @s ap.animation matches 42..74 run function arenaproject:animation/deaths/balloon/whistle with storage arenaproject:game_memory deathHead
execute if score @s ap.animation matches 42..74 run data remove storage arenaproject:game_memory deathHead
