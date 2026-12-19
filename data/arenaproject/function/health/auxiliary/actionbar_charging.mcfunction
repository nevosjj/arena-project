#################################################################
## Chiamata da arenaproject:health/auxiliary/actionbar_effects ##
## Esecutore: un giocatore che sta caricando un'abilità        ##
## (arenaproject:skills/auxiliary/charging/*)                  ##
## Cariche accumulate, con l'icona dell'abilità in carica      ##
#################################################################

execute if entity @s[tag=offensive.charging] run function arenaproject:health/auxiliary/actionbar_charges {type:"offensive",objective:"ap.charging.amount",color:"#b5e8a0"}
execute if entity @s[tag=utility.charging] run function arenaproject:health/auxiliary/actionbar_charges {type:"utility",objective:"ap.charging.amount",color:"#b5e8a0"}
execute if entity @s[tag=support.charging] run function arenaproject:health/auxiliary/actionbar_charges {type:"support",objective:"ap.charging.amount",color:"#b5e8a0"}
execute if entity @s[tag=ultimate.charging] run function arenaproject:health/auxiliary/actionbar_charges {type:"ultimate",objective:"ap.charging.amount",color:"#b5e8a0"}
