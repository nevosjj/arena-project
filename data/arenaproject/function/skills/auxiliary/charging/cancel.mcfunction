#########################################################
## Chiamata da charging/finish (attraverso route)      ##
## Esecutore e posizione: il giocatore che caricava    ##
## Macro: dati dell'abilità (abilityType, abilityName) ##
## Carica persa (morte, stordimento, rinascita)        ##
#########################################################

$function arenaproject:skills/list/$(abilityType)/$(abilityName)/cancel with storage arenaproject:game_memory players[{ID:$(ID)}].charging
