scoreboard players remove @s ap.cooldown.ultimate_timer 1
execute if score @s ap.cooldown.ultimate_timer matches 0 run function arenaproject:skills/restore/ultimate
execute if score @s ap.pref.bar_cooldowns matches 2 if score @s ap.cooldown.ultimate_timer matches 1.. run function arenaproject:skills/cooldowns/glass {slot:3,type:"ultimate"}