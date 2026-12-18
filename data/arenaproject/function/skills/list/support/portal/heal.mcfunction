################################################################
## Chiamata da arenaproject:skills/list/support/portal/travel ##
## Esecutore e posizione: il giocatore appena tornato         ##
## Macro: power (HP al secondo), duration, name, playerName   ##
## Cura istantanea per il tempo in cui il portale è rimasto   ##
## aperto, al tick (provider arenaproject:skills/portal/heal) ##
################################################################

$data modify storage arenaproject:game_memory portal_heal set value {power:$(power),duration:$(duration)}
execute store result score @s ap.incoming_heal run compute entity @s integer arenaproject:skills/portal/heal
data remove storage arenaproject:game_memory portal_heal
$function arenaproject:health/math/incoming_heal {name:"$(name)",playerName:"$(playerName)"}
