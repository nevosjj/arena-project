#######################################################################
## Chiamata da arenaproject:health/deaths/health                     ##
## Esecutore: il morto                                               ##
## Riepilogo in chat, solo a lui: chi lo ha ucciso, danni subiti nel ##
## round e [Analisi], che apre il dialog con tutte le fonti.         ##
## Il dialog sta dentro il messaggio (click_event show_dialog):      ##
## niente trigger, e si apre anche a partita finita.                 ##
## Pagina temporanea in arenaproject:recap, tolta alla fine          ##
#######################################################################

execute store result storage arenaproject:recap id int 1 run scoreboard players get @s ap.ID
function arenaproject:health/recap/load with storage arenaproject:recap

# Nessun danno subito (es. /kill appena iniziato il round): niente riepilogo
execute unless data storage arenaproject:recap data.hits[0] run return run function arenaproject:health/recap/clean

# Causa
data modify storage arenaproject:recap cause set value [{text:"Sei morto",color:"gray"}]
execute if data storage arenaproject:recap data.killer{ring:1b} run data modify storage arenaproject:recap cause set value [{text:"Ucciso dal ",color:"gray"},{text:"Danno Anello",color:"white"}]
execute if data storage arenaproject:recap data.killer.who run function arenaproject:health/recap/cause with storage arenaproject:recap data.killer

# Dialog: totale, poi una riga per fonte, dal danno più alto
function arenaproject:health/recap/dialog with storage arenaproject:recap data
data modify storage arenaproject:recap dialog.body[0].contents[0].extra set from storage arenaproject:recap cause
function arenaproject:health/recap/rows
scoreboard players reset @s ap.temp
scoreboard players reset @s ap.temp2

# Messaggio
function arenaproject:health/recap/message with storage arenaproject:recap data
data modify storage arenaproject:recap message[2].extra set from storage arenaproject:recap cause
data modify storage arenaproject:recap message[-1].click_event.dialog set from storage arenaproject:recap dialog
function arenaproject:health/recap/send with storage arenaproject:recap
function arenaproject:health/recap/clean
