data modify storage arenaproject:ability_data/ultimate skills set value [\
    {\
        meta: {\
            abilityName:"doom_shroom",\
            abilityType:"ultimate",\
            abilityEffect:"damage"\
        },\
        technical: {\
            cooldown:60,\
        },\
        display: {\
            name:"Fungo Apocalittico",\
            item:"brown_mushroom",\
            icon:{type:"object",object:"atlas",atlas:"minecraft:blocks",sprite:"block/brown_mushroom"},\
            summary:"Pianta un fungo che cresce, danneggia nel raggio ed esplode",\
            description:[\
                "Pianti un fungo sulla tua posizione",\
                "Cresce nel tempo e danneggia i nemici nel raggio",\
                "Alla fine della crescita esplode",\
                "Può essere distrutto dai nemici"\
            ],\
            stats:[\
                {label:"Ricarica",value:"60 secondi"},\
                {label:"Durata della crescita",value:"20 secondi"},\
                {label:"Raggio",value:"15 blocchi"},\
                {label:"Danno",value:"10 al secondo"},\
                {label:"Danno dell'esplosione",value:"500"},\
                {label:"Salute",value:"500"}\
            ]\
        }\
    },\
    {\
        meta: {\
            abilityName:"broodmother",\
            abilityType:"ultimate",\
            abilityEffect:"damage"\
        },\
        technical: {\
            cooldown:75,\
            condition:{raycast:"true",range:10f},\
            power:18,\
            poison:1b,\
            poisonDuration:60,\
            jumpInterval:20,\
            jumpOffset:750,\
            range:1.6f,\
            ignoreSummons:1b,\
            health:9,\
            healthType:"hits",\
            width:1.9f,\
            height:1.25f,\
            scale:1.25f,\
            childPower:6,\
            childHealth:3,\
            childJumpSpeed:100,\
            childRange:1.0f,\
            childWidth:0.6f,\
            childHeight:0.45f,\
            childScale:0.35f,\
            childLaunch:6\
        },\
        display: {\
            name:"Ragno madre",\
            item:"spider_spawn_egg",\
            icon:{type:"object",object:"atlas",atlas:"minecraft:items",sprite:"item/spider_spawn_egg"},\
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
            ]\
        }\
    },\
    {\
        meta: {\
            abilityName:"phoenix_egg",\
            abilityType:"ultimate",\
            abilityEffect:"buff"\
        },\
        technical: {\
            cooldown:90,\
        },\
        display: {\
            name:"Uovo di fenice",\
            item:"gunpowder",\
            icon:{type:"object",object:"atlas",atlas:"minecraft:items",sprite:"item/gunpowder"},\
            summary:"Se muori mentre l'uovo esiste, rinasci sull'uovo",\
            description:[\
                "Evochi un uovo di fenice personale per una durata",\
                "Se muori mentre l'uovo esiste, rinasci sull'uovo dopo un breve ritardo",\
                "Dopo la rinascita i tuoi danni sono ridotti per una breve durata",\
                "L'uovo può essere distrutto con abilità e colpi corpo a corpo"\
            ],\
            stats:[\
                {label:"Ricarica",value:"90 secondi"},\
                {label:"Durata",value:"20 secondi"},\
                {label:"Vita alla rinascita",value:"10% della vita massima"},\
                {label:"Riduzione danni",value:"-80% per 7 secondi"},\
                {label:"Salute",value:"18 colpi"}\
            ]\
        }\
    },\
    {\
        meta: {\
            abilityName:"steal_chest",\
            abilityType:"ultimate",\
            abilityEffect:"buff"\
        },\
        technical: {\
            cooldown:40,\
        },\
        display: {\
            name:"Cassa del furto",\
            item:"ender_chest",\
            icon:{type:"object",object:"atlas",atlas:"minecraft:items",sprite:"item/ender_eye"},\
            summary:"Copia e potenzia l'ultima abilità usata dal nemico",\
            description:[\
                "Copi l'ultima abilità usata dal nemico più vicino",\
                "L'abilità copiata ha statistiche potenziate"\
            ],\
            stats:[\
                {label:"Ricarica",value:"40 secondi"},\
                {label:"Potenziamento",value:"+10%"}\
            ]\
        }\
    }\
]
