##########################################################
## Chiamata da arenaproject:cmd (dialog)                ##
## /function arenaproject:admin/main/low_health         ##
## Esecutore: un giocatore vivo in partita              ##
## Porta la sua vita alla soglia della vita bassa       ##
## (ap.pref.low_at, almeno 1 HP): parte la melodia      ##
## dell'avviso, se ce l'ha accesa nelle impostazioni    ##
##########################################################

execute unless entity @s[type=player,tag=in_game,tag=!round.dead] run return run tellraw @s [{"text":"ᴀᴅᴍɪɴ","color":"dark_red","bold":true},{"text":" > ","color":"dark_gray","bold":false},{"text":"Devi essere un giocatore vivo in partita.","color":"gray","bold":false}]

# Vita alla soglia. L'avviso si riarma: suona anche se la vita era già bassa (melody/low_check)
scoreboard players operation @s ap.stat.current_health = @s ap.pref.low_at
execute if score @s ap.stat.current_health matches ..0 run scoreboard players set @s ap.stat.current_health 1
scoreboard players reset @s ap.melody.low_done

# Aggiornamento display
function arenaproject:match/display/update
function arenaproject:health/auxiliary/actionbar

# Feedback
execute if score @s ap.pref.low_health matches 1 run return run tellraw @s [{"text":"ᴀᴅᴍɪɴ","color":"dark_red","bold":true},{"text":" > ","color":"dark_gray","bold":false},{"text":"Vita alla soglia della vita bassa.","color":"gray","bold":false}]
tellraw @s [{"text":"ᴀᴅᴍɪɴ","color":"dark_red","bold":true},{"text":" > ","color":"dark_gray","bold":false},{"text":"Vita alla soglia della vita bassa, ma l'avviso è spento nelle tue impostazioni.","color":"gray","bold":false}]
