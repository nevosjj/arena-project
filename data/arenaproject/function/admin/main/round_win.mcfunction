######################################################
## Chiamata da comando admin                        ##
## /function arenaproject:admin/main/round_win      ##
## Eseguita dal giocatore che deve vincere          ##
## Fa morire gli avversari vivi (tutta la squadra)  ##
## col flusso normale. Senza avversari vivi il      ##
## round si assegna subito (force_round)            ##
## (animazione -> check_life -> round/partita)      ##
######################################################

# Controlli
execute unless function arenaproject:admin/auxiliary/check run return fail

# Morte degli avversari vivi (l'ultimo chiude il round)
scoreboard players operation #admin ap.teamID = @s ap.teamID
execute as @a[tag=in_game,tag=!round.dead] unless score @s ap.teamID = #admin ap.teamID at @s run function arenaproject:admin/auxiliary/force_death
# Anche chi sta rinascendo dall'Uovo di fenice (i comandi admin ignorano l'uovo)
execute as @a[tag=in_game,tag=phoenix_egg.rebirth] unless score @s ap.teamID = #admin ap.teamID at @s run function arenaproject:admin/auxiliary/force_death
scoreboard players reset #admin ap.teamID

# Nessun avversario vivo (squadra vuota, prove con pochi account): round assegnato subito
execute unless data storage arenaproject:game_memory round{ended:1b} run function arenaproject:admin/auxiliary/force_round

# Feedback
tellraw @s [{"text":"ᴀᴅᴍɪɴ","color":"dark_red","bold":true},{"text":" > ","color":"dark_gray","bold":false},{"text":"Round assegnato.","color":"gray","bold":false}]
