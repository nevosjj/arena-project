#############################################################################
## Chiamata da arenaproject:skills/list/offensive/melon_cannon/slice/spawn ##
## Esecutore e posizione: la fetta | Rotazione: il melone                  ##
## Macro: yaw, pitch                                                       ##
## Punteggi della fetta:                                                   ##
## ap.motion.x1/y1/z1 -> velocità, in millesimi di blocco a tick           ##
## ap.temp            -> tick di vita rimasti                              ##
## ap.temp2           -> lampeggio                                         ##
## ap.temp3           -> tick di caduta                                    ##
#############################################################################

tag @s remove melon_cannon.slice_new
scoreboard players set @s ap.temp2 0
scoreboard players set @s ap.temp3 0
$execute rotated ~$(yaw) $(pitch) run function arenaproject:skills/auxiliary/set_motion {motion:3}
function arenaproject:skills/list/offensive/melon_cannon/read_motion
