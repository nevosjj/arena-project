###################################################################
## La funzione annulla tutti i danni in caso il round sia finito ##
###################################################################

# Feedback
tellraw @s [{"text":"DANNO ANNULLATO","color":"gold","bold":true}]

# Pulizia
scoreboard players reset @s ap.melee_damage
scoreboard players reset @s ap.ability_damage
scoreboard players reset @s ap.incoming_damage
data remove storage arenaproject:game_memory damageFeedback