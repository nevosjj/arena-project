########################################################
## Chiamata da arenaproject:admin/main/match_win      ##
## Esecutore: l'admin (giocatore vivo in partita)     ##
## Nessun avversario vivo: chiude il round con la     ##
## squadra dell'admin vincente e fa vincere subito la ##
## partita (arenaproject:match/end/win)               ##
########################################################

data modify storage arenaproject:game_memory round set value {ended:1b,closed:1b}
execute store result storage arenaproject:game_memory round.winner int 1 run scoreboard players get @s ap.teamID

scoreboard players operation #admin ap.teamID = @s ap.teamID
tag @a[tag=in_game] add round.loser
execute as @a[tag=in_game] if score @s ap.teamID = #admin ap.teamID run tag @s add round.winner
tag @a[tag=round.winner] remove round.loser
scoreboard players reset #admin ap.teamID

function arenaproject:match/end/win
