####################################################################
## Chiamata da arenaproject:skills/list/ultimate/broodmother/init ##
## Esecutore: il marker | Posizione: i piedi del caster           ##
## Macro: i suoi data (ID)                                        ##
## Bersaglio (ap.ID del nemico) in ap.target, poi evocazione      ##
## (hitbox, vita a colpi) e ragno                                 ##
####################################################################

# Bersaglio del raycast
$execute store result score @s ap.target run scoreboard players get @a[tag=ultimate.skill_target.$(ID),limit=1] ap.ID
$tag @a remove ultimate.skill_target.$(ID)

# Hitbox (evocazione)
function arenaproject:summon/create with entity @s data

# Setup sull'evocazione appena creata
execute as @e[type=interaction,tag=summon.new,distance=..0.1,limit=1] run function arenaproject:skills/list/ultimate/broodmother/setup_mother

# Pulizia
scoreboard players reset @s
kill @s
