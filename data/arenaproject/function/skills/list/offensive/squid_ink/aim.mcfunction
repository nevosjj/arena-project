##############################################################################
## Chiamata da arenaproject:skills/list/offensive/squid_ink/shoot           ##
## Esecutore e posizione: il proiettile | Rotazione: quella del caster      ##
## Macro: arenaproject:game_memory cookieTemp (yaw, pitch, motion), scritto ##
## da cookie_blaster/offset: deviazione casuale e velocità                  ##
## set_motion lascia il punto di partenza in ap.motion.x1/y1/z1             ##
##############################################################################

$execute rotated ~$(yaw) ~$(pitch) run function arenaproject:skills/auxiliary/set_motion {motion:$(motion)}
