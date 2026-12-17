##############################################################
## Chiamata da arenaproject:animation/deaths/general/end    ##
## (esecutore: il morto) || arenaproject:lobby/on_leave     ##
## A round finito (arenaproject:match/round/team_check)     ##
## la squadra perdente (round.loser) perde una vita:        ##
## 2 cuori vanilla a ogni membro (vite di squadra).         ##
## Senza più vite fine partita, se no pausa. Una volta      ##
## sola per round (round.closed): in 2v2 i manichini        ##
## dei morti finiscono in momenti diversi                   ##
##############################################################

# Round ancora in corso (è morto un alleato, l'altro combatte ancora)
execute unless data storage arenaproject:game_memory round{ended:1b} run return 0
# Round già chiuso dall'animazione di un altro morto
execute if data storage arenaproject:game_memory round{closed:1b} run return 0
data modify storage arenaproject:game_memory round.closed set value 1b

# Una vita in meno ai perdenti: nuova vita in ap.player.hearts (la mette arenaproject:match/round/new)
execute as @a[tag=in_game,tag=round.loser] store result score @s ap.player.hearts run attribute @s max_health base get
scoreboard players remove @a[tag=in_game,tag=round.loser] ap.player.hearts 2

# Squadra senza più vite: fine partita
execute if entity @a[tag=in_game,tag=round.loser,scores={ap.player.hearts=..0}] run return run function arenaproject:match/end/win

# Altrimenti pausa e nuovo round
function arenaproject:match/round/pause
