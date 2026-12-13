######################################################################
## Chiamata da arenaproject:lobby/register/manual                   ##
## Supreme del manuale: per ora solo il Ragno madre,                ##
## nella versione nuova (TODO di Arena). Quando le                  ##
## supreme saranno pronte in arenaproject:match/storages/abilities/ ##
## ultimate, questa funzione si toglie e manual chiama              ##
## type anche per loro                                              ##
######################################################################

data modify storage nevlobby:games list[-1].manual.sections[0].entries append value {name:"Ragno madre",color:"gold",kind:"Abilità suprema",\
        icon:{type:"object",object:"atlas",atlas:"minecraft:items",sprite:"item/spider_spawn_egg"},\
        item:"spider_spawn_egg",\
        summary:"Evoca un ragno che salta sul bersaglio e si divide alla morte",\
        description:[\
            "Bersaglia un nemico visibile davanti a te",\
            "Evochi un ragno per una lunga durata",\
            "Salta periodicamente contro il bersaglio",\
            "Ogni salto andato a segno lo danneggia",\
            "Può essere ucciso con abilità e colpi corpo a corpo",\
            "Quando muore si divide in ragni più piccoli"\
        ],\
        stats:[\
            {label:"Ricarica",value:"70 secondi"},\
            {label:"Danno",value:"18 per salto"},\
            {label:"Intervallo di salto",value:"2 secondi"},\
            {label:"Salute",value:"6 colpi"},\
            {label:"Ragni figli",value:"1/3 di danno e salute"}\
        ]}
