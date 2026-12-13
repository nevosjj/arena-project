############################################################################################
## Chiamata da arenaproject:skills/auxiliary/targeting/apply_damage                       ##
## Esecutore: la hitbox colpita                                                           ##
## Macro: storage arenaproject:game_memory targetSource (playerName)                      ##
## Come arenaproject:health/types/ability_damage, senza notifica "!!!" né damage vanilla. ##
## La morte la controlla apply_damage DOPO la damage_consequence.                         ##
############################################################################################

# Attaccante (statistiche post-partita in arenaproject:health/summon/incoming_damage)
$tag $(playerName) add summon.attacker

# Flusso danni
scoreboard players operation @s ap.incoming_damage += @s ap.ability_damage
function arenaproject:health/summon/incoming_damage

# Pulizia
tag @a[tag=summon.attacker] remove summon.attacker
