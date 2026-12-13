# Ricariche--
execute as @a[tag=in_game,tag=utility_down] run function arenaproject:skills/cooldowns/utility
execute as @a[tag=in_game,tag=support_down] run function arenaproject:skills/cooldowns/support
execute as @a[tag=in_game,tag=ultimate_down] run function arenaproject:skills/cooldowns/ultimate

# Update del tempo sulla sidebar
function arenaproject:match/display/time/check

# Controllo colore overtime
execute if score #overtime ap.bool matches 1 run function arenaproject:match/events/overtime/neon with storage arenaproject:match_data/1v1 list.1v1

# Actionbar in-game
execute as @a[tag=in_game] run function arenaproject:health/auxiliary/actionbar

# Durata partita++
execute if score #match ap.bool matches 1 run scoreboard players add #match ap.match.duration 1

# Debug fame, toglierò quando il gioco sarà completo
execute as @a[tag=in_game] if score @s ap.stat.hunger matches ..19 run effect give @s saturation 1 0 true
