##########################################################
## Chiamata da arenaproject:tick/stopwatches            ##
## (arenaproject:match/win_break, dopo 3s di annuncio)  ##
## Stand della vittoria: mappa svuotata, stand di       ##
## nuovo (stessa posizione), giocatori (ap.finalist) e  ##
## spettatori sopra, tutti in spettatore, mannequin dei ##
## vincitori al centro. Dura 7s (stopwatch              ##
## arenaproject:match/stand), poi                       ##
## arenaproject:match/end/teleport                      ##
##########################################################

stopwatch remove arenaproject:match/win_break

# Mappa svuotata (stessa zona di arenaproject:lobby/close), razzi rimasti in volo e giustiziamenti tolti
fill 89 -30 -1 141 16 50 air
kill @e[type=firework_rocket,x=89,y=-30,z=-1,dx=52,dy=46,dz=51]
function arenaproject:animation/deaths/general/clean

# Stand
place template arenaproject:props/playerstand 110 0 20

# Tutti sullo stand, in spettatore, girati verso il centro
gamemode spectator @a[tag=ap.finalist]
tp @a[tag=ap.finalist] 114.5 9 27.5 facing 114.5 9.5 24.5
tp @a[tag=ap.spectator,gamemode=spectator] 114.5 9 27.5 facing 114.5 9.5 24.5

# Mannequin dei vincitori: uno al centro, due vicini (2v2)
execute unless data storage arenaproject:stand winners[1] if data storage arenaproject:stand winners[0] run function arenaproject:match/stand/mannequin {x:"114.5",index:0}
execute if data storage arenaproject:stand winners[1] run function arenaproject:match/stand/mannequin {x:"113.9",index:0}
execute if data storage arenaproject:stand winners[1] run function arenaproject:match/stand/mannequin {x:"115.1",index:1}

# Feedback
execute as @a[tag=ap.finalist] at @s run playsound entity.player.levelup voice @s ~ ~ ~ 1 0.8
execute as @a[tag=ap.spectator,gamemode=spectator] at @s run playsound entity.player.levelup voice @s ~ ~ ~ 1 0.8

stopwatch create arenaproject:match/stand
