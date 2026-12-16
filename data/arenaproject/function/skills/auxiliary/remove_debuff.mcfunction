# Funzione che rimuove i debuff
scoreboard players set @s ap.freeze_breath.counter 0
execute if score @s ap.effect.immobilized matches 0.. run function arenaproject:effects/immobilize/end
execute if score @s ap.effect.stunned matches 0.. run function arenaproject:effects/stun/end
execute if entity @s[tag=in_game] run function arenaproject:health/auxiliary/actionbar