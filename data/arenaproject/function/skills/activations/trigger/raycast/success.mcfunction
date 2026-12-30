###########################################################################
## Chiamata da arenaproject:skills/activations/trigger/raycast/recursion ##
## Esecutore e posizione: il raycast, arrivato sul nemico                ##
## Macro: i suoi data (ID, skillTYPE_txt)                                ##
## Segna il bersaglio con lo stesso filtro di recursion: niente          ##
## spettatori, che possono stare davanti al nemico                       ##
###########################################################################

data remove storage arenaproject:game_memory temporary.condition
$tag @p[tag=$(skillTYPE_txt).condition.user_$(ID)] remove $(skillTYPE_txt).condition.user_$(ID)
$tag @a[distance=..1.5,limit=1,sort=nearest,tag=in_game,gamemode=!spectator,tag=!$(skillTYPE_txt).condition.user_$(ID)] add $(skillTYPE_txt).skill_target.$(ID)
kill @s
