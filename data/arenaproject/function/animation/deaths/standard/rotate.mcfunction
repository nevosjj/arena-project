################################################################
## Chiamata da animation/deaths/standard/tick, ogni 2 tick    ##
## Esecutore: la testa                                        ##
## A terra rotola nella direzione in cui va, e quando è quasi ##
## ferma si raddrizza. In volo gira sul suo asse              ##
################################################################

execute store result score @s ap.temp2 run compute entity @s integer arenaproject:animation/head/ground_speed
execute if entity @s[nbt={OnGround:1b}] if score @s ap.temp2 matches ..25 run return run function arenaproject:animation/deaths/standard/settle
execute if entity @s[nbt={OnGround:1b}] run function arenaproject:animation/deaths/standard/roll
function arenaproject:animation/deaths/standard/spin
