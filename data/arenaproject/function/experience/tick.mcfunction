########################################
## Chiamata da arenaproject:tick/main ##
########################################

# Aumento timer (anche a 100: arenaproject:experience/gain conta lo scarto)
scoreboard players add @s ap.experience_timer 1

# Controllo aumento energia
execute if score @s ap.experience_timer >= @s ap.experience_limit run function arenaproject:experience/gain

# Controllo limite
execute if score @s ap.experience_level matches 101.. run function arenaproject:experience/limit