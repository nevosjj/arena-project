######################################################################
## Chiamata da charging/finish (attraverso route)                   ##
## Esecutore e posizione: il giocatore che caricava                 ##
## Macro: dati dell'abilità (abilityType, abilityName)              ##
## Tasto rilasciato: parte l'abilità, cariche in ap.charging.amount ##
######################################################################

$function arenaproject:skills/list/$(abilityType)/$(abilityName)/release with storage arenaproject:game_memory players[{ID:$(ID)}].charging

# Nome sopra la testa: solo adesso, non durante la carica
$function arenaproject:head_text/ability {type:"$(abilityType)",name:"$(abilityName)",entry:"display"}
