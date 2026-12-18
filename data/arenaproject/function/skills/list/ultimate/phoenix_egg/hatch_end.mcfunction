#####################################################################
## Chiamata da arenaproject:skills/list/ultimate/phoenix_egg/hatch ##
## Esecutore e posizione: l'evocazione                             ##
## Uovo schiuso: esplosione di lava e pulizia                      ##
#####################################################################

particle lava ~ ~0.7 ~ 0.3 0.3 0.3 0 25 force
particle flame ~ ~0.6 ~ 0.3 0.4 0.3 0.12 40 force
particle block{block_state:"minecraft:magma_block"} ~ ~0.6 ~ 0.3 0.4 0.3 0 30 force

function arenaproject:skills/list/ultimate/phoenix_egg/parts_kill
function arenaproject:summon/kill
