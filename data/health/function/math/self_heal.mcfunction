# Operazione
scoreboard players operation @s ap.stat.current_health += @s ap.incoming_heal

# Non superare il limite
execute if score @s ap.stat.current_health > @s ap.stat.max_health run scoreboard players operation @s ap.stat.current_health = @s ap.stat.max_health

# Reset
scoreboard players reset @s ap.incoming_heal