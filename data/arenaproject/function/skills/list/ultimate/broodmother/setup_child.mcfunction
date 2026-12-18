#####################################################################
## Chiamata da arenaproject:skills/list/ultimate/broodmother/child ##
## Esecutore: il figlio appena creato | Posizione: il suo posto    ##
## Rotazione: la direzione del lancio | Macro: childLaunch         ##
## Stesso bersaglio della madre. Finché non tocca terra è in       ##
## lancio (tag broodmother.launch): niente tag player_summon       ##
## (non si colpisce), niente salti né colpi, scia colorata.        ##
## Il lancio non è un proiettile (niente Tornado)                  ##
#####################################################################

# Evocazione presa in carico
tag @s remove summon.new
tag @s remove player_summon
tag @s add broodmother.summon
tag @s add broodmother.child
tag @s add broodmother.launch
data modify entity @s data set from storage arenaproject:game_memory broodmother.child
scoreboard players operation @s ap.target = @e[type=interaction,tag=broodmother.dying,limit=1] ap.target

# Collegamento e ragno
function arenaproject:skills/list/ultimate/broodmother/link
function arenaproject:skills/list/ultimate/broodmother/spider with entity @s data

# Lancio
$function arenaproject:skills/list/ultimate/broodmother/launch {motion:$(childLaunch)}
tag @e[type=#arenaproject:skills/broodmother,tag=broodmother.this] remove broodmother.this
