data modify storage ability_data:utility skills set value [\
    {\
        meta: {\
            abilityName:"end_teleport",\
            abilityType:"utility",\
            abilityEffect:"movement"\
        },\
        technical: {\
            cooldown:18,\
            range:9f,\
            speedPower:20f,\
            duration:60,\
        },\
        display: {\
            name:"Teletrasporto dell'End",\
            item:"ender_pearl",\
            icon:{type:"object",object:"atlas",atlas:"minecraft:items",sprite:"item/ender_pearl"},\
            summary:"Ti teletrasporta in avanti e ti rende più veloce",\
            description:[\
                "Ti teletrasporti in avanti, nella direzione in cui guardi",\
                "Non puoi attraversare i blocchi",\
                "Dopo il teletrasporto ottieni velocità di movimento"\
            ],\
            stats:[\
                {label:"Ricarica",value:"18 secondi"},\
                {label:"Distanza",value:"9 blocchi"},\
                {label:"Velocità",value:"+20% per 3 secondi"}\
            ]\
        }\
    },\
    {\
        meta: {\
            abilityName:"magnetic_impulse",\
            abilityType:"utility",\
            abilityEffect:"control"\
        },\
        technical: {\
            cooldown:35,\
            duration:40,\
            range:7f,\
            immobilization:2,\
            ignoreSummons:1b,\
            condition:{area:"true"}\
        },\
        display: {\
            name:"Impulso magnetico",\
            item:"copper_ingot",\
            icon:{type:"object",object:"atlas",atlas:"minecraft:items",sprite:"item/copper_ingot"},\
            summary:"Attira su di te i nemici vicini e li immobilizza",\
            description:[\
                "Teletrasporta sulla tua posizione i nemici nel raggio",\
                "Li immobilizza per una breve durata",\
                "Non ha effetto sulle evocazioni"\
            ],\
            stats:[\
                {label:"Ricarica",value:"35 secondi"},\
                {label:"Raggio",value:"7 blocchi"},\
                {label:"Immobilizzazione",value:"2 secondi"}\
            ]\
        }\
    },\
    {\
        meta: {\
            abilityName:"switch",\
            abilityType:"utility",\
            abilityEffect:"movement"\
        },\
        technical: {\
            cooldown:25,\
            delayedCooldown:1b,\
            charge:40,\
            distance:8,\
            duration:40,\
            condition:{raycast:"true",range:16f},\
        },\
        display: {\
            name:"Scambio",\
            item:"repeater",\
            icon:{type:"object",object:"atlas",atlas:"minecraft:items",sprite:"item/repeater"},\
            summary:"Scambia la tua posizione con quella di un nemico",\
            description:[\
                "Aggancia un nemico visibile davanti a te",\
                "Dopo un breve ritardo vi scambiate di posizione"\
            ],\
            stats:[\
                {label:"Ricarica",value:"25 secondi"},\
                {label:"Gittata",value:"16 blocchi"}\
            ]\
        }\
    },\
]
