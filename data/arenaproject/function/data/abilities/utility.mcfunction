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
            cost:["Ricarica: ",{text:"18 secondi",color:"yellow"}],\
            text:[\
                ["Ti teletrasporti fino a ",{text:"9 blocchi",color:"yellow"}," dove guardi, poi hai il ",{text:"20%",color:"yellow"}," di velocità in più per ",{text:"3 secondi",color:"yellow"},"."]\
            ],\
            details:[\
                ["Ti fermi contro i muri, ma sali i gradini alti fino a un blocco"],\
                ["Tenendo l'abilità in mano vedi dove arriverai"],\
                ["Da immobilizzato non puoi usarla"]\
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
            cost:["Ricarica: ",{text:"35 secondi",color:"yellow"}],\
            text:[\
                ["Teletrasporti su di te tutti i nemici entro ",{text:"7 blocchi",color:"yellow"}," e infliggi loro ",{text:"Immobilizzazione",color:"#B07CFF",underlined:true,hover_event:{action:"show_text",value:{text:"Non puoi muoverti, saltare né usare le abilità di movimento",color:"gray"}}}," per ",{text:"2 secondi",color:"yellow"},"."]\
            ],\
            details:[\
                ["Si attiva solo se c'è almeno un nemico nel raggio"],\
                ["Non ha effetto sulle evocazioni"]\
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
            cost:["Ricarica: ",{text:"40 secondi",color:"yellow"}],\
            text:[\
                ["Evochi ",{text:"7 mucche",color:"yellow"}," che corrono in avanti. Ognuna esplode sul nemico che tocca e infligge ",{text:"25 danni",color:"red"}," e ",{text:"Stordimento",color:"#FFA04D",underlined:true,hover_event:{action:"show_text",value:{text:"Non puoi muoverti, saltare, attaccare né usare le abilità",color:"gray"}}}," per ",{text:"3 secondi",color:"yellow"},"."]\
            ],\
            details:[\
                ["Nei primi ",{text:"0,5 secondi",color:"yellow"}," sono piccole, lente e innocue"],\
                ["Salgono i dislivelli di un blocco, ma esplodono contro recinzioni e muri più alti"],\
                ["Ogni mucca si può distruggere con ",{text:"3 colpi",color:"yellow"}],\
                ["Alle evocazioni nemiche infliggono il doppio"],\
                ["Spariscono dopo ",{text:"8 secondi",color:"yellow"}]\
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
            cost:["Ricarica: ",{text:"16 secondi",color:"yellow"}],\
            text:[\
                ["Alzi la guardia per ",{text:"1 secondo",color:"yellow"},": annulli ogni danno e ",{text:"disarmi",color:"#D9C7A0",underlined:true,hover_event:{action:"show_text",value:{text:"Senza spada non si può attaccare né usare l'abilità offensiva",color:"gray"}}}," chi te lo infligge, a qualsiasi distanza."],\
                ["La sua spada cade lì vicino: può riprenderla dopo ",{text:"5 secondi",color:"yellow"},", altrimenti torna da sola dopo ",{text:"8 secondi",color:"yellow"},"."]\
            ],\
            details:[\
                ["Para anche danni puri, Veleno, fiamme e colpi delle evocazioni, ma non il Danno Anello"],\
                ["Puoi parare più colpi con la stessa guardia"],\
                ["Un colpo parato non applica effetti, e non dà XP né combo"],\
                ["In guardia nessun colpo può respingerti"],\
                ["Una stella di Favore Stellare annulla il disarmo"],\
                ["La ricarica parte subito, anche se non pari niente"]\
            ]\
        }\
    },\
    {\
        meta: {\
            abilityName:"grapple",\
            abilityType:"utility",\
            abilityEffect:"movement"\
        },\
        technical: {\
            cooldown:30,\
            delayedCooldown:1b,\
            range:1.2f,\
            ignoreSummons:1b,\
            motion:11,\
            lift:190,\
            gravity:30,\
            duration:60,\
            rope:50,\
            window:160,\
            hookWindow:60,\
            stun:60,\
            minDistance:12,\
            xp:20,\
            boost:100,\
            speed:0.2f\
        },\
        display: {\
            name:"Rampino",\
            headName:"ʀᴀᴍᴘɪɴᴏ",\
            headText:1,\
            recast:{headText:1},\
            item:"lead",\
            icon:{type:"object",object:"atlas",atlas:"minecraft:items",sprite:"item/lead"},\
            summary:"Lanci un gancio e voli dove si pianta, o contro il nemico che prende",\
            cost:["Ricarica: ",{text:"30 secondi",color:"yellow"}],\
            text:[\
                ["Lanci un gancio. Se si pianta in un blocco hai ",{text:"8 secondi",color:"yellow"}," per riattivare l'abilità e volare fin lì. Dopo un volo di almeno ",{text:"12 blocchi",color:"yellow"}," ottieni ",{text:"20 XP",color:"yellow"}," e il ",{text:"20%",color:"yellow"}," di velocità in più per ",{text:"5 secondi",color:"yellow"},"."],\
                ["Se aggancia un nemico hai ",{text:"3 secondi",color:"yellow"}," per riattivarla: vi scontrate a metà strada e subite tutti e due ",{text:"Stordimento",color:"#FFA04D",underlined:true,hover_event:{action:"show_text",value:{text:"Non puoi muoverti, saltare, attaccare né usare le abilità",color:"gray"}}}," per ",{text:"3 secondi",color:"yellow"},"."]\
            ],\
            details:[\
                ["Se sbatti contro un muro prima di arrivare, subisci Stordimento per ",{text:"3 secondi",color:"yellow"}],\
                ["In volo puoi correggere la direzione con i tasti di movimento"],\
                ["La corda si spezza oltre i ",{text:"50 blocchi",color:"yellow"}],\
                ["Da stordito perdi il gancio. Da immobilizzato non puoi usarlo né farti lanciare"],\
                ["Attraversa le evocazioni, e si spezza sulla guardia di Disarmo"],\
                ["Un nemico che non può essere respinto resta fermo: voli tu fino a lui"],\
                ["La ricarica parte quando arrivi o perdi il gancio"]\
            ]\
        }\
    },\
]
