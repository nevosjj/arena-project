##########################################################
## Chiamata da arenaproject:lobby/start                 ##
## Presentazione della partita, prima della mappa:      ##
## stand piazzato (origine 110 0 20, centro x 114 z 24, ##
## pavimento a quota 8), giocatori sopra, danni         ##
## bloccati, nomi delle squadre pronti in               ##
## arenaproject:stand intro. Il resto lo fa             ##
## arenaproject:match/intro/tick (stopwatch             ##
## arenaproject:match/intro), poi match/intro/end       ##
##########################################################

# Inventario della lobby via, armatura e testa addosso (match/start lo rifà comunque)
execute as @a[tag=in_game] run function arenaproject:outfit/clear

# Danni bloccati sullo stand (come nella pausa tra i round), adventure
effect give @a[tag=in_game] resistance infinite 4 true
gamemode adventure @a[tag=in_game]

# Niente colpi sullo stand: tutti nella stessa squadra vanilla senza fuoco amico, così il colpo non parte nemmeno
# (né spinta né rosso). La toglie match/intro/stop, poi match/start dà le squadre vere
team add ap.intro
team modify ap.intro friendlyFire false
team join ap.intro @a[tag=in_game]

# Stand
place template arenaproject:props/playerstand 110 0 20

# Sullo stand, girati verso i nomi (a nord, in cielo): squadra 1 a sinistra, squadra 2 a destra.
# In 2v2 il secondo della squadra un blocco più in fuori (pavimento dello stand: x 111..117, z 21..27)
execute as @a[tag=in_game,scores={ap.teamID=1},limit=1] run tag @s add ap.intro.first
execute as @a[tag=in_game,scores={ap.teamID=2},limit=1] run tag @s add ap.intro.first
tp @a[tag=in_game,scores={ap.teamID=1},tag=ap.intro.first] 113.5 8 24.5 facing 114.5 14 4.5
tp @a[tag=in_game,scores={ap.teamID=1},tag=!ap.intro.first] 112.5 8 24.5 facing 114.5 14 4.5
tp @a[tag=in_game,scores={ap.teamID=2},tag=ap.intro.first] 115.5 8 24.5 facing 114.5 14 4.5
tp @a[tag=in_game,scores={ap.teamID=2},tag=!ap.intro.first] 116.5 8 24.5 facing 114.5 14 4.5
tag @a remove ap.intro.first

# TEMPI DELLA PRESENTAZIONE (secondi dall'arrivo sullo stand): si cambiano solo qui.
# announce "Ecco i partecipanti!", first prima squadra, versus VS, second seconda squadra, end inizio della partita.
# Il conto alla rovescia (3 colpi, uno al secondo) segue end da solo: end-3, end-2, end-1
data modify storage arenaproject:stand intro set value {step:0,beat:0,announce:1,first:4,versus:6,second:7,end:10}
execute store result storage arenaproject:stand intro.count1 int 1 run compute default integer arenaproject:match/intro/countdown/1
execute store result storage arenaproject:stand intro.count2 int 1 run compute default integer arenaproject:match/intro/countdown/2
execute store result storage arenaproject:stand intro.count3 int 1 run compute default integer arenaproject:match/intro/countdown/3

# Nomi delle squadre: ciano la prima, rosso la seconda (in 2v2 tutti i nomi della squadra, separati da " & ")
data modify storage arenaproject:stand intro.line1 set value {text:"",color:"aqua",bold:true,extra:[]}
data modify storage arenaproject:stand intro.line2 set value {text:"",color:"red",bold:true,extra:[]}
execute as @a[tag=in_game] if score @s ap.teamID matches 1 run function arenaproject:match/intro/name {team:1}
execute as @a[tag=in_game] if score @s ap.teamID matches 2 run function arenaproject:match/intro/name {team:2}
# Squadra senza nessuno (non dovrebbe succedere): extra vuoto non è un testo valido
execute unless data storage arenaproject:stand intro.line1.extra[0] run data modify storage arenaproject:stand intro.line1.extra set value ["?"]
execute unless data storage arenaproject:stand intro.line2.extra[0] run data modify storage arenaproject:stand intro.line2.extra set value ["?"]

# Orologio della presentazione
stopwatch create arenaproject:match/intro
