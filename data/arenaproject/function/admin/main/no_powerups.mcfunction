########################################################
## Chiamata da comando admin                          ##
## /function arenaproject:admin/main/no_powerups      ##
## Toglie i potenziamenti per il resto della partita: ##
## quello in anteprima o in campo sparisce, i berserk ##
## attivi finiscono, e il ciclo non riparte più       ##
## (arenaproject:game_memory adminOff.powerups, letto ##
## da arenaproject:match/round/end_selection)         ##
########################################################

# Controllo partita in corso
execute unless entity @a[tag=in_game] run tellraw @s [{"text":"ᴀᴅᴍɪɴ","color":"dark_red","bold":true},{"text":" > ","color":"dark_gray","bold":false},{"text":"Nessuna partita in corso.","color":"gray","bold":false}]
execute unless entity @a[tag=in_game] run return fail

data modify storage arenaproject:game_memory adminOff.powerups set value 1b

# Ciclo, anteprima, potenziamento in campo e berserk
function arenaproject:powerup/logic/clean

tellraw @a[tag=in_game] [{"text":"ᴀᴅᴍɪɴ","color":"dark_red","bold":true},{"text":" > ","color":"dark_gray","bold":false},{"text":"Potenziamenti disattivati per questa partita.","color":"gray","bold":false}]
