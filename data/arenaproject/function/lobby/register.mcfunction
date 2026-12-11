##########################################################
## Chiamata da #nevlobby:register                       ##
## (nevlobby:load/registry)                             ##
## Iscrive Arena nel registro dei giochi della lobby    ##
## (nevlobby:games list): id, nome, descrizione e       ##
## icona (card della home), modalità                    ##
## modes: players = giocatori per partita,              ##
## quick = 1b se ha la coda rapida, teams = 2 se si     ##
## gioca in due team (scelta del team nelle stanze),    ##
## min = minimo per avviare una custom (se manca:       ##
## players), icon e description (card della pagina      ##
## del gioco)                                           ##
## api: funzioni che la lobby chiama. Si aggiungono     ##
## solo quando esistono (manca recording_page)          ##
##########################################################

data modify storage nevlobby:games list append value {\
    id:"arenaproject",\
    name:"Arena Project",\
    description:"Combatti in un'arena con abilità epiche!",\
    icon:"minecraft:netherite_sword",\
    modes:[\
        {id:"1v1", name:"1v1", players:2, teams:2, quick:1b,\
            icon:"minecraft:wither_skeleton_skull",\
            description:"Uno contro uno: scegli le abilità, sopravvivi e abbatti l'avversario."}\
    ],\
    api:{\
        setup:"arenaproject:lobby/setup",\
        start:"arenaproject:lobby/start",\
        close:"arenaproject:lobby/close",\
        on_leave:"arenaproject:lobby/on_leave",\
        cleanup_player:"arenaproject:lobby/cleanup_player",\
        spectate:"arenaproject:lobby/spectate"\
    }\
}
