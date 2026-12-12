data modify storage arenaproject:ability_data/offensive skills set value [\
    {\
        meta: {\
            abilityName:"cookie_blaster",\
            abilityType:"offensive",\
            abilityEffect:"damage"\
        },\
        technical: {\
            cost:50,\
            range:1.5f,\
            power:11,\
            distance:9,\
            motion:17,\
            count:7,\
            spread:7\
        },\
        display: {\
            name:"Spara Biscotto",\
            item:"cookie",\
            icon:{type:"object",object:"atlas",atlas:"minecraft:items",sprite:"item/cookie"},\
            summary:"Spara una raffica di biscotti a corto raggio",\
            description:[\
                "Spara una raffica di biscotti davanti a te",\
                "Ogni biscotto infligge danno al nemico che colpisce",\
                "I biscotti deviano leggermente in modo casuale"\
            ],\
            stats:[\
                {label:"Costo",value:"50 energia"},\
                {label:"Danno",value:"11 per biscotto"},\
                {label:"Biscotti",value:"7"},\
                {label:"Deviazione",value:"7° rispetto alla visuale"},\
                {label:"Raggio d'impatto",value:"1,5 blocchi"},\
                {label:"Durata del volo",value:"9 tick"},\
                {label:"Velocità",value:"17"}\
            ]\
        }\
    },\
    {\
        meta: {\
            abilityName:"freeze_breath",\
            abilityType:"offensive",\
            abilityEffect:"damage"\
        },\
        technical: {\
            cost:90,\
            distance:6f,\
            shape:{stepLength:0.06f,growth:0.0175f,rangeGrowth:0.025f,minRange:0.5f,twist:7.5f,startAngle:198.43f},\
            power:110,\
            blockedReduction:50,\
            slow:40,\
            jumpSlow:40,\
            duration:60\
        },\
        display: {\
            name:"Respiro congelante",\
            item:"packed_ice",\
            icon:{type:"object",object:"atlas",atlas:"minecraft:blocks",sprite:"block/packed_ice"},\
            summary:"Soffia un cono di ghiaccio che danneggia e rallenta",\
            description:[\
                "Soffia un cono di ghiaccio davanti a te, che si allarga con la distanza",\
                "Infligge danno e rallenta i nemici colpiti",\
                "Il danno si riduce se il nemico è coperto da un muro"\
            ],\
            stats:[\
                {label:"Costo",value:"90 energia"},\
                {label:"Distanza",value:"6 blocchi"},\
                {label:"Danno",value:"110"},\
                {label:"Rallentamento",value:"-40% movimento e salto per 3 secondi"},\
                {label:"Danno se coperto",value:"-50%"}\
            ]\
        }\
    },\
    {\
        meta: {\
            abilityName:"lightning_strike",\
            abilityType:"offensive",\
            abilityEffect:"damage"\
        },\
        technical: {\
            cost:75,\
            range:3f,\
            power:100,\
            duration:20,\
            charge:20,\
            condition:{raycast:"true",range:24f}\
        },\
        display: {\
            name:"Colpo folgorante",\
            item:"glowstone_dust",\
            icon:{type:"object",object:"atlas",atlas:"minecraft:items",sprite:"item/glowstone_dust"},\
            summary:"Un fulmine colpisce il punto che guardi dopo un breve ritardo",\
            description:[\
                "Crea una zona d'impatto dove guardi",\
                "Dopo un breve ritardo esplode, danneggia e immobilizza"\
            ],\
            stats:[\
                {label:"Costo",value:"75 energia"},\
                {label:"Danno",value:"100"},\
                {label:"Gittata",value:"24 blocchi"}\
            ]\
        }\
    },\
    {\
        meta: {\
            abilityName:"flame_sword",\
            abilityType:"offensive",\
            abilityEffect:"damage"\
        },\
        technical: {\
            cost:80,\
            duration:40,\
            hit:2,\
            max_hit:9,\
            range: 3.0,\
        },\
        display: {\
            name:"Spada di fiamme",\
            item:"blaze_rod",\
            icon:{type:"object",object:"atlas",atlas:"minecraft:items",sprite:"item/blaze_rod"},\
            summary:"I colpi di spada infliggono danno extra in base alla combo",\
            description:[\
                "I tuoi colpi di spada infliggono danno extra in base alla combo",\
                "Aumenta la portata dei tuoi colpi"\
            ],\
            stats:[\
                {label:"Costo",value:"80 energia"},\
                {label:"Portata",value:"+3 blocchi"}\
            ]\
        }\
    }\
]
