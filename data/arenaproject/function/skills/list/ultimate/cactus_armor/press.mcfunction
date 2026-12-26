#################################################################
## Chiamata da arenaproject:skills/activations/types/ultimate  ##
## (a ogni tick in cui il tasto è premuto)                     ##
## Esecutore e posizione: il giocatore con l'armatura attiva   ##
## Riattivazione: spara le spine, se il fiore è sbocciato e il ##
## tasto è stato rilasciato dopo                               ##
#################################################################

advancement revoke @s only arenaproject:skills/ultimate

# Fiore non ancora sbocciato
execute unless entity @s[tag=cactus_armor.ready] run return fail

# È ancora la pressione di prima
execute unless entity @s[tag=cactus_armor.armed] run return run scoreboard players set @s ap.cactus.hold 5

# Round finito: l'armatura si toglie al prossimo tick
execute if data storage arenaproject:game_memory round{ended:1b} run return fail

function arenaproject:skills/list/ultimate/cactus_armor/burst
function arenaproject:head_text/ability {type:"ultimate",name:"cactus_armor",entry:"display.recast"}
