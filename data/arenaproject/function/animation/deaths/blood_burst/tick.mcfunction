#############################################################
## Chiamata da arenaproject:animation/deaths/general/actor ##
## Esecutore e posizione: il marker                        ##
## 1, 11, 21 la testa sale e si gira (battito del cuore),  ##
## 26-35 il battito accelera, 36-39 trema, 40 esplode      ##
#############################################################

function arenaproject:animation/deaths/general/clock
execute if score @s ap.animation matches 1 run function arenaproject:animation/deaths/blood_burst/drift {y:0.35,v:0.5}
execute if score @s ap.animation matches 11 run function arenaproject:animation/deaths/blood_burst/drift {y:0.7,v:0.8}
execute if score @s ap.animation matches 21 run function arenaproject:animation/deaths/blood_burst/drift {y:1.05,v:1.1}
execute if score @s ap.animation matches 26 run playsound entity.warden.heartbeat player @a ~ ~ ~ 1.3 1.1
execute if score @s ap.animation matches 29 run playsound entity.warden.heartbeat player @a ~ ~ ~ 1.3 1.1
execute if score @s ap.animation matches 32 run playsound entity.warden.heartbeat player @a ~ ~ ~ 1.3 1.1
execute if score @s ap.animation matches 35 run playsound entity.warden.heartbeat player @a ~ ~ ~ 1.3 1.1
execute if score @s ap.animation matches 36..39 run function arenaproject:animation/deaths/blood_burst/shake
execute if score @s ap.animation matches 40.. positioned ~ ~1.05 ~ run function arenaproject:animation/deaths/blood_burst/burst

execute if score @s ap.animation matches 1..39 run particle reverse_portal ~ ~0.7 ~ 0.3 0.4 0.3 0 1 force
