# Funzione che rimuove i debuff
scoreboard players set @s ap.freeze_breath.counter 0
execute if score @s ap.burning_breath.time matches 0.. run function arenaproject:skills/list/offensive/burning_breath/burn/end
execute if score @s ap.effect.immobilized matches 0.. run function arenaproject:effects/immobilize/end
execute if score @s ap.effect.stunned matches 0.. run function arenaproject:effects/stun/end
execute if score @s ap.effect.disarmed matches 0.. run function arenaproject:effects/disarm/end
execute if score @s ap.effect.poisoned matches 0.. run function arenaproject:effects/poison/end
execute if score @s ap.effect.slowed matches 0.. run function arenaproject:effects/slow/end
execute if score @s ap.effect.weakened matches 0.. run function arenaproject:effects/weakness/end
execute if entity @s[tag=in_game] run function arenaproject:health/auxiliary/actionbar