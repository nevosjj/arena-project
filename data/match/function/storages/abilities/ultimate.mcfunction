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
            abilityEffect:"buff"\
        },\
        technical: {\
            cooldown:75,\
        },\
        display: {\
            name:"Ragno madre",\
            item:"spider_spawn_egg",\
            icon:{type:"object",object:"atlas",atlas:"minecraft:items",sprite:"item/spider_spawn_egg"},\
            summary:"Evoca un ragno che salta sul bersaglio e si divide alla morte",\
            description:[\
                "Evochi un ragno per una lunga durata",\
                "Salta periodicamente sul bersaglio e lo danneggia",\
                "Può essere ucciso con abilità e colpi corpo a corpo",\
                "Quando muore si divide in ragni più piccoli"\
            ],\
            stats:[\
                {label:"Ricarica",value:"75 secondi"},\
                {label:"Danno",value:"18 per salto"},\
                {label:"Intervallo di salto",value:"2 secondi"},\
                {label:"Salute",value:"6 colpi"},\
                {label:"Ragni figli",value:"1/3 di danno e salute"}\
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
