#############################################################
## Chiamata da arenaproject:skills/activations/flow/marker ##
## Esecutore e posizione: il caster                        ##
## Sputo di seppia: abilità a carica. Qui comincia la      ##
## carica (skills/auxiliary/charging), che al rilascio     ##
## chiama squid_ink/release. Da adesso alla fine dello     ##
## spruzzo l'energia non si rigenera (energy.paused, letto ##
## da arenaproject:experience/tick)                        ##
#############################################################

tag @s add energy.paused
function arenaproject:skills/auxiliary/charging/start with entity @e[type=marker,distance=..4,limit=1,sort=nearest,tag=squid_ink.marker] data

# Uccisione marker abilità
kill @e[type=marker,distance=..4,limit=1,sort=nearest,tag=squid_ink.marker]
