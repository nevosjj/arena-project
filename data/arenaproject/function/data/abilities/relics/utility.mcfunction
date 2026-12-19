###############################################################
## Non chiamata da nessuno: archivio abilità ritirate        ##
## Relitto: Scambio (switch)                                 ##
## Aggiunge i suoi dati in fondo a                           ##
## arenaproject:ability_data/utility                         ##
## Il codice resta in                                        ##
## arenaproject:skills/list/utility/switch                   ##
## Riga tolta da tick/skills il 2026-12-20, da rimettere per ##
## usarla:                                                   ##
## execute as @e[type=marker,tag=switch.marker,tag=ready]    ##
## at @s run function arenaproject:skills/list/utility/      ##
## switch/tick with entity @s data                           ##
###############################################################

data modify storage arenaproject:ability_data/utility skills append value {\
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
}
