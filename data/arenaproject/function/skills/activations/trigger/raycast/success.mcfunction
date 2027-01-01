###########################################################################
## Chiamata da arenaproject:skills/activations/trigger/raycast/recursion ##
## Esecutore e posizione: il raycast, arrivato sul nemico                ##
## Macro: i suoi data (ID, skillTYPE_txt)                                ##
## Segna come bersaglio il più vicino tra i nemici trovati da            ##
## recursion (condition.enemy: niente alleati né spettatori)             ##
###########################################################################

data remove storage arenaproject:game_memory temporary.condition
$tag @p[tag=$(skillTYPE_txt).condition.user_$(ID)] remove $(skillTYPE_txt).condition.user_$(ID)
$tag @a[tag=condition.enemy,sort=nearest,limit=1] add $(skillTYPE_txt).skill_target.$(ID)
tag @a[tag=condition.enemy] remove condition.enemy
kill @s
