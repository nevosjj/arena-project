##############################################################
## Non chiamata da nessuno: archivio abilità ritirate       ##
## Relitto: Colpo folgorante (lightning_strike)             ##
## Aggiunge i suoi dati in fondo a                          ##
## arenaproject:ability_data/offensive                      ##
## Il codice resta in                                       ##
## arenaproject:skills/list/offensive/lightning_strike      ##
##############################################################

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
            {label:"Costo",value:"75 energia"},\
            {label:"Danno",value:"100"},\
            {label:"Gittata",value:"24 blocchi"}\
        ]\
    }\
}
