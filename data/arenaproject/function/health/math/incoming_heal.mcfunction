# Round finito: niente cure (come arenaproject:health/regeneration/heal)
execute if data storage arenaproject:game_memory round{ended:1b} run return run scoreboard players reset @s ap.incoming_heal

# Ustione (Respiro ustionante): cure ridotte, prima del limite
execute if score @s ap.burning_breath.cut matches 1.. store result score @s ap.incoming_heal run compute entity @s integer arenaproject:health/heal/burned

# Limite: min(ap.incoming_heal, max_health - current_health) (arenaproject:health/heal/limited)
execute store result score @s ap.incoming_heal run compute entity @s integer arenaproject:health/heal/limited

# Applica la guarigione limitata
scoreboard players operation @s ap.stat.current_health += @s ap.incoming_heal

# Accumula cure istantanee ricevute (nette, dopo il limite)
scoreboard players operation @s ap.poststat.instant_heal_received += @s ap.incoming_heal

# Riepilogo del round (registro partite)
$execute if score @s ap.incoming_heal matches 1.. run function arenaproject:health/recap/heal/instant {who:"$(playerName)",what:"$(name)"}

# Feedback
$execute if score @s ap.incoming_heal matches 1.. if score @s ap.pref.chat_heal matches 1 run \
    tellraw @s [ \
    {"atlas":"minecraft:gui","sprite":"mob_effect/health_boost"},\
    {"text":" > ","color":"dark_gray","bold":false},\
    {"text":"+","color":"green","bold":false},\
    {"score":{objective:"ap.incoming_heal","name":"@s"},"color":"dark_green","bold":false},\
    {"text":" da ","color":"gray","bold":false},\
    {"text":"$(name) ","color":"white","bold":false},\
    {"text":" di ","color":"gray","bold":false},\
    {"text":"$(playerName)","color":"aqua","bold":false},\
    {"text":"!","color":"gray","bold":false},\
    ]

# Feedback in-game text_display
execute store result storage arenaproject:game_memory healFeedback.text int 1.0 run scoreboard players get @s ap.incoming_heal
execute if score @s ap.incoming_heal matches 1.. at @s run function arenaproject:health/texts/heal with storage arenaproject:game_memory healFeedback

# Aggiornamento sidebar
function arenaproject:match/display/update

# Aggiornamento actionbar
function arenaproject:health/auxiliary/actionbar

# Reset
data remove storage arenaproject:game_memory healFeedback
scoreboard players reset @s ap.incoming_heal