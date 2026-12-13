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
stopwatch create arenaproject:match/map_editor/opening

# Feedback di testo
tellraw @a [{"text":"TIMER","color":"red","bold":false}, \
    {"text":" > ","color":"dark_gray","bold":true}, \
        {"text":" I cancelli aprono in 5s.","color":"gray","bold":false}]
title @a times 5 10 5
title @a title [{"text":" "}]
title @a subtitle [{"text":"Apertura in 5s","color":"red"}]

# Feedback sonoro
execute as @a[tag=in_game] at @s run playsound block.dispenser.dispense ui @s ~ ~ ~ 1 1.3

# Fine della selezione: dialog chiusi, trigger disabilitato, NPC rimossi
function arenaproject:selection/phase/stop

# Aggiornamento
bossbar add arenaproject:match/timer [{"text":"Apertura","color":"red"}]