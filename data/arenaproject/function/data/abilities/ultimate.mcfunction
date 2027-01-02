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
            cost:["Pronta dopo ",{text:"70 secondi",color:"yellow"}," dall'inizio del round"],\
            text:[\
                ["Bersagli un nemico visibile entro ",{text:"10 blocchi",color:"yellow"}," ed evochi un ragno madre, che gli salta addosso fino alla fine del round."],\
                ["Ogni salto infligge ",{text:"24 danni",color:"red"}," e ",{text:"Veleno",color:"#8FD14F",underlined:true,hover_event:{action:"show_text",value:{text:"Perdi 7 punti salute al secondo",color:"gray"}}}," per ",{text:"3 secondi",color:"yellow"},". Quando muore si divide in ",{text:"3 ragnetti",color:"yellow"}," da ",{text:"8 danni",color:"red"},"."]\
            ],\
            details:[\
                ["La madre salta ",{text:"1 secondo",color:"yellow"}," dopo l'atterraggio, i ragnetti dopo ",{text:"0,5 secondi",color:"yellow"}],\
                ["La madre si uccide con ",{text:"9 colpi",color:"yellow"},", un ragnetto con ",{text:"3",color:"yellow"}],\
                ["I ragnetti non avvelenano"],\
                ["Se il bersaglio muore, passa al nemico più vicino"],\
                ["Mentre salta è un proiettile: il Tornado lo respinge"]\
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
            cost:["Pronta dopo ",{text:"70 secondi",color:"yellow"}," dall'inizio del round"],\
            text:[\
                ["Per ",{text:"12 secondi",color:"yellow"}," assorbi il ",{text:"50%",color:"yellow"}," dei danni, che fanno crescere le tue spine. Crescono anche da sole, di ",{text:"10",color:"yellow"}," al secondo."],\
                ["Dopo ",{text:"4 secondi",color:"yellow"}," puoi riattivarla per spararle: infliggono i danni accumulati, fino a ",{text:"200",color:"red"},", ai nemici entro ",{text:"5 blocchi",color:"yellow"},"."]\
            ],\
            details:[\
                ["Se non la riattivi, le spine partono da sole alla fine"],\
                ["I danni puri ignorano l'armatura e non fanno crescere le spine"],\
                ["Con le spine al massimo continui ad assorbire i danni"]\
            ]\
        }\
    }\
]
