data modify storage arenaproject:ability_data/utility skills set value [\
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
            destinationPreview:1b,\
        },\
        display: {\
            name:"Teletrasporto dell'End",\
            headName:"ᴛᴇʟᴇᴛʀᴀꜱᴘᴏʀᴛᴏ ᴅᴇʟʟ'ᴇɴᴅ",\
            headText:1,\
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
            ignoreSummons:1b,\
            condition:{area:"true"}\
        },\
        display: {\
            name:"Impulso magnetico",\
            headName:"ɪᴍᴘᴜʟꜱᴏ ᴍᴀɢɴᴇᴛɪᴄᴏ",\
            headText:1,\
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
            abilityName:"cow_horde",\
            abilityType:"utility",\
            abilityEffect:"control"\
        },\
        technical: {\
            cooldown:40,\
            duration:160,\
            growth:10,\
            power:25,\
            summonMultiplier:2,\
            stun:60,\
            speed:0.05f,\
            probe:0.4f,\
            adultSpeed:0.45f,\
            adultProbe:0.9f,\
            stepInterval:10,\
            count:7,\
            spacing:1.0f,\
            depth:0.3f,\
            forward:0.8f,\
            health:3,\
            healthType:"hits",\
            width:0.6f,\
            height:0.8f,\
            adultWidth:1.0f,\
            adultHeight:1.5f\
        },\
        display: {\
            name:"Orda di mucche",\
            headName:"ᴏʀᴅᴀ ᴅɪ ᴍᴜᴄᴄʜᴇ",\
            headText:1,\
            item:"milk_bucket",\
            icon:{type:"object",object:"atlas",atlas:"minecraft:items",sprite:"item/milk_bucket"},\
            summary:"Evoca un'orda di mucche che travolge i nemici",\
            description:[\
                "Evoca un'orda di mucche davanti a te",\
                "Le mucche avanzano in avanti",\
                "All'inizio sono piccole, dopo un breve ritardo crescono",\
                "Le mucche adulte accelerano",\
                "Si distruggono appena incontrano un nemico o un muro più alto di un blocco",\
                "Al contatto con un nemico, lo stordiscono e lo danneggiano",\
                "Infliggono danni doppi alle evocazioni nemiche"\
            ],\
            stats:[\
                {label:"Ricarica",value:"40 secondi"},\
                {label:"Mucche",value:"7"},\
                {label:"Danno",value:"25"},\
                {label:"Stordimento",value:"3 secondi"},\
                {label:"Durata",value:"8 secondi"},\
                {label:"Velocità",value:"1 blocco al secondo, 9 da adulte"},\
                {label:"Salute",value:"3 colpi"}\
            ]\
        }\
    },\
    {\
        meta: {\
            abilityName:"slime_punch",\
            abilityType:"utility",\
            abilityEffect:"control"\
        },\
        technical: {\
            cooldown:20,\
            delayedCooldown:1b,\
            duration:60,\
            attackBonus:50,\
            knockback:2.8f,\
            bounce:0.3f,\
            growth:0.25f,\
            power:40,\
            stun:60\
        },\
        display: {\
            name:"Pugno dello slime",\
            headName:"ᴘᴜɢɴᴏ ᴅᴇʟʟᴏ ꜱʟɪᴍᴇ",\
            headText:1,\
            item:"slime_ball",\
            icon:{type:"object",object:"atlas",atlas:"minecraft:items",sprite:"item/slime_ball"},\
            summary:"Il tuo prossimo colpo scaraventa via il nemico",\
            cost:["Ricarica: ",{text:"20 secondi",color:"yellow"}],\
            text:[\
                ["Per ",{text:"3 secondi",color:"yellow"}," il tuo prossimo colpo di spada infligge il ",{text:"50% di danno in più",color:"red"}," e scaraventa via il nemico."],\
                ["Se sbatte contro un muro o un altro nemico subisce ",{text:"40 danni",color:"red"}," e ",{text:"Stordimento",color:"#FFA04D",underlined:true,hover_event:{action:"show_text",value:{text:"Non puoi muoverti, saltare, attaccare né usare le abilità",color:"gray"}}}," per ",{text:"3 secondi",color:"yellow"},"."]\
            ],\
            details:[\
                ["Contro un altro nemico, danno e Stordimento valgono per tutti e due"],\
                ["Se vieni stordito prima di colpire, perdi il pugno"],\
                ["Le evocazioni non lo consumano e non vengono scaraventate via"],\
                ["La ricarica parte quando colpisci o quando perdi il pugno"],\
                ["Finché è carico diventi più grande del ",{text:"25%",color:"yellow"}]\
            ]\
        }\
    },\
    {\
        meta: {\
            abilityName:"disarm",\
            abilityType:"utility",\
            abilityEffect:"control"\
        },\
        technical: {\
            cooldown:16,\
            duration:20,\
            lock:100,\
            away:160,\
            spread:1.0f\
        },\
        display: {\
            name:"Disarmo",\
            headName:"ᴅɪꜱᴀʀᴍᴏ",\
            headText:1,\
            item:"stick",\
            icon:{type:"object",object:"atlas",atlas:"minecraft:items",sprite:"item/stick"},\
            summary:"Pari i colpi e fai volare via la spada di chi ti attacca",\
            description:[\
                "Alzi la guardia per un istante",\
                "Se vieni colpito annulli il danno e disarmi chi ti ha attaccato, a qualsiasi distanza",\
                "La sua spada si pianta a terra lì vicino: dopo un po' può riprenderla andandoci sopra, altrimenti torna da sola",\
                "Senza spada non si può attaccare né usare l'abilità offensiva",\
                "Para anche il veleno, le fiamme e i colpi delle evocazioni, ma non il Danno Anello"\
            ],\
            stats:[\
                {label:"Ricarica",value:"16 secondi"},\
                {label:"Guardia",value:"1 secondo"},\
                {label:"Attesa per la spada",value:"5 secondi"},\
                {label:"Ritorno automatico",value:"dopo altri 3 secondi"}\
            ]\
        }\
    },\
]
