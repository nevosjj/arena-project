data modify storage arenaproject:ability_data/ultimate skills set value [\
    {\
        meta: {\
            abilityName:"broodmother",\
            abilityType:"ultimate",\
            abilityEffect:"damage"\
        },\
        technical: {\
            cooldown:70,\
            condition:{raycast:"true",range:10f},\
            power:24,\
            poison:1b,\
            poisonDuration:60,\
            jumpInterval:20,\
            jumpMotion:8,\
            jumpPitch:-30,\
            range:1.6f,\
            ignoreSummons:1b,\
            health:9,\
            healthType:"hits",\
            width:1.5f,\
            height:1.0f,\
            mob:"spider",\
            scale:1.0f,\
            spawnScale:0.35f,\
            childPower:8,\
            childHealth:3,\
            childJumpSpeed:100,\
            childRange:1.0f,\
            childWidth:0.6f,\
            childHeight:0.45f,\
            childMob:"cave_spider",\
            childScale:0.5f,\
            childLaunch:8\
        },\
        display: {\
            name:"Ragno madre",\
            headName:"ʀᴀɢɴᴏ ᴍᴀᴅʀᴇ",\
            headText:1,\
            item:"spider_spawn_egg",\
            icon:{type:"object",object:"atlas",atlas:"minecraft:items",sprite:"item/spider_spawn_egg"},\
            summary:"Evoca un ragno che salta verso il bersaglio e si divide alla morte",\
            description:[\
                "Bersaglia un nemico visibile per attivare",\
                "Evoca un ragno per tutta la durata del round",\
                "Salta periodicamente verso il bersaglio",\
                "Al primo nemico che tocca infligge danno ed applica Veleno",\
                "In volo è considerato un proiettile",\
                "Quando viene ucciso, si separa in tre ragnetti",\
                "I ragnetti hanno statistiche minori e non infliggono Veleno",\
                "Possono essere uccisi da abilità e colpi di spada"\
            ],\
            stats:[\
                {label:"Pronta dopo",value:"70 secondi dall'inizio del round"},\
                {label:"Gittata d'aggancio",value:"10 blocchi"},\
                {label:"Danno",value:"24 per salto"},\
                {label:"Veleno",value:"3 secondi"},\
                {label:"Intervallo di salto",value:"1 secondo"},\
                {label:"Salute",value:"9 colpi"},\
                {label:"Ragnetti",value:"3, con 8 di danno e 3 colpi di salute"}\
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
            cooldown:80,\
            duration:400,\
            distance:8,\
            destinationPreview:1b,\
            health:250,\
            width:0.85f,\
            height:1.25f,\
            rebirthDelay:41,\
            rebirthHealth:15,\
            weaknessPower:25,\
            weaknessDuration:100\
        },\
        display: {\
            name:"Uovo di fenice",\
            headName:"ᴜᴏᴠᴏ ᴅɪ ꜰᴇɴɪᴄᴇ",\
            headText:1,\
            item:"gunpowder",\
            icon:{type:"object",object:"atlas",atlas:"minecraft:items",sprite:"item/gunpowder"},\
            summary:"Se muori mentre l'uovo esiste, rinasci nella sua posizione",\
            cost:["Pronta dopo ",{text:"80 secondi",color:"yellow"}," dall'inizio del round"],\
            text:[\
                ["Evochi un uovo fino a ",{text:"8 blocchi",color:"yellow"}," davanti a te, che resta lì per ",{text:"20 secondi",color:"yellow"},"."],\
                ["Se muori mentre c'è l'uovo, dopo ",{text:"2 secondi",color:"yellow"}," rinasci nella sua posizione con il ",{text:"15% della vita",color:"green"}," e ",{text:"Debolezza",color:"#C58BD9",underlined:true,hover_event:{action:"show_text",value:{text:"Infliggi meno danni, con la spada e con le abilità",color:"gray"}}}," del ",{text:"25%",color:"yellow"}," per ",{text:"5 secondi",color:"yellow"},"."]\
            ],\
            details:[\
                ["L'uovo ha ",{text:"250 punti salute",color:"yellow"},": abilità e spada possono distruggerlo"],\
                ["Se lo distruggono mentre stai rinascendo, muori davvero"],\
                ["Rinascendo perdi XP, effetti, Barriera, Rigenerazione e abilità attive"],\
                ["Le ricariche e le tue evocazioni invece restano"],\
                ["Si ferma contro i muri: tenendo l'abilità in mano vedi dove apparirà"]\
            ]\
        }\
    },\
    {\
        meta: {\
            abilityName:"cactus_armor",\
            abilityType:"ultimate",\
            abilityEffect:"buff"\
        },\
        technical: {\
            cooldown:70,\
            duration:240,\
            readyDelay:80,\
            absorb:50,\
            growth:5,\
            maxSpines:200,\
            range:5\
        },\
        display: {\
            name:"Armatura cactus",\
            headName:"ᴀʀᴍᴀᴛᴜʀᴀ ᴄᴀᴄᴛᴜꜱ",\
            headText:1,\
            recast:{headText:0},\
            item:"cactus",\
            icon:{type:"object",object:"atlas",atlas:"minecraft:blocks",sprite:"block/cactus_side"},\
            summary:"Trasforma in spine parte dei danni che subisci, poi sparale tutte insieme",\
            description:[\
                "Ti ricopri di spine per una breve durata",\
                "Le spine crescono nei seguenti modi:",\
                {sub:"Passivamente"},\
                {sub:"Subendo danni non puri, assorbendone una parte"},\
                "Dopo un breve ritardo puoi riattivare l'abilità",\
                "La riattivazione fa esplodere le spine in un'area, restituendo tutti i danni delle spine accumulati",\
                "Se non la riattivi, le spine esplodono da sole a fine durata",\
                "Esiste un massimo di danni"\
            ],\
            stats:[\
                {label:"Pronta dopo",value:"70 secondi dall'inizio del round"},\
                {label:"Durata",value:"12 secondi"},\
                {label:"Danni assorbiti",value:"50%"},\
                {label:"Crescita passiva",value:"10 danni al secondo"},\
                {label:"Danno massimo",value:"200"},\
                {label:"Ritardo di riattivazione",value:"4 secondi"},\
                {label:"Raggio",value:"5 blocchi"}\
            ]\
        }\
    }\
]
