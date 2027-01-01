############################################################################################
## Chiamata da arenaproject:skills/auxiliary/targeting/apply_damage                       ##
## Esecutore: la hitbox colpita                                                           ##
## Macro: storage arenaproject:game_memory targetSource (playerName)                      ##
## Come arenaproject:health/types/ability_damage, senza notifica "!!!" né damage vanilla. ##
## La morte la controlla apply_damage DOPO la damage_consequence.                         ##
############################################################################################

# Danno puro (pure:1b nei data della fonte): niente difesa, Furia né Debolezza, come sui giocatori
execute if data storage arenaproject:game_memory targetSource{pure:1b} run tag @s add damage.pure

# Attaccante (statistiche post-partita in arenaproject:summon/incoming_damage)
$tag $(playerName) add summon.attacker

# Danno moltiplicato sulle evocazioni (summonMultiplier nei data della fonte, es. cow_horde)
execute if data storage arenaproject:game_memory targetSource.summonMultiplier store result score @s ap.temp run data get storage arenaproject:game_memory targetSource.summonMultiplier
execute if data storage arenaproject:game_memory targetSource.summonMultiplier run scoreboard players operation @s ap.ability_damage *= @s ap.temp

# Flusso danni
scoreboard players operation @s ap.incoming_damage += @s ap.ability_damage

# Difesa abilità dell'evocazione (summon/create)
execute unless entity @s[tag=damage.pure] if score @s ap.stat.ability_defense matches 1.. store result score @s ap.incoming_damage run compute entity @s integer arenaproject:health/damage/ability_defense

function arenaproject:summon/incoming_damage

# Pulizia
tag @s remove damage.pure
tag @a[tag=summon.attacker] remove summon.attacker
