################################################################
## Chiamata da arenaproject:tick/skills                       ##
## Esecutore: il vetro di un guscio | Macro: i suoi data (ID) ##
## Giocatore uscito: il guscio sparisce                       ##
################################################################

$execute unless entity @a[scores={ap.ID=$(ID),ap.effect.barrier=0..}] run function arenaproject:effects/barrier/shell/remove {ID:$(ID)}
