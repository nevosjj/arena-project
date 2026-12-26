##########################################################
## Chiamata da arenaproject:cmd (dialog)                ##
## /function arenaproject:admin/main/powerup_now        ##
## Annuncia subito una pozione (con la solita anteprima ##
## di powerupWarning secondi). Solo in combattimento e  ##
## se non ce n'è già una in arrivo o in campo. Vale     ##
## anche con le pozioni tolte (admin/main/no_powerups)  ##
## o in overtime: dopo, il ciclo non riparte            ##
## (powerup/logic/pick || despawn)                      ##
##########################################################

# Combattimento in corso
execute unless entity @a[tag=in_game,tag=energy.activated] run return run tellraw @s [{"text":"ᴀᴅᴍɪɴ","color":"dark_red","bold":true},{"text":" > ","color":"dark_gray","bold":false},{"text":"Il combattimento non è ancora iniziato.","color":"gray","bold":false}]
execute if data storage arenaproject:game_memory round{ended:1b} run return run tellraw @s [{"text":"ᴀᴅᴍɪɴ","color":"dark_red","bold":true},{"text":" > ","color":"dark_gray","bold":false},{"text":"Il round è già concluso.","color":"gray","bold":false}]

# Una pozione alla volta
execute if entity @e[type=marker,tag=powerup.brain] run return run tellraw @s [{"text":"ᴀᴅᴍɪɴ","color":"dark_red","bold":true},{"text":" > ","color":"dark_gray","bold":false},{"text":"C'è già una pozione in arrivo o in campo.","color":"gray","bold":false}]

# Tempi dell'anteprima (powerup/logic/start: con le pozioni tolte a inizio round non sono mai stati calcolati),
# poi niente attesa: annuncio subito
function arenaproject:powerup/logic/start
stopwatch remove arenaproject:powerup/cycle
execute in arenaproject:world run function arenaproject:powerup/logic/announce

# Feedback
tellraw @s [{"text":"ᴀᴅᴍɪɴ","color":"dark_red","bold":true},{"text":" > ","color":"dark_gray","bold":false},{"text":"Pozione in arrivo.","color":"gray","bold":false}]
