########################################################################
## Chiamata da arenaproject:skills/list/support/stellar_favor/consume ##
## Esecutore: il caster (vivo)                                        ##
## Macro: game_memory players[].stellar (heal, name, playerName)      ##
########################################################################

$scoreboard players set @s ap.incoming_heal $(heal)
$function arenaproject:health/math/incoming_heal {name:"$(name)",playerName:"$(playerName)"}
