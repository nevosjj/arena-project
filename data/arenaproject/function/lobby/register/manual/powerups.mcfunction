####################################################################
## Chiamata da arenaproject:lobby/register/manual                 ##
## Power-up del manuale. I numeri sono copiati a mano             ##
## da arenaproject:matchmaking/storages/powerups/1v1: se cambiano ##
## lì, vanno cambiati anche qui                                   ##
####################################################################

data modify storage nevlobby:games list[-1].manual.sections[2].entries append value {name:"Cura",color:"green",kind:"Potenziamento",\
        icon:{type:"object",object:"atlas",atlas:"minecraft:blocks",sprite:"block/emerald_block"},\
        item:"emerald_block",\
        summary:"Ti dà Rigenerazione",\
        description:[\
            "Ottieni una cura rigenerativa",\
            "Si somma alla Rigenerazione che hai già",\
            "I colpi che subisci ne riducono una parte"\
        ],\
        stats:[\
            {label:"Rigenerazione",value:"250 punti salute"}\
        ]}

data modify storage nevlobby:games list[-1].manual.sections[2].entries append value {name:"Furia",color:"dark_red",kind:"Potenziamento",\
        icon:{type:"object",object:"atlas",atlas:"minecraft:blocks",sprite:"block/magma"},\
        item:"magma_block",\
        summary:"Infliggi più danni per una breve durata",\
        description:[\
            "Aumenta i danni dei tuoi colpi e delle tue abilità",\
            "Se ne prendi un'altra la durata riparte, il bonus non si somma",\
            "Finisce se muori"\
        ],\
        stats:[\
            {label:"Danni",value:"+20%"},\
            {label:"Durata",value:"7 secondi"}\
        ]}
