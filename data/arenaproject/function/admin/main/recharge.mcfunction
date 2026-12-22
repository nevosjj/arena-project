######################################################
## Chiamata da arenaproject:cmd (dialog)            ##
## /function arenaproject:admin/main/recharge       ##
## Una volta sola: le ricariche in corso finiscono  ##
## al tick dopo, per tutti i giocatori in partita.  ##
## Le prossime durano come sempre (per farle corte  ##
## fino alla fine: admin/main/low_cost)             ##
######################################################

# Controllo partita in corso
execute unless entity @a[tag=in_game] run return run tellraw @s [{"text":"ᴀᴅᴍɪɴ","color":"dark_red","bold":true},{"text":" > ","color":"dark_gray","bold":false},{"text":"Nessuna partita in corso.","color":"gray","bold":false}]

# Ricariche in corso (come in admin/main/low_cost)
execute as @a[tag=in_game] if score @s ap.cooldown.utility_timer matches 2.. run scoreboard players set @s ap.cooldown.utility_timer 1
execute as @a[tag=in_game] if score @s ap.cooldown.support_timer matches 2.. run scoreboard players set @s ap.cooldown.support_timer 1
execute as @a[tag=in_game] if score @s ap.cooldown.ultimate_timer matches 2.. run scoreboard players set @s ap.cooldown.ultimate_timer 1

# Feedback
tellraw @s [{"text":"ᴀᴅᴍɪɴ","color":"dark_red","bold":true},{"text":" > ","color":"dark_gray","bold":false},{"text":"Ricariche completate.","color":"gray","bold":false}]
