###############################################################################
## Chiamata da arenaproject:skills/list/offensive/crimson_fangs/visual/curve ##
## Macro: bezier.pos (x, y, z)                                               ##
## Polvere da cremisi a grigio scuro, più fumo                               ##
###############################################################################

$particle dust_color_transition{from_color:[0.863,0.078,0.235],to_color:[0.25,0.25,0.25],scale:1.0} $(x) $(y) $(z) 0 0 0 0 1 force
$particle smoke $(x) $(y) $(z) 0.02 0.02 0.02 0 1 force
