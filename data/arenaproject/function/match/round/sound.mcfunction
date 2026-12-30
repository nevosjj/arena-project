#####################################################
## Chiamata da arenaproject:tick/match_stopwatches ##
## Ogni secondo: ticchettio e bossbar del timer.   ##
## A 5 secondi forza la scelta delle abilità       ##
#####################################################

# Feedback sonoro
execute as @a[predicate=arenaproject:in_arena] at @s run playsound block.lever.click ui @s ~ ~ ~ 1 1.9

# Reset
stopwatch restart arenaproject:match/sound

# Rimozione --timer
scoreboard players remove #match ap.counter 1

# Aggiornamento timer bossbar
execute store result bossbar arenaproject:match/timer value run scoreboard players get #match ap.counter

# Check che il timer non sia a 5 secondi, forzando la selezione randomica
execute if score #match ap.counter matches 5 run function arenaproject:match/round/low_timer