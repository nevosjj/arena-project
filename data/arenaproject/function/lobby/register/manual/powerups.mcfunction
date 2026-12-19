#########################################################
## Chiamata da arenaproject:lobby/register/manual      ##
## Schede delle pozioni, dentro quella "Pozioni" delle ##
## Meccaniche. I numeri sono copiati a mano            ##
## da arenaproject:data/powerups/1v1: se cambiano      ##
## lì, vanno cambiati anche qui                        ##
#########################################################

data modify storage nevlobby:games list[-1].manual.sections[2].entries[{name:"Pozioni"}].entries append value {name:"Pozione del Ringiovanimento",color:"green",kind:"Pozione",\
        icon:{type:"object",object:"atlas",atlas:"minecraft:gui",sprite:"mob_effect/regeneration"},\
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

data modify storage nevlobby:games list[-1].manual.sections[2].entries[{name:"Pozioni"}].entries append value {name:"Pozione della Furia",color:"dark_red",kind:"Pozione",\
        icon:{type:"object",object:"atlas",atlas:"minecraft:gui",sprite:"mob_effect/strength"},\
        summary:"Infliggi più danni per una breve durata",\
        description:[\
            "Aumenta i danni dei tuoi colpi e delle tue abilità",\
            "Se ne prendi un'altra la durata riparte, il bonus non si somma"\
        ],\
        stats:[\
            {label:"Danni",value:"+20%"},\
            {label:"Durata",value:"7 secondi"}\
        ]}

data modify storage nevlobby:games list[-1].manual.sections[2].entries[{name:"Pozioni"}].entries append value {name:"Pozione del Ghiaccio",color:"aqua",kind:"Pozione",\
        icon:{type:"object",object:"atlas",atlas:"minecraft:items",sprite:"item/snowball"},\
        item:"snowball",\
        summary:"I tuoi colpi di spada rallentano e indeboliscono",\
        description:[\
            "Ogni colpo di spada applica Rallentamento e Debolezza a chi colpisci",\
            "Un altro colpo fa ripartire le durate, le percentuali non si sommano",\
            "Si somma ad altre fonti di Rallentamento e Debolezza"\
        ],\
        stats:[\
            {label:"Durata",value:"7 secondi"},\
            {label:"Rallentamento",value:"-40% movimento e salto per 2 secondi"},\
            {label:"Debolezza",value:"20% per 2 secondi"}\
        ]}
