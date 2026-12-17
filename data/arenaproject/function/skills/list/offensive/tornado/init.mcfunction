#############################################################
## Chiamata da arenaproject:skills/activations/flow/marker ##
## Esecutore e posizione: il caster                        ##
## Porta il marker ai piedi del caster, girato dove guarda ##
## (solo in orizzontale), e lo fa partire                  ##
#############################################################

# Setup
execute rotated ~ 0 as @e[type=marker,distance=..2,limit=1,sort=nearest,tag=tornado.marker,tag=!tornado.ready] run function arenaproject:skills/list/offensive/tornado/setup
