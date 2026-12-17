##################################################################
## Chiamata da arenaproject:skills/list/utility/cow_horde/place ##
## Esecutore: il marker | Posizione: il posto della mucca       ##
## Macro: yaw (direzione di marcia)                             ##
## Evocazione (hitbox, vita a colpi) + mucca baby visiva:       ##
## NoAI, muta, invulnerabile, senza loot. La mucca ha i tag     ##
## summon.part (cleanup) e summon.mob (sparisce senza           ##
## l'animazione di morte, arenaproject:summon/kill)             ##
##################################################################

# Hitbox (evocazione)
function arenaproject:summon/create with entity @s data

# Mucca
$summon cow ~ ~ ~ {NoAI:1b,Silent:1b,Invulnerable:1b,PersistenceRequired:1b,Age:-24000,DeathLootTable:"minecraft:empty",Rotation:[$(yaw)f,0f],Tags:["summon.part","summon.mob","cow_horde.cow"]}

# Setup sull'evocazione appena creata
execute as @e[type=interaction,tag=summon.new,distance=..0.1,limit=1] run function arenaproject:skills/list/utility/cow_horde/setup_cow with entity @s data
