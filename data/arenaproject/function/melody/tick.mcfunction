##########################################################
## Chiamata da arenaproject:tick/main                   ##
## Esecutore e posizione: un giocatore della partita    ##
## Melodie degli avvisi, sentite solo da lui. Ognuna ha ##
## il suo contatore di tick (ap.melody.*, 0 = parte al  ##
## prossimo tick, assente = ferma): possono suonare     ##
## insieme. Vita bassa ha la precedenza: finché suona,  ##
## le altre aspettano. La rinascita (Uovo di fenice)    ##
## viene prima di tutto: finché suona aspettano tutte,  ##
## anche la vita bassa, che parte dopo                  ##
##########################################################

execute if score @s ap.melody.rebirth matches 0.. run return run function arenaproject:melody/rebirth

execute if score @s ap.pref.low_health matches 1 run function arenaproject:melody/low_check
execute if score @s ap.melody.low matches 0.. run return run function arenaproject:melody/low

execute if score @s ap.melody.util matches 0.. run function arenaproject:melody/utility
execute if score @s ap.melody.supp matches 0.. run function arenaproject:melody/support
execute if score @s ap.melody.ult matches 0.. run function arenaproject:melody/ultimate
