#########################################################
## Chiamata da arenaproject:lobby/register/manual      ##
## Schede dei power-up, dentro quella "Power-up" delle ##
## Meccaniche. I numeri sono copiati a mano            ##
## da arenaproject:data/powerups/1v1: se cambiano      ##
## lì, vanno cambiati anche qui                        ##
#########################################################

data modify storage nevlobby:games list[-1].manual.sections[2].entries[{name:"Power-up"}].entries append value {name:"Ringiovanimento",color:"green",kind:"Potenziamento",\
        icon:{type:"object",object:"atlas",atlas:"minecraft:blocks",sprite:"block/emerald_block"},\
        item:"emerald_block",\
        summary:"Ti dà Barriera e Rigenerazione",\
        description:[\
            "Ottieni una barriera per una breve durata e una cura rigenerativa",\
            "La cura si somma alla Rigenerazione che hai già",\
            "La barriera non si somma a quella che hai già"\
        ],\
        stats:[\
            {label:"Barriera",value:"100 punti salute"},\
            {label:"Durata barriera",value:"7 secondi"},\
            {label:"Rigenerazione",value:"200 punti salute"}\
        ]}

data modify storage nevlobby:games list[-1].manual.sections[2].entries[{name:"Power-up"}].entries append value {name:"Furia",color:"dark_red",kind:"Potenziamento",\
        icon:{type:"object",object:"atlas",atlas:"minecraft:blocks",sprite:"block/magma"},\
        item:"magma_block",\
        summary:"Infliggi più danni per una breve durata",\
        description:[\
            "Aumenta i danni dei tuoi colpi e delle tue abilità",\
            "Se ne prendi un'altra la durata riparte, il bonus non si somma"\
        ],\
        stats:[\
            {label:"Danni",value:"+20%"},\
            {label:"Durata",value:"7 secondi"}\
        ]}
