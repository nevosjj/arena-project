#########################################################################
## Chiamata da arenaproject:skills/list/offensive/cookie_blaster/setup ##
## Esecutore e posizione: il biscotto                                  ##
## Macro: arenaproject:game_memory cookieTemp (yaw, pitch, motion)     ##
## Lo lancia verso cookie.objective, con la deviazione casuale         ##
#########################################################################

$execute facing entity @e[type=marker,tag=cookie.objective,limit=1,sort=nearest] feet rotated ~$(yaw) ~$(pitch) run function arenaproject:skills/auxiliary/set_motion {motion:$(motion)}