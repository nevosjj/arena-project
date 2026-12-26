###############################################################################
## Chiamata da arenaproject:summon/melee_hit                                 ##
## Esecutore e posizione: l'evocazione colpita | attaccante: summon.attacker ##
## Come contro un giocatore: il colpo consuma una carica e infligge il danno ##
## abilità (la morte dell'evocazione la controlla apply_damage)              ##
###############################################################################

tag @a[tag=summon.attacker] add damage.dealer
function arenaproject:skills/list/offensive/crimson_fangs/hit
tag @a[tag=damage.dealer] remove damage.dealer
