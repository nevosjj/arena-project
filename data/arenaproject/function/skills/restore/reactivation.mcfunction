#####################################################################
## Chiamata dalla init delle abilità a riattivazione (es. portal)  ##
## Esecutore: il caster                                            ##
## Macro: itemIndex, itemDye, itemNameColor, skillTYPE_txt         ##
## (gli stessi valori di arenaproject:skills/restore/<tipo>)       ##
## Rimette l'oggetto dell'abilità al posto del vetro IN USO, con   ##
## scritto "NOME RIATTIVAZIONE". Da qui il tasto richiama          ##
## skills/activations/types/<tipo>, che deve smistarlo all'abilità ##
#####################################################################

execute store result storage arenaproject:game_memory temporary.restore.ID int 1 run scoreboard players get @s ap.ID
$data modify storage arenaproject:game_memory temporary.restore merge value {itemIndex:"$(itemIndex)",itemDye:"$(itemDye)",itemNameColor:"$(itemNameColor)",skillTYPE_txt:"$(skillTYPE_txt)"}
function arenaproject:skills/restore/extract with storage arenaproject:game_memory temporary.restore
function arenaproject:skills/restore/reactivation_name with storage arenaproject:game_memory temporary.restore
function arenaproject:skills/restore/item_info with storage arenaproject:game_memory temporary.restore
data remove storage arenaproject:game_memory temporary.restore
