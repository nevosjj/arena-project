######################################################################
## Chiamata da arenaproject:skills/auxiliary/targeting/apply_damage ##
## Obbligatoria per ogni abilità che infligge danno.                ##
## Esecutore e posizione: il bersaglio | Macro: targetSource        ##
## Giocatori: stordimento. Evocazioni nemiche: niente, il danno     ##
## doppio (summonMultiplier) lo applica arenaproject:summon         ##
######################################################################

# Evocazioni
execute if entity @s[tag=player_summon] run return 0

# Giocatori
$function arenaproject:effects/stun/apply {duration:$(stun)}
