######################################################################
## Chiamata da arenaproject:skills/list/utility/grapple/hook/attach ##
## Esecutore: il gancio | Macro: i suoi data (ID)                   ##
## Gira l'incudine come dice storage grapple_base.rotation          ##
######################################################################

$data modify entity @e[type=item_display,tag=grapple.anvil,scores={ap.ID=$(ID)},limit=1] transformation.left_rotation set from storage arenaproject:game_memory grapple_base.rotation
$data merge entity @e[type=item_display,tag=grapple.anvil,scores={ap.ID=$(ID)},limit=1] {start_interpolation:0,interpolation_duration:2}
