########################################
## Chiamata da arenaproject:tick/main ##
########################################

# Energia passiva ferma (energy.paused, es. Sputo di seppia): il timer riprende da dove era. Il limite vale sempre
# Aumento timer (anche a 100: arenaproject:experience/gain conta lo scarto)
execute unless entity @s[tag=energy.paused] run scoreboard players add @s ap.experience_timer 1
# Canzone del Potere: tick in più (ap.power_song.speed, percentuale)
execute unless entity @s[tag=energy.paused] if score @s ap.power_song.time matches 1.. store result score @s ap.experience_timer run compute entity @s integer arenaproject:experience/xp/song/timer

# Controllo aumento energia
execute unless entity @s[tag=energy.paused] if score @s ap.experience_timer >= @s ap.experience_limit run function arenaproject:experience/gain

# Controllo limite
execute if score @s ap.experience_level matches 101.. run function arenaproject:experience/limit