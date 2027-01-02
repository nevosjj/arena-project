################################################################
## Chiamata da arenaproject:skills/list/utility/grapple/go    ##
## Esecutore: il gancio su un nemico                          ##
## Macro: i suoi data (ID, victim)                            ##
## Caster e nemico volano tutti e due sul punto a metà strada ##
## (grapple.dock). Chi non può essere respinto (resistenza al ##
## knockback piena) resta fermo: il punto è su di lui         ##
################################################################

# Guardia di Disarmo alzata: il gancio si spezza
$execute if entity @a[tag=in_game,tag=disarm.guard,scores={ap.ID=$(victim)}] run return run function arenaproject:skills/list/utility/grapple/snap with entity @s data

$execute store result score @s ap.temp2 run attribute @a[tag=in_game,scores={ap.ID=$(victim)},limit=1] minecraft:knockback_resistance get 100
execute if score @s ap.temp2 matches 100.. run tag @s add grapple.steady

# Arrivo
$execute at @a[tag=in_game,scores={ap.ID=$(victim)},limit=1] run summon marker ~ ~ ~ {Tags:["grapple.part","grapple.dock","grapple.new"]}
scoreboard players operation @e[type=marker,tag=grapple.dock,tag=grapple.new] ap.ID = @s ap.ID
$function arenaproject:skills/list/utility/grapple/launch/measure {ID:$(ID),player:$(ID)}
execute unless entity @s[tag=grapple.steady] as @e[type=marker,tag=grapple.dock,tag=grapple.new,limit=1] run function arenaproject:skills/list/utility/grapple/drag/middle
data remove storage arenaproject:game_memory grapple_flight
tag @e[type=marker,tag=grapple.dock,tag=grapple.new] remove grapple.new
scoreboard players set @s ap.counter 1000000

# Spinte
$function arenaproject:skills/list/utility/grapple/drag/launch {ID:$(ID),player:$(ID)}
$execute unless entity @s[tag=grapple.steady] run function arenaproject:skills/list/utility/grapple/drag/launch {ID:$(ID),player:$(victim)}
