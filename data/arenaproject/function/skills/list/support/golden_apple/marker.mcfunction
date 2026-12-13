# Assegnazione tag finder
tag @s add golden_apple.finder

# Marker range abilità
$summon marker ~ ~ ~ {Tags:[range.marker],data:{particles:damage_indicator,distance:$(range)}}
execute as @e[type=marker,limit=1,tag=range.marker,distance=..2] at @s run function arenaproject:skills/auxiliary/ability_range with entity @s data

# Ricerca 
function arenaproject:skills/auxiliary/targeting/search_heal \
    with entity @s data

# Cleanup
kill @s