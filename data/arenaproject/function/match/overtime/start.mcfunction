###################################################
## Chiamato da arenaproject:match/overtime/check ##
## La funzione attiva il sistema di overtime     ##
###################################################

# Feedback in chat
$tellraw @a[predicate=arenaproject:in_arena] [{"text":"ᴏᴠᴇʀᴛɪᴍᴇ ","color":"dark_red","bold":true}, \
    {"text":" >","color":"dark_gray","bold":false}, \
        {"text":" +$(overtimeDamage)% ᴅᴀɴɴɪ ꜱᴜʙɪᴛɪ","color":"gray","bold":false}]

# Feedback titolo
title @a[predicate=arenaproject:in_arena] times 2 8 2
title @a[predicate=arenaproject:in_arena] title [{"text":""}]
title @a[predicate=arenaproject:in_arena] subtitle [{"text":"ᴏᴠᴇʀᴛɪᴍᴇ","color":"red","bold":true}]

# Feedback sonoro
execute as @a[predicate=arenaproject:in_arena] at @s run playsound entity.ghast.scream ui @s ~ ~ ~ 10 0

# Display
function arenaproject:match/display/overtime with storage arenaproject:match_data mode

# Anello
function arenaproject:match/overtime/ring/start

# Cielo: rosso, con la polvere nell'aria
function arenaproject:sky/overtime/start with storage arenaproject:sky map

# Aumento danno
$scoreboard players add #overtime ap.multiplier $(overtimeDamage)

# Potenziamenti: niente più comparse (quello in campo resta)
function arenaproject:powerup/logic/stop

# Registrazione: inizio overtime (timestamps)
function arenaproject:recording/timestamps/overtime

# Rimozione stopwatch
stopwatch remove arenaproject:match/overtime