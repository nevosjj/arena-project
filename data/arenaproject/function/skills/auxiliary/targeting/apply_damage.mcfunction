#######################################################################################################
## Chiamata da arenaproject:skills/auxiliary/targeting/search_damage(_single) e da freeze_breath/hit ##
## Esecutore: il bersaglio (giocatore o evocazione) | Posizione: il finder                           ##
## Macro: storage arenaproject:game_memory targetSource (data del finder)                            ##
#######################################################################################################

# Disarmo: guardia alzata, danno annullato (disarm.parried)
execute if entity @s[tag=disarm.guard] run function arenaproject:skills/list/utility/disarm/parry/ability

# Applicazione danno
$execute unless entity @s[tag=disarm.parried] run scoreboard players add @s ap.ability_damage $(power)

# Flusso danni (giocatori: con origine del danno | evocazioni: flusso dedicato)
execute if entity @s[type=player,tag=!disarm.parried] run function arenaproject:health/types/ability_damage with storage arenaproject:game_memory targetSource
execute if entity @s[tag=player_summon] run function arenaproject:summon/ability_damage with storage arenaproject:game_memory targetSource

# Effetti legati alle abilità (insieme ai visual)
# Il finder è raggiungibile con @e[tag=target.source]
# Le righe che valgono solo per i giocatori vanno protette con @s[type=player]
$execute at @s run function arenaproject:skills/list/$(abilityType)/$(abilityName)/damage_consequence with storage arenaproject:game_memory targetSource
tag @s remove disarm.parried

# Morte evocazione (dopo la consequence, che può ancora riferirsi a lei)
execute if entity @s[tag=player_summon] if score @s ap.summon.health matches ..0 run function arenaproject:summon/death
