################################################################
## Chiamata da arenaproject:tick/skills, dopo stun/tick       ##
## Esecutore e posizione: una paperella | Macro: i suoi data  ##
## (ID). Gira intorno alla testa di chi è stordito, come i    ##
## teschi dello Scudo osseo: 6° a tick, un giro in 3 secondi. ##
## Stordimento finito, morte o uscita: sparisce               ##
################################################################

$execute unless entity @a[tag=in_game,scores={ap.ID=$(ID),ap.effect.stunned=0..}] run return run kill @s
$execute positioned as @a[tag=in_game,scores={ap.ID=$(ID)},limit=1] run tp @s ^ ^2 ^0.5 ~6 0
