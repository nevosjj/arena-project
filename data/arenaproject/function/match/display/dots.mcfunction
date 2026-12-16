#############################################################
## Chiamata da arenaproject:match/display/update || dead   ##
## Esecutore: il giocatore                                 ##
## Prepara i pallini dei round vinti in game_memory        ##
## sidebarDots: won (stringa di ●, tanti quanti            ##
## ap.round.wins) e left (stringa di ○, fino a             ##
## #round_target ap.counter). Si usano come macro          ##
## (arenaproject:match/display/row || row_dead)            ##
#############################################################

data modify storage arenaproject:game_memory sidebarDots set value {won:"",left:""}
scoreboard players operation #dots ap.temp = @s ap.round.wins
scoreboard players operation #dots_left ap.temp = #round_target ap.counter
scoreboard players operation #dots_left ap.temp -= @s ap.round.wins
function arenaproject:match/display/dots_won
function arenaproject:match/display/dots_left
scoreboard players reset #dots ap.temp
scoreboard players reset #dots_left ap.temp
