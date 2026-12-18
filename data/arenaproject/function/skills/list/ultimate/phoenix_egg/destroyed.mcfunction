##############################################################
## Chiamata da arenaproject:summon/destroyed                ##
## Esecutore e posizione: l'evocazione (la hitbox la toglie ##
## arenaproject:summon/death)                               ##
## Uovo distrutto da colpi o abilità. Se il proprietario    ##
## stava rinascendo muore davvero, sotto l'uovo: la sua     ##
## uccisione è già nel registro (il colpo che lo ha ucciso) ##
##############################################################

# Feedback
playsound block.sniffer_egg.hatch player @a ~ ~ ~ 2 1
particle block{block_state:"minecraft:magma_block"} ~ ~0.6 ~ 0.3 0.4 0.3 0 30 force
particle block{block_state:"minecraft:white_terracotta"} ~ ~1 ~ 0.2 0.2 0.2 0 15 force
particle large_smoke ~ ~0.6 ~ 0.3 0.4 0.3 0.03 12 force

# Pezzi
function arenaproject:skills/list/ultimate/phoenix_egg/parts_kill

# Morte vera
execute unless entity @s[tag=phoenix_egg.hatching] run return 0
tag @s remove phoenix_egg.hatching
tag @s add phoenix_egg.broken
execute as @a[tag=phoenix_egg.rebirth] if score @s ap.ID = @e[type=interaction,tag=phoenix_egg.broken,limit=1] ap.ID positioned ~ ~-1 ~ run function arenaproject:health/deaths/health
tag @s remove phoenix_egg.broken
