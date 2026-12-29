########################################################################
## Chiamata da arenaproject:skills/list/support/power_song/setup      ##
## Esecutore: un vivo della squadra, caster compreso                  ##
## Macro: duration, xpSpeed (percentuale), xpBonus, speed             ##
## Bonus XP: lo leggono experience/tick, gain, attack e combo.        ##
## Due canzoni nella stessa squadra non si sommano: riparte la durata ##
########################################################################

$scoreboard players set @s ap.power_song.time $(duration)
$scoreboard players set @s ap.power_song.speed $(xpSpeed)
$scoreboard players set @s ap.power_song.bonus $(xpBonus)

# Velocità (+speed) e niente knockback
attribute @s minecraft:movement_speed modifier remove arenaproject:power_song/speed
attribute @s minecraft:knockback_resistance modifier remove arenaproject:power_song/steady
attribute @s minecraft:explosion_knockback_resistance modifier remove arenaproject:power_song/steady
$attribute @s minecraft:movement_speed modifier add arenaproject:power_song/speed $(speed) add_multiplied_base
attribute @s minecraft:knockback_resistance modifier add arenaproject:power_song/steady 1 add_value
attribute @s minecraft:explosion_knockback_resistance modifier add arenaproject:power_song/steady 1 add_value

function arenaproject:health/auxiliary/actionbar
