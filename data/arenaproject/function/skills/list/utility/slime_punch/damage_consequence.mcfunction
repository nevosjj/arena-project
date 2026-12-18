######################################################################
## Chiamata da arenaproject:skills/auxiliary/targeting/apply_damage ##
## Obbligatoria per ogni abilità che infligge danno.                ##
## Esecutore e posizione: chi ha sbattuto | Macro: targetSource     ##
######################################################################

$function arenaproject:effects/stun/apply {duration:$(stun)}
