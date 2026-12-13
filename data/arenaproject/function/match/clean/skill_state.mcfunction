######################################################
## Chiamata da                                      ##
## arenaproject:match/events/new_round              ##
## arenaproject:match/end/cleanup                   ##
## Esecutore: un giocatore in partita               ##
## Azzera lo stato lasciato dalle abilità attive:   ##
## tag dinamici, tag di stato, rallentamenti,       ##
## scudo osseo. Non tocca i dati della selezione.   ##
######################################################

## Tag con ID (serve lo score ap.ID)
execute store result storage arenaproject:game_memory skill_state.ID int 1 run scoreboard players get @s ap.ID
function arenaproject:match/clean/macro_tags with storage arenaproject:game_memory skill_state
data remove storage arenaproject:game_memory skill_state

## Ricarica ritardata (abilità rimaste IN USO)
tag @s remove support.in_use
tag @s remove utility.in_use

## Scudo osseo
tag @s remove skill.bone_shield
scoreboard players reset @s ap.counter.support
scoreboard players reset @s ap.duration.support
scoreboard players reset @s ap.stat.ability_defense
scoreboard players reset @s ap.stat.melee_defense

## Effetti subiti
tag @s remove freeze_breath.slowed
tag @s remove magnetic_impulse.immobilized
tag @s remove lightning_strike.immobilized
tag @s remove switch.stunned
tag @s remove switch.stun_pending
scoreboard players reset @s ap.switch.counter
tag @s remove end_teleport.player
tag @s remove end_teleport.speed
scoreboard players reset @s ap.end_teleport.counter
tag @s remove flame_sword.energy
tag @s remove flame_sword.p0
tag @s remove flame_sword.p2
tag @s remove flame_sword.ring_skip
attribute @s minecraft:movement_speed modifier remove arenaproject:freeze_breath/slow
attribute @s minecraft:jump_strength modifier remove arenaproject:freeze_breath/jump_slow
attribute @s minecraft:jump_strength modifier remove arenaproject:lightning_strike/jump_slow
attribute @s minecraft:movement_speed modifier remove arenaproject:lightning_strike/slow
attribute @s minecraft:movement_speed modifier remove arenaproject:magnetic_impulse/immobilize
attribute @s minecraft:movement_speed modifier remove arenaproject:end_teleport/speed
attribute @s minecraft:jump_strength modifier remove arenaproject:magnetic_impulse/immobilize
attribute @s minecraft:movement_speed modifier remove arenaproject:switch/stun
attribute @s minecraft:jump_strength modifier remove arenaproject:switch/stun
