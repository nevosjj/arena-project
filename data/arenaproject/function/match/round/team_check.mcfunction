##########################################################
## Chiamata da arenaproject:health/deaths/health        ##
## || arenaproject:lobby/on_leave                       ##
## Fine del round quando resta in vita una squadra sola ##
## (giocatori online, in_game, senza round.dead):       ##
## arenaproject:game_memory round {ended:1b, winner}    ##
## (winner = ap.teamID della squadra rimasta, 0 se non  ##
## resta nessuno), round.winner a tutta la squadra      ##
## vincente (anche ai suoi morti), round.loser agli     ##
## altri. Vite e pausa dopo l'animazione della morte:   ##
## arenaproject:match/round/check_life                  ##
##########################################################

# Round già finito
execute if data storage arenaproject:game_memory round{ended:1b} run return 0

# Una squadra ancora in vita (la prima trovata)
# Chi sta rinascendo (phoenix_egg.rebirth, Uovo di fenice) ha round.dead ma conta come vivo
scoreboard players set #alive ap.temp 0
execute as @a[tag=in_game,tag=phoenix_egg.rebirth,limit=1] run scoreboard players operation #alive ap.temp = @s ap.teamID
execute as @a[tag=in_game,tag=!round.dead,limit=1] run scoreboard players operation #alive ap.temp = @s ap.teamID

# C'è in vita anche un'altra squadra: il round continua
execute as @a[tag=in_game,tag=!round.dead] unless score @s ap.teamID = #alive ap.temp run return run scoreboard players reset #alive ap.temp

execute as @a[tag=in_game,tag=phoenix_egg.rebirth] unless score @s ap.teamID = #alive ap.temp run return run scoreboard players reset #alive ap.temp

# Round finito: da qui incoming_damage annulla tutti i danni
data modify storage arenaproject:game_memory round set value {ended:1b}
execute store result storage arenaproject:game_memory round.winner int 1 run scoreboard players get #alive ap.temp

# Squadra vincente e perdenti
tag @a[tag=in_game] add round.loser
execute as @a[tag=in_game] if score @s ap.teamID = #alive ap.temp run tag @s add round.winner
tag @a[tag=round.winner] remove round.loser
scoreboard players reset #alive ap.temp

# Cielo: lampo se era l'ultimo colpo della partita
execute as @a[tag=in_game,tag=round.loser] run function arenaproject:sky/last_hit
