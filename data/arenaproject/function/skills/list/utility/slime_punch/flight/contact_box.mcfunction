#################################################################
## Chiamata da slime_punch/flight/contact                      ##
## Posizione: l'angolo del box | Macro: data del volo (teamID) ##
#################################################################

$tag @a[tag=in_game,tag=!round.dead,tag=!slime_punch.target,gamemode=!spectator,team=!ap.team$(teamID),dx=0,dy=0.8,dz=0] add slime_punch.struck
