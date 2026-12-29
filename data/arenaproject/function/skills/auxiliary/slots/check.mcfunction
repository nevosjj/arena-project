##########################################################################
## Chiamata da arenaproject:tick/main (ogni tick, in combattimento)     ##
## Esecutore: un giocatore con energy.activated                         ##
## Ogni oggetto di gioco deve stare nel suo slot: spada 0,              ##
## controllo 1, supporto 2, suprema 3. Se manca (buttato,               ##
## mano sinistra, spostato) si rimette (slots/fix).                     ##
## Oggetto pronto: custom_data skill.<tipo>, letto anche                ##
## dagli advancement arenaproject:skills/*, che lo vogliono ESATTO (non ##
## aggiungere altre chiavi). Vetro: custom_data ap_slot                 ##
##########################################################################

# Disarmato: nello slot della spada c'è il segnaposto (arenaproject:effects/disarm/items)
execute unless score @s ap.effect.disarmed matches 0.. unless items entity @s hotbar.0 *[custom_data~{skill:{offensive:1b}}] run function arenaproject:skills/auxiliary/slots/fix {slot:0,type:"offensive"}
execute unless items entity @s hotbar.1 *[custom_data~{skill:{utility:1b}}|custom_data~{ap_slot:1}] run function arenaproject:skills/auxiliary/slots/fix {slot:1,type:"utility"}
execute unless items entity @s hotbar.2 *[custom_data~{skill:{support:1b}}|custom_data~{ap_slot:2}] run function arenaproject:skills/auxiliary/slots/fix {slot:2,type:"support"}
execute unless items entity @s hotbar.3 *[custom_data~{skill:{ultimate:1b}}|custom_data~{ap_slot:3}] run function arenaproject:skills/auxiliary/slots/fix {slot:3,type:"ultimate"}
