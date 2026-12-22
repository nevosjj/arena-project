##########################################################
## Chiamata da arenaproject:lobby/start/prefs           ##
## Esecutore: un giocatore della partita (ap.ID già     ##
## assegnato da selection/memory/create)                ##
## Legge: arenaproject:lobby temp.prefs (impostazioni   ##
## dal pacchetto di richiesta) e temp.rank (posto nella ##
## classifica settimanale della lobby, se c'è)          ##
## Scrive l'aspetto del giocatore nella sua memoria:    ##
## game_memory players[{ID}].outfit {material, head}.   ##
## material: prefisso degli oggetti (iron, golden,      ##
## diamond, netherite, chainmail, leather, copper).     ##
## Ferro per tutti, oro per il primo in classifica.     ##
## head: id della preferenza head (blocco senza         ##
## namespace) o "none" = niente in testa. Il cappello   ##
## dei cosmetici (temp.cosmetics.hat) vince sulla       ##
## preferenza: outfit/hat                               ##
##########################################################

data modify storage arenaproject:outfit temp set value {material:"iron",head:"none"}
data modify storage arenaproject:outfit temp.head set from storage arenaproject:lobby temp.prefs.head
execute if data storage arenaproject:lobby temp.cosmetics.hat run function arenaproject:outfit/hat with storage arenaproject:lobby temp.cosmetics
# Primo nella classifica settimanale della modalità: armatura d'oro
execute if data storage arenaproject:lobby temp{rank:1} run data modify storage arenaproject:outfit temp.material set value "golden"
execute store result storage arenaproject:outfit temp.ID int 1 run scoreboard players get @s ap.ID
function arenaproject:outfit/save with storage arenaproject:outfit temp
data remove storage arenaproject:outfit temp
