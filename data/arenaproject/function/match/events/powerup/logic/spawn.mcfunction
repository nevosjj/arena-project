########################################################################
## Chiamata da arenaproject:match/events/powerup/logic/preview        ##
## (arenaproject:match/powerup/incoming a powerupWarning secondi)     ##
## Fine dell'anteprima: il potenziamento appare e parte               ##
## arenaproject:match/powerup/life. Senza anteprima riparte l'attesa. ##
########################################################################

stopwatch remove arenaproject:match/powerup/incoming

# Anteprima sparita (non dovrebbe succedere): si ricomincia
execute unless entity @e[type=marker,tag=powerup.incoming] run return run stopwatch create arenaproject:match/powerup/cycle

# Comparsa
execute as @e[type=marker,tag=powerup.incoming,limit=1] at @s run function arenaproject:match/events/powerup/logic/appear with entity @s data
stopwatch create arenaproject:match/powerup/life
