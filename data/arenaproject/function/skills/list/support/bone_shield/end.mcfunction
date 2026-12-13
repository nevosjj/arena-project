##################################################
## Chiamata da bone_shield/apply_on_hit (teschi ##
## finiti) || bone_shield/finder_timer (durata) ##
## Esecutore: il caster                         ##
## Macro: data del marker finder/ender (ID)     ##
## Unica fine dello scudo osseo                 ##
##################################################

# Ricarica
function arenaproject:skills/cooldowns/delayed/start {skillTYPE_txt:"support",hotbarIndex:2}

# Dati della cura per teschio (usati da bone_shield/apply_on_hit)
$data remove storage arenaproject:game_memory bone_shield.id$(ID)

# Resetta quantità teschi
scoreboard players reset @s ap.counter.support

# Resetta timer abilità
scoreboard players reset @s ap.duration.support

# Rimuovi tag generico
tag @s remove skill.bone_shield

# Rimuovi tutti i teschi rimasti
$execute as @e[type=block_display,tag=bone_shield.id$(ID),distance=..5] \
    at @s run function arenaproject:skills/list/support/bone_shield/destroy

# Rimuovi tag specifico dell'ID
$tag @s remove owner_$(ID).bone_shield

# Rimuovi difesa abilità e melee
scoreboard players reset @s ap.stat.ability_defense
scoreboard players reset @s ap.stat.melee_defense

# Feedback
playsound entity.skeleton.death player @a ~ ~ ~ 2 0.8
playsound block.respawn_anchor.deplete player @a ~ ~ ~ 2 1.4
particle white_smoke ~ ~1 ~ 0.5 0.5 0.5 0.05 100 force

# Marker di ricerca (colpo o fine durata)
kill @e[type=marker,distance=..3,limit=1,sort=nearest,tag=bone_shield.finder]
kill @e[type=marker,distance=..3,limit=1,sort=nearest,tag=bone_shield.ender]
