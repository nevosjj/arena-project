##########################################################
## Chiamata da #nevlobby:register                       ##
## (nevlobby:load/registry)                             ##
## Iscrive Arena nel registro dei giochi della lobby    ##
## (nevlobby:games list): id, nome, descrizione e       ##
## icona (card della home e del registro partite),      ##
## modalità                                             ##
## modes: players = giocatori per partita,              ##
## quick = 1b se ha la coda rapida, teams = 2 se si     ##
## gioca in due team (scelta del team nelle stanze),    ##
## min = minimo per avviare una custom (se manca:       ##
## players), description (tooltip del pulsante "Coda")  ##
## api: funzioni che la lobby chiama. Si aggiungono     ##
## solo quando esistono                                 ##
##########################################################

data modify storage nevlobby:games list append value {\
    id:"arenaproject",\
    name:"Arena Project",\
    description:"Combatti in un'arena con abilità epiche!",\
    icon:"minecraft:diamond_helmet",\
    modes:[\
        {id:"1v1", name:"1v1", players:2, teams:2, quick:1b,\
            description:"Uno contro uno: scegli le abilità, sopravvivi e abbatti l'avversario."}\
    ],\
    api:{\
        setup:"arenaproject:lobby/setup",\
        start:"arenaproject:lobby/start",\
        close:"arenaproject:lobby/close",\
        on_leave:"arenaproject:lobby/on_leave",\
        cleanup_player:"arenaproject:lobby/cleanup_player",\
        spectate:"arenaproject:lobby/spectate",\
        recording_page:"arenaproject:lobby/recording_page"\
    }\
}
