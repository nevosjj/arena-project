#####################################################################
## Chiamata da arenaproject:skills/list/ultimate/phoenix_egg/pulse ##
## Posizione: la base dell'uovo                                    ##
## Macro: yaw e pitch, l'asse dell'anello                          ##
## 24 fiamme (una ogni 15°) a 0,5 blocchi dal centro dell'uovo,    ##
## ognuna spinta verso fuori: il delta è la direzione (enorme,     ##
## così la posizione non conta), la velocità la riporta a 0,08.    ##
## Si fermano a circa 1,3-2,2 blocchi. Più forte o più debole:     ##
## si cambia 0.00000008 in tutte le righe                          ##
#####################################################################

$execute positioned ~ ~0.6 ~ rotated $(yaw) $(pitch) run particle flame ^0.5 ^ ^ ^1000000 ^ ^ 0.00000008 0 force
$execute positioned ~ ~0.6 ~ rotated $(yaw) $(pitch) run particle flame ^0.483 ^0.129 ^ ^965926 ^258819 ^ 0.00000008 0 force
$execute positioned ~ ~0.6 ~ rotated $(yaw) $(pitch) run particle flame ^0.433 ^0.25 ^ ^866025 ^500000 ^ 0.00000008 0 force
$execute positioned ~ ~0.6 ~ rotated $(yaw) $(pitch) run particle flame ^0.354 ^0.354 ^ ^707107 ^707107 ^ 0.00000008 0 force
$execute positioned ~ ~0.6 ~ rotated $(yaw) $(pitch) run particle flame ^0.25 ^0.433 ^ ^500000 ^866025 ^ 0.00000008 0 force
$execute positioned ~ ~0.6 ~ rotated $(yaw) $(pitch) run particle flame ^0.129 ^0.483 ^ ^258819 ^965926 ^ 0.00000008 0 force
$execute positioned ~ ~0.6 ~ rotated $(yaw) $(pitch) run particle flame ^ ^0.5 ^ ^ ^1000000 ^ 0.00000008 0 force
$execute positioned ~ ~0.6 ~ rotated $(yaw) $(pitch) run particle flame ^-0.129 ^0.483 ^ ^-258819 ^965926 ^ 0.00000008 0 force
$execute positioned ~ ~0.6 ~ rotated $(yaw) $(pitch) run particle flame ^-0.25 ^0.433 ^ ^-500000 ^866025 ^ 0.00000008 0 force
$execute positioned ~ ~0.6 ~ rotated $(yaw) $(pitch) run particle flame ^-0.354 ^0.354 ^ ^-707107 ^707107 ^ 0.00000008 0 force
$execute positioned ~ ~0.6 ~ rotated $(yaw) $(pitch) run particle flame ^-0.433 ^0.25 ^ ^-866025 ^500000 ^ 0.00000008 0 force
$execute positioned ~ ~0.6 ~ rotated $(yaw) $(pitch) run particle flame ^-0.483 ^0.129 ^ ^-965926 ^258819 ^ 0.00000008 0 force
$execute positioned ~ ~0.6 ~ rotated $(yaw) $(pitch) run particle flame ^-0.5 ^ ^ ^-1000000 ^ ^ 0.00000008 0 force
$execute positioned ~ ~0.6 ~ rotated $(yaw) $(pitch) run particle flame ^-0.483 ^-0.129 ^ ^-965926 ^-258819 ^ 0.00000008 0 force
$execute positioned ~ ~0.6 ~ rotated $(yaw) $(pitch) run particle flame ^-0.433 ^-0.25 ^ ^-866025 ^-500000 ^ 0.00000008 0 force
$execute positioned ~ ~0.6 ~ rotated $(yaw) $(pitch) run particle flame ^-0.354 ^-0.354 ^ ^-707107 ^-707107 ^ 0.00000008 0 force
$execute positioned ~ ~0.6 ~ rotated $(yaw) $(pitch) run particle flame ^-0.25 ^-0.433 ^ ^-500000 ^-866025 ^ 0.00000008 0 force
$execute positioned ~ ~0.6 ~ rotated $(yaw) $(pitch) run particle flame ^-0.129 ^-0.483 ^ ^-258819 ^-965926 ^ 0.00000008 0 force
$execute positioned ~ ~0.6 ~ rotated $(yaw) $(pitch) run particle flame ^ ^-0.5 ^ ^ ^-1000000 ^ 0.00000008 0 force
$execute positioned ~ ~0.6 ~ rotated $(yaw) $(pitch) run particle flame ^0.129 ^-0.483 ^ ^258819 ^-965926 ^ 0.00000008 0 force
$execute positioned ~ ~0.6 ~ rotated $(yaw) $(pitch) run particle flame ^0.25 ^-0.433 ^ ^500000 ^-866025 ^ 0.00000008 0 force
$execute positioned ~ ~0.6 ~ rotated $(yaw) $(pitch) run particle flame ^0.354 ^-0.354 ^ ^707107 ^-707107 ^ 0.00000008 0 force
$execute positioned ~ ~0.6 ~ rotated $(yaw) $(pitch) run particle flame ^0.433 ^-0.25 ^ ^866025 ^-500000 ^ 0.00000008 0 force
$execute positioned ~ ~0.6 ~ rotated $(yaw) $(pitch) run particle flame ^0.483 ^-0.129 ^ ^965926 ^-258819 ^ 0.00000008 0 force
