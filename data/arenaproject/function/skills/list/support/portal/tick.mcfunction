###############################################################
## Chiamata da arenaproject:tick/skills                      ##
## Esecutore e posizione: un giocatore con il portale aperto ##
## Durata e chiusura (scaduto, morte, round finito).         ##
## ap.portal.hold: tick senza premere il tasto dopo il       ##
## lancio. A 0 il tasto è stato rilasciato e si può          ##
## riattivare (portal.armed)                                 ##
###############################################################

execute if entity @s[tag=round.dead] run return run function arenaproject:skills/list/support/portal/end
execute if data storage arenaproject:game_memory round{ended:1b} run return run function arenaproject:skills/list/support/portal/end

# Scaduto: niente cura
scoreboard players remove @s ap.duration.support 1
execute if score @s ap.duration.support matches ..0 run return run function arenaproject:skills/list/support/portal/end

# Tasto rilasciato
execute if entity @s[tag=portal.armed] run return 0
scoreboard players remove @s ap.portal.hold 1
execute if score @s ap.portal.hold matches ..0 run tag @s add portal.armed
