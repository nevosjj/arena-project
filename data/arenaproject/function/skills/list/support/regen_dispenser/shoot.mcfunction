#######################################################################################
## Chiamata da arenaproject:skills/list/support/regen_dispenser/tick                 ##
## Esecutore: l'evocazione | Posizione: il centro del dispenser | Macro: i suoi data ##
## Mira all'alleato più vicino entro range (anche dietro i muri).                    ##
## Senza bersaglio non ricarica: riprova al tick dopo (attesa).                      ##
#######################################################################################

# Bersaglio: alleato più vicino entro range (i data dell'evocazione bastano al targeting)
# Dai piedi (il dispenser è un blocco più in alto), come il cerchio
execute positioned ~ ~-1 ~ run function arenaproject:skills/auxiliary/targeting/select_allies_single with entity @s data

# Nessun bersaglio: attesa
execute unless entity @a[tag=target.selected] run return run function arenaproject:skills/auxiliary/targeting/clear

# Proiettile verso il bersaglio
execute facing entity @a[tag=target.selected,limit=1] eyes run function arenaproject:skills/list/support/regen_dispenser/projectile with entity @s data

# Chiusura ricerca e ricarica
function arenaproject:skills/auxiliary/targeting/clear
$scoreboard players set @s ap.counter.support $(delay)
