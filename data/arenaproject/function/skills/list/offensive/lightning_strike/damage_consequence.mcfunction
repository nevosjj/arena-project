# Feedback particellare
playsound entity.player.attack.strong player @a ~ ~ ~ 2 1.2
particle instant_effect{color:[1.0,0.0,0.0],power:1.0} ~ ~1 ~ 0 0 0 0.1 10 force

# Applicazione lentezza (solo giocatori)
execute unless entity @s[type=player] run return 0
tag @s add lightning_strike.immobilized
attribute @s minecraft:movement_speed modifier add arenaproject:lightning_strike/slow -1 add_multiplied_total
attribute @s minecraft:jump_strength modifier add arenaproject:lightning_strike/jump_slow -1 add_multiplied_total
$scoreboard players set @s ap.lightning_strike.counter $(duration)
