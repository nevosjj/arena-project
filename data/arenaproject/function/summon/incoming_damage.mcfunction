##################################################################################################
## Chiamata da arenaproject:summon/melee_hit e arenaproject:summon/ability_damage               ##
## Esecutore: la hitbox colpita                                                                 ##
## Annulla a round finito, applica l'overtime, testo danno, scala ap.summon.health.             ##
## Col tag summon.hits ogni istanza di danno (> 0) vale 1 colpo, senza bonus.                   ##
## Poi chiama arenaproject:skills/list/<abilityType>/<abilityName>/hit_feedback (suono custom). ##
##################################################################################################

# Round finito: danno annullato
execute if data storage arenaproject:game_memory round{ended:1b} run return run function arenaproject:health/math/nullify

# Anti-camp: riparte da zero solo per chi colpisce
execute as @a[tag=summon.attacker] run function arenaproject:match/anticamp/reset

# Danno puro (damage.pure, da arenaproject:summon/ability_damage): solo l'overtime lo cambia
# Berserk dell'attaccante (tag summon.attacker, melee e abilità): ap.incoming_damage * (100 + bonus) / 100
execute if entity @s[tag=!summon.hits,tag=!damage.pure] if entity @a[tag=summon.attacker,tag=powerup.berserk] store result score @s ap.incoming_damage run compute entity @s integer arenaproject:health/damage/berserk

# Debolezza dell'attaccante: danni ridotti (almeno 1)
tag @s add weakness.victim
execute if entity @s[tag=!summon.hits,tag=!damage.pure] if score @s ap.incoming_damage matches 1.. as @a[tag=summon.attacker,scores={ap.effect.weakness=1..},limit=1] run function arenaproject:effects/weakness/reduce
tag @s remove weakness.victim

# Moltiplicatore overtime: ap.incoming_damage * (100 + #overtime ap.multiplier) / 100
execute if entity @s[tag=!summon.hits] store result score @s ap.incoming_damage run compute entity @s integer arenaproject:health/damage/overtime

# Vita a colpi: un'istanza di danno = 1 colpo
execute if entity @s[tag=summon.hits] if score @s ap.incoming_damage matches 1.. run scoreboard players set @s ap.incoming_damage 1
# Fonte con summonMultiplier (es. cow_horde): vale più colpi
execute if entity @s[tag=summon.hits] if score @s ap.incoming_damage matches 1 if score @s ap.ability_damage matches 1.. if data storage arenaproject:game_memory targetSource.summonMultiplier store result score @s ap.incoming_damage run data get storage arenaproject:game_memory targetSource.summonMultiplier

## Statistiche post-partita (danno netto, dopo l'overtime)
# Vita tolta davvero, per le statistiche: l'eccesso dell'ultimo colpo non conta
scoreboard players operation #taken ap.temp = @s ap.incoming_damage
scoreboard players operation #taken ap.temp < @s ap.summon.health

# Attaccante: tag summon.attacker (arenaproject:summon/melee || arenaproject:summon/ability_damage)
scoreboard players operation @a[tag=summon.attacker] ap.poststat.summon_damage_inflicted += #taken ap.temp
execute if score @s ap.melee_damage matches 1.. run scoreboard players operation @a[tag=summon.attacker] ap.poststat.melee_inflicted += #taken ap.temp
execute if score @s ap.ability_damage matches 1.. run scoreboard players operation @a[tag=summon.attacker] ap.poststat.ability_inflicted += #taken ap.temp
scoreboard players reset #taken ap.temp

# Feedback in-game text_display
execute store result storage arenaproject:game_memory damageFeedback.text int 1.0 run scoreboard players get @s ap.incoming_damage
execute at @s run function arenaproject:health/texts/damage with storage arenaproject:game_memory damageFeedback

# Rimozione
scoreboard players operation @s ap.summon.health -= @s ap.incoming_damage

# Indicatore HP
function arenaproject:summon/health_display

# Reset
data remove storage arenaproject:game_memory damageFeedback
scoreboard players reset @s ap.melee_damage
scoreboard players reset @s ap.ability_damage
scoreboard players reset @s ap.incoming_damage

# Feedback custom dell'evocazione: arenaproject:skills/list/<abilityType>/<abilityName>/hit_feedback
execute at @s run function arenaproject:summon/hit with entity @s data
