## Operazione moltiplicatori
# Positivi
# Negativi

# Trasformazione danni
scoreboard players operation @s ap.incoming_damage += @s ap.melee_damage

## Operazione moltiplicatori
# Negativi (buff di chi subisce)
    # Difesa melee: danno assorbito (poststat) PRIMA di ridurre, poi ap.incoming_damage * max(0, 100 - ap.stat.melee_defense) / 100
execute if score @s ap.stat.melee_defense matches 1.. store result score @s ap.poststat.damage_halved run compute entity @s integer arenaproject:health/damage/melee_halved_total
execute if score @s ap.stat.melee_defense matches 1.. store result score @s ap.incoming_damage run compute entity @s integer arenaproject:health/damage/melee_defense

# Suoni del colpo (quelli d'attacco vanilla si tolgono al tick dopo: arenaproject:health/sounds/silence_attack)
function arenaproject:health/sounds/hit {sound:"item.spear.hit",pitch:0.78}
tag @s add hit.silence

# Immissione danni
data modify storage arenaproject:game_memory damageFeedback.abilitySource set value "null"
data modify storage arenaproject:game_memory damageFeedback.playerName set value "null"

# Funzione danni
function arenaproject:health/math/incoming_damage with storage arenaproject:game_memory damageFeedback

## Abilità che reagiscono al colpo (dopo il danno: la cura del teschio non va sprecata a vita piena)
# Scudo osseo: consuma un teschio e cura
execute if entity @s[tag=skill.bone_shield] unless data storage arenaproject:game_memory round{ended:1b} run function arenaproject:skills/list/support/bone_shield/marker
