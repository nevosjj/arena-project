##########################################################
## Chiamata da arenaproject:cmd (dialog)                ##
## /function arenaproject:admin/main/overtime_now       ##
## Fa partire subito l'overtime del round (danno extra, ##
## anello, niente più pozioni). Solo in combattimento   ##
## e se non è già attivo (#overtime ap.bool)            ##
##########################################################

# Combattimento in corso
execute unless entity @a[tag=in_game,tag=energy.activated] run return run tellraw @s [{"text":"ᴀᴅᴍɪɴ","color":"dark_red","bold":true},{"text":" > ","color":"dark_gray","bold":false},{"text":"Il combattimento non è ancora iniziato.","color":"gray","bold":false}]
execute if data storage arenaproject:game_memory round{ended:1b} run return run tellraw @s [{"text":"ᴀᴅᴍɪɴ","color":"dark_red","bold":true},{"text":" > ","color":"dark_gray","bold":false},{"text":"Il round è già concluso.","color":"gray","bold":false}]

# Già attivo
execute if score #overtime ap.bool matches 1 run return run tellraw @s [{"text":"ᴀᴅᴍɪɴ","color":"dark_red","bold":true},{"text":" > ","color":"dark_gray","bold":false},{"text":"L'overtime è già attivo.","color":"gray","bold":false}]

# Overtime (toglie anche il suo stopwatch)
execute in arenaproject:world run function arenaproject:match/overtime/start with storage arenaproject:match_data mode
