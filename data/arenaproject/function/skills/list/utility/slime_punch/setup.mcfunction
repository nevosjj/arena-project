###################################################################
## Chiamata da arenaproject:skills/list/utility/slime_punch/init ##
## Esecutore: il caster | Macro: data del marker                 ##
## (duration, knockback, growth)                                 ##
## Durata in tick: ap.duration.utility                           ##
###################################################################

$scoreboard players set @s ap.duration.utility $(duration)

# Spinta extra: la dà il gioco quando il colpo va a segno
tag @s remove slime_punch.spent
attribute @s minecraft:attack_knockback modifier remove arenaproject:slime_punch/knockback
$attribute @s minecraft:attack_knockback modifier add arenaproject:slime_punch/knockback $(knockback) add_value

# Dimensione
attribute @s minecraft:scale modifier remove arenaproject:slime_punch/growth
$attribute @s minecraft:scale modifier add arenaproject:slime_punch/growth $(growth) add_multiplied_base
