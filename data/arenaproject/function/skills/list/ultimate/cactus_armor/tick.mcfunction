###############################################################
## Chiamata da arenaproject:tick/skills                      ##
## Esecutore e posizione: un giocatore con l'armatura attiva ##
## Durata, fiori, crescita e cactus che lo seguono.          ##
## Alla fine della durata le spine partono da sole; con la   ##
## morte o a round finito si perdono                         ##
###############################################################

execute if entity @s[tag=round.dead] run return run function arenaproject:skills/list/ultimate/cactus_armor/wither
execute if data storage arenaproject:game_memory round{ended:1b} run return run function arenaproject:skills/list/ultimate/cactus_armor/wither

scoreboard players remove @s ap.cactus.time 1
execute if score @s ap.cactus.time matches ..0 run return run function arenaproject:skills/list/ultimate/cactus_armor/burst

# Cactus dietro le spalle, che ondeggiano
tag @s add cactus_armor.current
execute store result storage arenaproject:game_memory cactus.bob float 0.004 run compute entity @s integer arenaproject:skills/cactus_armor/bob
function arenaproject:skills/list/ultimate/cactus_armor/follow with storage arenaproject:game_memory cactus
data remove storage arenaproject:game_memory cactus
tag @s remove cactus_armor.current

# Fiore, poi tasto rilasciato (cactus_armor.armed): da lì si può sparare
execute if score @s ap.cactus.hold matches 1.. run scoreboard players remove @s ap.cactus.hold 1
execute if entity @s[tag=cactus_armor.ready,tag=!cactus_armor.armed] if score @s ap.cactus.hold matches 0 run tag @s add cactus_armor.armed
execute if entity @s[tag=!cactus_armor.ready] if score @s ap.cactus.hold matches 0 run function arenaproject:skills/list/ultimate/cactus_armor/bloom

# Crescita ogni mezzo secondo
scoreboard players remove @s ap.cactus.pulse 1
execute if score @s ap.cactus.pulse matches ..0 run function arenaproject:skills/list/ultimate/cactus_armor/grow with storage arenaproject:ability_data/ultimate skills[{meta:{abilityName:"cactus_armor"}}].technical
