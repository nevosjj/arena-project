##########################################################
## Chiamata da arenaproject:lobby/register              ##
## Patch notes di Arena (NPC Informazioni della lobby), ##
## nell'ultima voce del registro (quella di Arena)      ##
## Si tiene solo l'ultima patch. version: testo libero  ##
## (vuota: non si mostra). lines: un testo per riga,    ##
## per esempio lines:["Prima riga","Seconda riga"].     ##
## Le sezioni senza righe non si vedono; senza nessuna  ##
## riga Arena non compare tra i giochi cambiati         ##
##########################################################

data modify storage nevlobby:games list[-1].patch set value {version:"",\
    sections:[\
        {name:"Novità", lines:[]},\
        {name:"Bilanciamento", lines:[]},\
        {name:"QOL", lines:[]},\
        {name:"Bugfix", lines:[]},\
        {name:"Performance", lines:[]}\
    ]}
