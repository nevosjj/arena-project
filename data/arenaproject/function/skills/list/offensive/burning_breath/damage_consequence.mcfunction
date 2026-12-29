######################################################################
## Chiamata da arenaproject:skills/auxiliary/targeting/apply_damage ##
## Esecutore e posizione: il bersaglio                              ##
## Obbligatoria per ogni abilità che infligge danno.                ##
## targetSource.burn: colpo delle fiamme. Senza: danno iniziale     ##
######################################################################

# Danno iniziale
execute unless data storage arenaproject:game_memory targetSource{burn:1b} run particle ash ~ ~1 ~ 0.3 0.6 0.3 0 25 force
execute unless data storage arenaproject:game_memory targetSource{burn:1b} run return run playsound entity.player.hurt_on_fire player @a ~ ~ ~ 1.5 0.8

# Fiamme
playsound entity.player.hurt_on_fire player @a ~ ~ ~ 0.7 1.2
execute if entity @s[type=player] run function arenaproject:skills/list/offensive/burning_breath/burn/apply with storage arenaproject:game_memory targetSource
