###################################################################
## La funzione annulla tutti i danni in caso il round sia finito ##
###################################################################

# Feedback
tellraw @s [{"text":"ᴅᴀɴɴᴏ","color":"gold","bold":true},{"text":" > ","color":"dark_gray","bold":false},{"text":"Annullato: il round è finito.","color":"gray","bold":false}]

# Pulizia
scoreboard players reset @s ap.melee_damage
scoreboard players reset @s ap.ability_damage
scoreboard players reset @s ap.incoming_damage
data remove storage arenaproject:game_memory damageFeedback