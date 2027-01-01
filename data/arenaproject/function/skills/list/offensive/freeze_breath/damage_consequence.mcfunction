# Feedback particellare
particle block{block_state:"minecraft:packed_ice"} ~ ~1 ~ 0.2 0.6 0.2 0.1 45 force

# Feedback sonoro
playsound entity.player.attack.crit player @a ~ ~ ~ 2 0

# Aggiunta tag (anche alle evocazioni, per non colpirle più volte)
$tag @s add freeze_breath_$(ID).victim

# Morto per questo stesso colpo: niente effetto
execute if entity @s[tag=round.dead] run return 0

# Disarmo: colpo parato, niente effetto
execute if entity @s[tag=disarm.parried] run return 0

# Favore Stellare: una stella annulla l'effetto
execute if entity @s[tag=stellar_favor.active] run return run function arenaproject:skills/list/support/stellar_favor/absorb

# Applicazione lentezza e forza del salto ridotta (solo giocatori)
tag @s[type=player] add freeze_breath.slowed
$execute if entity @s[type=player] run attribute @s minecraft:movement_speed modifier add arenaproject:freeze_breath/slow -0.$(slow) add_multiplied_base
$execute if entity @s[type=player] run attribute @s minecraft:jump_strength modifier add arenaproject:freeze_breath/jump_slow -0.$(jumpSlow) add_multiplied_base
$execute if entity @s[type=player] run scoreboard players set @s ap.freeze_breath.counter $(duration)
execute if entity @s[type=player] run function arenaproject:health/auxiliary/actionbar
