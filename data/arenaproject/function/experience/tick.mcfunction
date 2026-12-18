########################################
## Chiamata da arenaproject:tick/main ##
########################################

# Energia passiva ferma (energy.paused, es. Sputo di seppia): il timer riprende da dove era. Il limite vale sempre
# Aumento timer (anche a 100: arenaproject:experience/gain conta lo scarto)
execute unless entity @s[tag=energy.paused] run scoreboard players add @s ap.experience_timer 1

# Controllo aumento energia
execute unless entity @s[tag=energy.paused] if score @s ap.experience_timer >= @s ap.experience_limit run function arenaproject:experience/gain

# Controllo limite
execute if score @s ap.experience_level matches 101.. run function arenaproject:experience/limit