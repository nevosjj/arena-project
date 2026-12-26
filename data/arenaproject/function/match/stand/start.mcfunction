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
fill -25 20 -25 27 66 26 air
kill @e[type=firework_rocket,x=-25,y=20,z=-25,dx=52,dy=46,dz=51]
function arenaproject:animation/deaths/general/clean

# Stand
place template arenaproject:props/playerstand -4 50 -4

# Tutti sullo stand, in spettatore, girati verso il centro
gamemode spectator @a[tag=ap.finalist]
tp @a[tag=ap.finalist] 0.5 59 3.5 facing 0.5 59.5 0.5
tp @a[tag=ap.spectator,gamemode=spectator] 0.5 59 3.5 facing 0.5 59.5 0.5

# Mannequin dei vincitori: uno al centro, due vicini (2v2)
execute unless data storage arenaproject:stand winners[1] if data storage arenaproject:stand winners[0] run function arenaproject:match/stand/mannequin {x:"0.5",index:0}
execute if data storage arenaproject:stand winners[1] run function arenaproject:match/stand/mannequin {x:"-0.1",index:0}
execute if data storage arenaproject:stand winners[1] run function arenaproject:match/stand/mannequin {x:"1.1",index:1}

# Feedback
execute as @a[tag=ap.finalist] at @s run playsound entity.player.levelup voice @s ~ ~ ~ 1 0.8
execute as @a[tag=ap.spectator,gamemode=spectator] at @s run playsound entity.player.levelup voice @s ~ ~ ~ 1 0.8

stopwatch create arenaproject:match/stand
