##################################################################
## Chiamata da comando admin                                    ##
## /function arenaproject:admin/main/change_skills (menu admin) ##
## Esecutore: un giocatore in partita                           ##
## Apre l'Hub della selezione in qualsiasi momento:             ##
## l'abilità vale da subito, l'item si aggiorna                 ##
## alla prossima ricarica. Chiudi termina il cambio             ##
##################################################################

# Giocatore in partita (serve la memoria abilità: ID e players[])
execute unless entity @s[type=player,tag=in_game] run return run tellraw @s [{"text":"ADMIN","color":"dark_red","bold":true},{"text":" > ","color":"dark_gray","bold":false},{"text":"Devi essere un giocatore in partita.","color":"gray","bold":false}]

# Durante la selezione normale basta aprire l'Hub
execute if entity @s[tag=selecting,tag=!selection.admin] at @s run return run function arenaproject:selection/dialog/pages/hub

# Cambio admin: selezione aperta solo per sé (arenaproject:selection/dialog/close la richiude)
tag @s add selecting
tag @s add selection.admin
scoreboard players enable @s ap.selection.nav
execute at @s run function arenaproject:selection/dialog/pages/hub
