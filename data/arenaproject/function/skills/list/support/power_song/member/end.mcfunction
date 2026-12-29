###############################################################
## Chiamata da power_song/member/{tick,stop} ||              ##
## phoenix_egg/reset || arenaproject:match/clean/skill_state ##
## Esecutore: il giocatore                                   ##
## Via bonus XP, velocità e resistenza al knockback          ##
###############################################################

scoreboard players reset @s ap.power_song.time
scoreboard players reset @s ap.power_song.speed
scoreboard players reset @s ap.power_song.bonus
attribute @s minecraft:movement_speed modifier remove arenaproject:power_song/speed
attribute @s minecraft:knockback_resistance modifier remove arenaproject:power_song/steady
attribute @s minecraft:explosion_knockback_resistance modifier remove arenaproject:power_song/steady
