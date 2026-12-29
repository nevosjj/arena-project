#################################################################
## Chiamata da arenaproject:effects/poison/tick                ##
## Esecutore e posizione: il giocatore avvelenato              ##
## Un colpo di veleno: danno di abilità "Veleno" a nome di chi ##
## avvelena (statistiche, uccisione, barriera e chat come gli  ##
## altri danni), dritto in health/math/incoming_damage: niente ##
## difesa dalle abilità, damage vanilla né avviso "!!!"        ##
#################################################################

# Disarmo: guardia alzata, colpo annullato
execute if entity @s[tag=disarm.guard] unless data storage arenaproject:game_memory round{ended:1b} run return run function arenaproject:skills/list/utility/disarm/parry/poison

# Fonte (fallisce se chi avvelena non è più nella memoria della partita)
data modify storage arenaproject:game_memory damageFeedback set value {abilitySource:"Veleno"}
execute store result storage arenaproject:game_memory poison.source int 1 run scoreboard players get @s ap.effect.poison_source
function arenaproject:effects/poison/source with storage arenaproject:game_memory poison
data remove storage arenaproject:game_memory poison
execute unless data storage arenaproject:game_memory damageFeedback.playerName run return run data remove storage arenaproject:game_memory damageFeedback

# Danno
execute store result score @s ap.ability_damage run data get storage arenaproject:match_data mode.poisonDamage
scoreboard players operation @s ap.incoming_damage += @s ap.ability_damage

# Feedback sonoro
playsound entity.puffer_fish.flop player @a ~ ~ ~ 0.8 1.8
playsound entity.player.hurt player @a ~ ~ ~ 0.6 1.2

function arenaproject:health/math/incoming_damage with storage arenaproject:game_memory damageFeedback
