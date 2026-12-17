######################################################################
## Chiamata da arenaproject:skills/auxiliary/targeting/apply_damage ##
## Obbligatoria per ogni abilità che infligge danno.                ##
## Esecutore e posizione: il bersaglio | Macro: targetSource        ##
## Evocazioni nemiche: distrutte all'istante (la morte la           ##
## controlla apply_damage). Giocatori: stordimento                  ##
######################################################################

# Evocazioni
execute if entity @s[tag=player_summon] run return run scoreboard players set @s ap.summon.health 0

# Giocatori
$function arenaproject:effects/stun/apply {duration:$(stun)}
