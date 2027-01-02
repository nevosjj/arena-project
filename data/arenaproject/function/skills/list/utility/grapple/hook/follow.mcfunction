########################################################
## Chiamata da grapple/hook/wait || grapple/drag/tick ##
## Esecutore: il gancio su un nemico                  ##
## Segue il nemico agganciato, all'altezza del busto. ##
## fail se è morto o uscito                           ##
########################################################

return run function arenaproject:skills/list/utility/grapple/hook/follow_victim with entity @s data
