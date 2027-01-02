####################################################################
## Chiamata da arenaproject:skills/list/utility/grapple/hook/step ##
## Esecutore e posizione: il gancio, subito prima del blocco      ##
## Macro: x, y, z (il passo che lo ha fermato)                    ##
## Si pianta con la base contro il blocco e sceglie il punto      ##
## d'arrivo dei piedi (marker grapple.dock): sul pavimento, sotto ##
## al soffitto, o davanti al muro. Tag grapple.wall = muro        ##
####################################################################

tag @s add grapple.set
scoreboard players set @s ap.temp 0

# Da che parte è il blocco: pavimento o soffitto solo se ci si arriva in verticale
tag @s add grapple.wall
$execute unless block ~ ~$(y) ~ #arenaproject:skills/raycast run tag @s remove grapple.wall
execute if entity @s[tag=!grapple.wall] if score @s ap.motion.y1 matches 1.. run tag @s add grapple.ceiling

# Base dell'incudine verso il blocco
execute if entity @s[tag=!grapple.wall,tag=!grapple.ceiling] run data modify storage arenaproject:game_memory grapple_base.rotation set value [0f,0f,0f,1f]
execute if entity @s[tag=grapple.ceiling] run data modify storage arenaproject:game_memory grapple_base.rotation set value [1f,0f,0f,0f]
execute if entity @s[tag=grapple.wall] run data modify storage arenaproject:game_memory grapple_base.rotation set value [-0.7071f,0f,0f,0.7071f]
function arenaproject:skills/list/utility/grapple/hook/base with entity @s data
data remove storage arenaproject:game_memory grapple_base

# Arrivo
execute if entity @s[tag=!grapple.wall,tag=!grapple.ceiling] run summon marker ~ ~0.02 ~ {Tags:["grapple.part","grapple.dock","grapple.new"]}
execute if entity @s[tag=grapple.ceiling] run summon marker ~ ~-1.85 ~ {Tags:["grapple.part","grapple.dock","grapple.new"]}
$execute if entity @s[tag=grapple.wall] facing ~$(x) ~ ~$(z) positioned ^ ^ ^-0.32 run summon marker ~ ~-0.9 ~ {Tags:["grapple.part","grapple.dock","grapple.new"]}
scoreboard players operation @e[type=marker,tag=grapple.new,distance=..3] ap.ID = @s ap.ID
# Muro colpito in basso: i piedi salgono finché il corpo ci sta
execute as @e[type=marker,tag=grapple.new,distance=..3,limit=1] at @s if function arenaproject:skills/auxiliary/hitbox_check run tp @s ~ ~0.3 ~
execute as @e[type=marker,tag=grapple.new,distance=..3,limit=1] at @s if function arenaproject:skills/auxiliary/hitbox_check run tp @s ~ ~0.3 ~
execute as @e[type=marker,tag=grapple.new,distance=..3,limit=1] at @s if function arenaproject:skills/auxiliary/hitbox_check run tp @s ~ ~0.3 ~
tag @e[type=marker,tag=grapple.new,distance=..4] remove grapple.new

# Feedback
playsound block.anvil.land player @a ~ ~ ~ 1.2 1.4
playsound item.trident.hit_ground player @a ~ ~ ~ 2 0.7
playsound item.lead.tied player @a ~ ~ ~ 2 0.8
particle crit ~ ~ ~ 0.15 0.15 0.15 0.3 12 force

# Si può riattivare
function arenaproject:skills/list/utility/grapple/hook/attached with entity @s data
