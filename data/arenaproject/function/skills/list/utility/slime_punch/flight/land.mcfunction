########################################################
## Chiamata da slime_punch/flight/tick || flight/step ##
## Esecutore: il marker | Macro: i suoi data (victim) ##
## Fine del volo: via il rimbalzo                     ##
########################################################

$attribute @a[scores={ap.ID=$(victim)},limit=1] minecraft:bounciness modifier remove arenaproject:slime_punch/bounce
function arenaproject:skills/list/utility/slime_punch/kill
