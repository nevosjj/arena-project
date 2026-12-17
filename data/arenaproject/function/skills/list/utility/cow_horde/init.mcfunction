#############################################################
## Chiamata da arenaproject:skills/activations/flow/marker ##
## Esecutore e posizione: il caster                        ##
## Porta il marker ai piedi del caster, girato dove guarda ##
## (solo in orizzontale), e fa nascere l'orda              ##
#############################################################

# Setup (il marker muore alla fine: ogni mucca è un'evocazione autonoma)
execute rotated ~ 0 as @e[type=marker,distance=..2,limit=1,sort=nearest,tag=cow_horde.marker] run function arenaproject:skills/list/utility/cow_horde/setup
