# Ottenimento gradi circonferenza
$scoreboard players set @s ap.temp $(count)
scoreboard players set @s ap.temp2 360
scoreboard players operation @s ap.temp2 /= @s ap.temp

# Inserimento score scudo.
$scoreboard players set @p ap.counter.support $(count)

# Inserimento difesa abilità (applicata da arenaproject:health/types/ability_damage).
$scoreboard players set @p ap.stat.ability_defense $(power)

# Inserimento difesa melee (applicata da arenaproject:health/types/melee_damage).
$scoreboard players set @p ap.stat.melee_defense $(meleePower)

# Dati per la cura per teschio (letti da bone_shield/apply_on_hit, il marker muore in recursion_end)
$data modify storage arenaproject:game_memory bone_shield.id$(ID) set value {heal:$(heal),name:"$(name)",playerName:"$(playerName)"}

# Inserimento durata.
$scoreboard players set @p ap.duration.support $(duration)

# Tag macro al giocatore per capire chi possiede lo scudo
function arenaproject:skills/auxiliary/set_owner with entity @s data

# Ottenimento nel data storage del marker
execute store result entity @s data.boneDegrees int 1.0 run scoreboard players get @s ap.temp2
data modify entity @s data.boneDegreesRot set value 0

# Chiamata di evocazione
scoreboard players reset @s ap.temp
function arenaproject:skills/list/support/bone_shield/recursion with entity @s data