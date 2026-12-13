################################################
## Chiamato da arenaproject:root/ticks/skills ##
################################################

# temp++
scoreboard players add @s ap.temp 1

# Controllo
$execute if score @s ap.temp matches $(charge) run function arenaproject:skills/list/utility/switch/end with entity @s data

# Feedback sonoro
function arenaproject:skills/auxiliary/sound with entity @s data

# Feedback particellare (utente)
$execute at @a[limit=1,sort=nearest,tag=switch_user.$(ID)] run particle smoke ~ ~1 ~ 0.5 0.5 0.5 0 1 force

# Feedback particellare (bersaglio)
$execute at @a[limit=1,sort=nearest,tag=switch_target.$(ID)] run particle firework ~ ~1 ~ 0.5 0.5 0.5 0 1 force

# Scia di scambio (ogni 2 tick)
scoreboard players add @s ap.temp2 1
execute if score @s ap.temp2 matches 2.. run function arenaproject:skills/list/utility/switch/chain with entity @s data
