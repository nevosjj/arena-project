################################################################
## Non chiamata da nessuno: archivio abilità ritirate         ##
## Relitti: Colpo folgorante (lightning_strike) e             ##
## Spada di fiamme (flame_sword)                              ##
## Aggiunge i loro dati in fondo a                            ##
## arenaproject:ability_data/offensive                        ##
## Il codice resta in                                         ##
## arenaproject:skills/list/offensive/<nome>                  ##
## Spada di fiamme (ritirata il 2026-12-16, al suo posto      ##
## Zanne cremisi): agganci tolti, da rimettere per usarla:    ##
## riga in tick/skills, health/auxiliary/attack_hurt          ##
## (get_damage, apply_damage), energia bloccata in            ##
## experience/attack|combo|macro (tag flame_sword.energy),    ##
## spada in match/round/new, tag in match/clean/skill_state,  ##
## objective ap.duration|counter.offensive2 in load/scores    ##
## e match/end/reset_scores                                   ##
## Colpo folgorante: riga tolta da tick/skills il 2026-12-20, ##
## da rimettere per usarla:                                   ##
## execute as @e[type=marker,tag=lightning_strike.loading]    ##
## at @s run function arenaproject:skills/list/offensive/     ##
## lightning_strike/tick with entity @s data                  ##
################################################################

data modify storage arenaproject:ability_data/offensive skills append value {\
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
            {label:"Costo",value:"75 XP"},\
            {label:"Danno",value:"100"},\
            {label:"Gittata",value:"24 blocchi"}\
        ]\
    }\
}

data modify storage arenaproject:ability_data/offensive skills append value {\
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
            {label:"Costo",value:"80 XP"},\
            {label:"Portata",value:"+3 blocchi"}\
        ]\
    }\
}
