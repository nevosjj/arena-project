######################################################################
## Chiamata da arenaproject:skills/auxiliary/targeting/apply_damage ##
## Obbligatoria per ogni abilità che infligge danno.                ##
## Esecutore e posizione: il bersaglio | Macro: targetSource        ##
## Il ragno madre (poison:1b) avvelena, i figli no                  ##
######################################################################

execute if entity @s[tag=player_summon] run return 0

$execute if data storage arenaproject:game_memory targetSource{poison:1b} run function arenaproject:effects/poison/apply {duration:$(poisonDuration),source:$(ID)}
