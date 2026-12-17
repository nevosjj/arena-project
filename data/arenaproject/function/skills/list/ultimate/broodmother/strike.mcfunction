####################################################################
## Chiamata da arenaproject:skills/list/ultimate/broodmother/fly  ##
## Esecutore: l'evocazione in volo (tag broodmother.armed)        ##
## Posizione: 0.4 sotto i suoi piedi | Macro: i suoi data (range) ##
## Danneggia il giocatore nemico più vicino nel raggio            ##
## (ignoreSummons: niente evocazioni) e perde il colpo fino al    ##
## prossimo salto. Conseguenze in broodmother/damage_consequence  ##
####################################################################

$execute unless entity @a[tag=in_game,gamemode=!spectator,distance=..$(range)] run return fail

# Selezione
function arenaproject:skills/auxiliary/targeting/select_enemies_single with entity @s data
$execute unless entity @a[tag=target.selected,distance=..$(range)] run return run function arenaproject:skills/auxiliary/targeting/clear

# Colpo
tag @s remove broodmother.armed
$execute as @a[tag=target.selected,distance=..$(range)] run function arenaproject:skills/auxiliary/targeting/apply_damage with storage arenaproject:game_memory targetSource
function arenaproject:skills/auxiliary/targeting/clear

# Feedback sonoro
playsound entity.fox.bite hostile @a ~ ~ ~ 2 0
