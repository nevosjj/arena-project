####################################################################
## Chiamata da arenaproject:skills/list/ultimate/broodmother/arc  ##
## Esecutore: l'item del salto | ap.counter.ultimate = T (12..30) ##
## Restituisce S(T) = 50 * (1 - 0.98^T), in millesimi:            ##
## i blocchi percorsi in T tick da un moto di 1 blocco/tick       ##
## con l'attrito degli item (0.98 a tick). Tabella fissa          ##
####################################################################

execute if score @s ap.counter.ultimate matches 12 run return 10764
execute if score @s ap.counter.ultimate matches 13 run return 11549
execute if score @s ap.counter.ultimate matches 14 run return 12318
execute if score @s ap.counter.ultimate matches 15 run return 13072
execute if score @s ap.counter.ultimate matches 16 run return 13810
execute if score @s ap.counter.ultimate matches 17 run return 14534
execute if score @s ap.counter.ultimate matches 18 run return 15243
execute if score @s ap.counter.ultimate matches 19 run return 15938
execute if score @s ap.counter.ultimate matches 20 run return 16620
execute if score @s ap.counter.ultimate matches 21 run return 17287
execute if score @s ap.counter.ultimate matches 22 run return 17941
execute if score @s ap.counter.ultimate matches 23 run return 18583
execute if score @s ap.counter.ultimate matches 24 run return 19211
execute if score @s ap.counter.ultimate matches 25 run return 19827
execute if score @s ap.counter.ultimate matches 26 run return 20430
execute if score @s ap.counter.ultimate matches 27 run return 21022
execute if score @s ap.counter.ultimate matches 28 run return 21601
execute if score @s ap.counter.ultimate matches 29 run return 22169
execute if score @s ap.counter.ultimate matches 30 run return 22726
return 22726
