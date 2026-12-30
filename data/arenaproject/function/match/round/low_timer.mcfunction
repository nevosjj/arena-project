# Bossbar timer
bossbar set arenaproject:match/timer name [{"text":"Apertura imminente!","color":"red"}]
bossbar set arenaproject:match/timer color red

# Settaggio del contatore nel caso venisse forzato (se scorre naturalmente queste non influenzano niente)
scoreboard players set #match ap.counter 5
bossbar set arenaproject:match/timer value 5

# Se c'è almeno un giocatore che NON ha selezionato tutte le abilità
execute unless score #match ap.temp = #match ap.player.amount as @a[tag=in_game,tag=!done_selecting] run function arenaproject:selection/insertion/select/random_pick
tag @a remove done_selecting

# Stopwatches
stopwatch remove arenaproject:match/first_timer
stopwatch create arenaproject:map/opening

# Feedback di testo
tellraw @a[predicate=arenaproject:in_arena] [{"text":"ᴛɪᴍᴇʀ","color":"red","bold":true}, \
    {"text":" > ","color":"dark_gray","bold":false}, \
        {"text":"I cancelli aprono in 5s.","color":"gray","bold":false}]
title @a[predicate=arenaproject:in_arena] times 5 10 5
title @a[predicate=arenaproject:in_arena] title [{"text":" "}]
title @a[predicate=arenaproject:in_arena] subtitle [{"text":"Apertura in 5s","color":"red"}]

# Feedback sonoro
execute as @a[tag=in_game] at @s run playsound block.dispenser.dispense ui @s ~ ~ ~ 1 1.3

# Fine della selezione: dialog chiusi, trigger disabilitato, NPC rimossi
function arenaproject:selection/phase/stop

# Aggiornamento
bossbar add arenaproject:match/timer [{"text":"Apertura","color":"red"}]