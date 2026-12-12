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
## modes[].options: valori che il master di una custom  ##
## può cambiare. id = nome del campo in                 ##
## matchmaking:storages/modes/<modalità> (setup li      ##
## unisce a quei dati), prefix e suffix = testo attorno ##
## al valore. I default vanno tenuti uguali a quelli    ##
## di storages/modes                                    ##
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
            description:"Uno contro uno: scegli le abilità, sopravvivi e abbatti l'avversario.",\
            options:[\
                {id:"maxHealth", name:"Vita", prefix:"", suffix:" HP", default:2000, min:500, max:5000, step:100},\
                {id:"attack", name:"Attacco", prefix:"", suffix:"", default:10, min:0, max:100, step:5},\
                {id:"overtime", name:"Inizio overtime", prefix:"", suffix:" s", default:120, min:30, max:300, step:10},\
                {id:"overtimeDamage", name:"Danno overtime", prefix:"+", suffix:"%", default:33, min:0, max:200, step:1},\
                {id:"expGain", name:"XP al secondo", prefix:"", suffix:" XP", default:8, min:0, max:20, step:1},\
                {id:"expMelee", name:"XP per colpo", prefix:"", suffix:" XP", default:4, min:0, max:20, step:1},\
                {id:"comboXPgain", name:"XP bonus combo", prefix:"", suffix:" XP", default:2, min:0, max:20, step:1}\
            ]}\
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
