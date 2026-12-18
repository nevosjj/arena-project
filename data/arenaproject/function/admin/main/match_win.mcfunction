##########################################################
## Chiamata da comando admin                            ##
## /function arenaproject:admin/main/match_win          ##
## Eseguita dal giocatore che deve vincere              ##
## Porta la squadra avversaria all'ultima vita e fa     ##
## morire i vivi: check_life chiama                     ##
## arenaproject:match/end/win. Senza avversari vivi la  ##
## partita si assegna subito (force_match)              ##
##########################################################

# Controlli
execute unless function arenaproject:admin/auxiliary/check run return fail

# Ultima vita (2 cuori vanilla = 1 round) a tutta la squadra avversaria e morte dei vivi
# max_health viene ripristinato da arenaproject:match/end/cleanup
scoreboard players operation #admin ap.teamID = @s ap.teamID
execute as @a[tag=in_game] unless score @s ap.teamID = #admin ap.teamID run attribute @s max_health base set 2
execute as @a[tag=in_game,tag=!round.dead] unless score @s ap.teamID = #admin ap.teamID at @s run function arenaproject:admin/auxiliary/force_death
# Anche chi sta rinascendo dall'Uovo di fenice (i comandi admin ignorano l'uovo)
execute as @a[tag=in_game,tag=phoenix_egg.rebirth] unless score @s ap.teamID = #admin ap.teamID at @s run function arenaproject:admin/auxiliary/force_death
scoreboard players reset #admin ap.teamID

# Nessun avversario vivo (squadra vuota, prove con pochi account): partita assegnata subito
execute unless data storage arenaproject:game_memory round{ended:1b} run function arenaproject:admin/auxiliary/force_match

# Feedback
tellraw @s [{"text":"ᴀᴅᴍɪɴ","color":"dark_red","bold":true},{"text":" > ","color":"dark_gray","bold":false},{"text":"Partita assegnata.","color":"gray","bold":false}]
