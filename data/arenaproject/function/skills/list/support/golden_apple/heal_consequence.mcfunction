####################################################################
## Chiamata da arenaproject:skills/auxiliary/targeting/apply_heal ##
## Esecutore e posizione: il giocatore curato (caster o alleato)  ##
####################################################################

# Feedback visivo per player trovato
execute at @s run function arenaproject:skills/list/support/golden_apple/visual

# Rimozione debuff
function arenaproject:skills/auxiliary/remove_debuff