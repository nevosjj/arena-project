####################################################################
## Chiamata da arenaproject:powerup/types/ice/hit                 ##
## Esecutore: il giocatore indebolito                             ##
## Macro: power, duration (come apply), source (nome della fonte) ##
## Debolezza che non si somma con sé stessa: sostituisce la voce  ##
## della stessa fonte. Con le altre fonti si somma                ##
####################################################################

# Favore Stellare: una stella annulla l'effetto
execute if entity @s[tag=stellar_favor.active] run return run function arenaproject:skills/list/support/stellar_favor/absorb

$data modify storage arenaproject:game_memory weakness.new set value {power:$(power),duration:$(duration),source:"$(source)"}
$data modify storage arenaproject:game_memory weakness.source set value "$(source)"
execute store result storage arenaproject:game_memory weakness.now int 1 run time query gametime
data modify storage arenaproject:game_memory weakness.new.end set compute default integer arenaproject:effects/weakness/end

execute store result storage arenaproject:game_memory weakness.ID int 1 run scoreboard players get @s ap.ID
function arenaproject:effects/weakness/forget_source with storage arenaproject:game_memory weakness
function arenaproject:effects/weakness/add with storage arenaproject:game_memory weakness
function arenaproject:effects/weakness/refresh
