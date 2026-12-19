##########################################################
## Chiamata da arenaproject:match/stand/mannequin       ##
## Macro: arenaproject:stand args (x, name)             ##
## Mannequin del vincitore con la sua skin (profilo dal ##
## nome), Invulnerable:                                 ##
## le esplosioni dei fuochi fanno danno alle entità     ##
##########################################################

$summon mannequin $(x) 8 24.5 {profile:"$(name)",Tags:["ap.stand.winner"],Rotation:[0f,0f],Invulnerable:1b,Silent:1b,immovable:1b,NoGravity:1b,hide_description:1b}
