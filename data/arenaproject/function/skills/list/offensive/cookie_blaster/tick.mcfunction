scoreboard players add @s ap.temp 1
execute if function arenaproject:skills/auxiliary/wall_check run return run function arenaproject:skills/list/offensive/cookie_blaster/end
$execute if score @s ap.temp matches $(distance).. run return run function arenaproject:skills/list/offensive/cookie_blaster/end
function arenaproject:skills/auxiliary/targeting/search_damage_single with entity @s data