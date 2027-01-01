#################################################################
## Chiamata da arenaproject:tick/main                          ##
## Esecutore e posizione: un giocatore in partita, già rinato, ##
## con ap.deaths >= 1 (/kill, vuoto, altre morti vanilla)      ##
## In combattimento perde il round, con la morte normale di    ##
## Arena. In selezione, in pausa o da già morto: niente, è     ##
## già rinato nella sua stanza (spawnpoint dato in             ##
## arenaproject:match/start, la lobby lo rimette al ritorno)   ##
#################################################################

scoreboard players reset @s ap.deaths

# Già morto in questo round
execute if entity @s[tag=round.dead] run return 0
# Fuori dal combattimento (selezione, cancelli)
execute unless entity @s[tag=energy.activated] run return 0
# Round già finito (l'altro è morto prima)
execute if data storage arenaproject:game_memory round{ended:1b} run return 0

# Round perso
scoreboard players set @s ap.stat.current_health 0
# Registrazione: morte senza uccisore (timestamps), prima del flusso di morte
function arenaproject:recording/timestamps/kill
function arenaproject:health/deaths/health
