#########################################################
## Chiamata da arenaproject:admin/main/round_win       ##
## Esecutore: l'admin (giocatore vivo in partita)      ##
## Nessun avversario vivo: chiude il round come        ##
## arenaproject:match/round/team_check, con la squadra ##
## dell'admin vincente, poi check_life (vite e pausa)  ##
## senza aspettare animazioni                          ##
#########################################################

data modify storage arenaproject:game_memory round set value {ended:1b}
execute store result storage arenaproject:game_memory round.winner int 1 run scoreboard players get @s ap.teamID

scoreboard players operation #admin ap.teamID = @s ap.teamID
tag @a[tag=in_game] add round.loser
execute as @a[tag=in_game] if score @s ap.teamID = #admin ap.teamID run tag @s add round.winner
tag @a[tag=round.winner] remove round.loser
scoreboard players reset #admin ap.teamID

function arenaproject:match/round/check_life
