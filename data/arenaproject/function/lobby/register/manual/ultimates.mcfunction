############################################################
## Chiamata da arenaproject:lobby/register/manual         ##
## Supreme del manuale: per ora solo il Ragno madre,      ##
## nella versione nuova (TODO di Arena). Quando le        ##
## supreme saranno pronte in arenaproject:data/abilities/ ##
## ultimate, questa funzione si toglie e manual chiama    ##
## type anche per loro                                    ##
############################################################

data modify storage nevlobby:games list[-1].manual.sections[0].entries append value {name:"Ragno madre",color:"gold",kind:"Abilità suprema",\
        icon:{type:"object",object:"atlas",atlas:"minecraft:items",sprite:"item/spider_spawn_egg"},\
        item:"spider_spawn_egg",\
        summary:"Evoca un ragno che salta sul bersaglio e si divide alla morte",\
        description:[\
            "Bersagli un nemico visibile davanti a te",\
            "Ai tuoi piedi nasce un ragno madre, che resta fino alla fine del round",\
            "Salta subito e poi periodicamente sul bersaglio, ovunque sia",\
            "In volo è un proiettile: il primo nemico che tocca subisce danno e Veleno",\
            "Può essere ucciso con abilità e colpi corpo a corpo",\
            "Quando muore si divide in tre ragni più piccoli e più rapidi, senza veleno"\
        ],\
        stats:[\
            {label:"Ricarica",value:"75 secondi"},\
            {label:"Gittata d'aggancio",value:"10 blocchi"},\
            {label:"Danno",value:"18 per salto"},\
            {label:"Veleno",value:"3 secondi"},\
            {label:"Intervallo di salto",value:"1 secondo"},\
            {label:"Salute",value:"9 colpi"},\
            {label:"Ragni figli",value:"3, con 6 di danno e 3 colpi di salute, un salto ogni mezzo secondo"}\
        ]}
