##################################################################
## Chiamata da arenaproject:skills/list/utility/grapple/route   ##
## Esecutore e posizione: il gancio piantato                    ##
## Macro: i suoi data (ID)                                      ##
## Riattivazione: comincia il viaggio (flight/tick). Senza peso ##
## né attrito il giocatore va dritto. Punteggi del gancio:      ##
## ap.temp  -> tick di viaggio                                  ##
## ap.temp2 -> tick di fila senza avanzare                      ##
## ap.temp3 -> distanza dall'arrivo (millesimi di blocco)       ##
##################################################################

tag @s add grapple.pulling
scoreboard players set @s ap.temp 0
scoreboard players set @s ap.temp2 0

$execute as @a[tag=in_game,scores={ap.ID=$(ID)},limit=1] at @s run function arenaproject:skills/list/utility/grapple/flight/start
