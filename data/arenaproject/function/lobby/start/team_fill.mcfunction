###########################################################
## Chiamata da arenaproject:lobby/start (ordine casuale) ##
## Esecutore: un giocatore della partita senza team      ##
## (coda rapida)                                         ##
## Entra nella squadra con meno giocatori (pari: la 1)   ##
###########################################################

execute store result score #team1 ap.temp if entity @a[tag=in_game,scores={ap.teamID=1}]
execute store result score #team2 ap.temp if entity @a[tag=in_game,scores={ap.teamID=2}]
execute if score #team1 ap.temp <= #team2 ap.temp run scoreboard players set @s ap.teamID 1
execute unless score @s ap.teamID matches 1.. run scoreboard players set @s ap.teamID 2
scoreboard players reset #team1 ap.temp
scoreboard players reset #team2 ap.temp
