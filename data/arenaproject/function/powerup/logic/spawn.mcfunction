##################################################################
## Chiamata da arenaproject:powerup/logic/preview               ##
## (arenaproject:powerup/incoming a powerupWarning secondi)     ##
## Fine dell'anteprima: il potenziamento appare e parte         ##
## arenaproject:powerup/life. Senza anteprima riparte l'attesa. ##
##################################################################

stopwatch remove arenaproject:powerup/incoming

# Anteprima sparita (non dovrebbe succedere): si ricomincia
execute unless entity @e[type=marker,tag=powerup.incoming] run return run stopwatch create arenaproject:powerup/cycle

# Comparsa
execute as @e[type=marker,tag=powerup.incoming,limit=1] at @s run function arenaproject:powerup/logic/appear with entity @s data
stopwatch create arenaproject:powerup/life
