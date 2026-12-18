################################################################
## Chiamata da arenaproject:skills/list/support/portal/init   ##
## Esecutore: il marker | Posizione: il caster                ##
## Macro: i suoi data (ID, teamID, duration)                  ##
## Punteggi del marker:                                       ##
## ap.temp2           -> angolo del cerchio a terra (0-59)    ##
## ap.counter.support -> tick del cerchio che rimbalza (0-49) ##
################################################################

tp @s ~ ~ ~ 0 0
tag @s add portal.ready
scoreboard players set @s ap.temp2 0
scoreboard players set @s ap.counter.support 0

# Durata, sul caster
$scoreboard players set @a[tag=in_game,scores={ap.ID=$(ID)},limit=1] ap.duration.support $(duration)

# Suono: solo alla squadra
$playsound block.end_portal_frame.fill player @a[tag=in_game,gamemode=!spectator,scores={ap.teamID=$(teamID)}] ~ ~ ~ 2 0.8
$playsound block.respawn_anchor.charge player @a[tag=in_game,gamemode=!spectator,scores={ap.teamID=$(teamID)}] ~ ~ ~ 1 1.5
