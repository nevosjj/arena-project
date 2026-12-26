#################################################################################
## Chiamata da #nevlobby:register                                              ##
## (nevlobby:load/registry)                                                    ##
## Iscrive Arena nel registro dei giochi della lobby                           ##
## (nevlobby:games list): id, nome, descrizione, modalità                      ##
## logo: nome come si vede nell'NPC dei giochi e nel registro partite, un solo ##
## componente di testo (sprite e nome). Se manca, la                           ##
## lobby usa name                                                              ##
## modes: players = giocatori per partita,                                     ##
## quick = 1b se ha la coda rapida, teams = 2 se si                            ##
## gioca in due team (scelta del team nelle stanze),                           ##
## min = minimo per avviare una custom (se manca:                              ##
## players), description (tooltip del pulsante "Coda")                         ##
## modes[].options: valori che il master di una custom                         ##
## può cambiare. id = nome del campo in                                        ##
## arenaproject:data/modes/<modalità> (setup li                                ##
## unisce a quei dati), prefix e suffix = testo attorno                        ##
## al valore. I default vanno tenuti uguali a quelli                           ##
## di arenaproject:data/modes (oggi 1v1 e 2v2 uguali)                          ##
## Ogni modalità vuole i suoi arenaproject:data/modes,                         ##
## maps e powerups (lobby/setup/data)                                          ##
## prefs: preferenze del giocatore, salvate dalla lobby                        ##
## (nevlobby:prefs/*). type:"bool" (1|0) oppure numero                         ##
## con prefix, suffix, min, max, step. Arrivano tutte                          ##
## (anche i default) in request.players[].prefs                                ##
## type:"choice": una voce di choices [{id, name,                              ##
## icon?, description?}], default e valore = id (parole                        ##
## semplici, senza namespace)                                                  ##
## pref_sections: sezioni del dialog; section di ogni                          ##
## preferenza = id della sezione                                               ##
## patches: patch notes, in lobby/register/patch                               ##
## manual: manuale di gioco, in lobby/register/manual                          ##
## picks_catalog: catalogo delle scelte per pick rate e win rate (le abilità), ##
## {groups:[{name, color, icon, entries:[{id, name, icon}]}]}, id = quello     ##
## di players[].picks nel risultato. In lobby/register/manual                  ##
## cosmetics: cosmetici, [{id, name, choices:[{id, name}]}], copia di          ##
## arenaproject:cosmetics catalog (Arena li controlla da lì). Il giocatore     ##
## ne ha uno per id nel suo record della lobby: arriva in                      ##
## request.players[].cosmetics.<id>. Oggi li assegna solo l'admin              ##
## (nevlobby:cmd, pagina Cosmetici). execution = giustiziamento, vale quello   ##
## di chi uccide (animation/deaths/<id>). hat = cappello, block = cosa porta   ##
## in testa; vince sull'impostazione Testa (outfit/setup)                      ##
## api: funzioni che la lobby chiama. Si aggiungono                            ##
## solo quando esistono                                                        ##
#################################################################################

# Cosmetici (catalogo di Arena, poi copiato nella voce del registro)
data modify storage arenaproject:cosmetics catalog set value [\
    {id:"execution", name:"Giustiziamento", choices:[\
        {id:"standard", name:"Standard"},\
        {id:"incineration", name:"Incenerimento"},\
        {id:"blood_burst", name:"Esplosione di sangue"},\
        {id:"impaled", name:"Impalato"},\
        {id:"balloon", name:"Palloncino"}\
    ]},\
    {id:"hat", name:"Cappello", choices:[\
        {id:"developer", name:"Developer", block:"command_block"}\
    ]}\
]

data modify storage nevlobby:games list append value {\
    id:"arenaproject",\
    name:"Arena Project",\
    logo:{text:"",extra:[{type:"object",object:"atlas",atlas:"minecraft:items",sprite:"item/blaze_powder"},{text:" "},{text:"ᴀʀᴇɴᴀ ᴘʀᴏᴊᴇᴄᴛ",color:"red",bold:true}]},\
    description:"Combatti in un'arena con abilità epiche!",\
    modes:[\
        {id:"1v1", name:"1v1", players:2, teams:2, quick:1b,\
            description:"Uno contro uno: scegli le abilità, sopravvivi e abbatti l'avversario.",\
            options:[\
                {id:"playerLives", name:"Vite", prefix:"", suffix:"", default:2, min:1, max:5, step:1},\
                {id:"maxHealth", name:"Vita", prefix:"", suffix:" HP", default:2000, min:500, max:5000, step:100},\
                {id:"attack", name:"Attacco", prefix:"", suffix:"", default:10, min:0, max:100, step:5},\
                {id:"overtime", name:"Inizio overtime", prefix:"", suffix:" s", default:120, min:30, max:300, step:10},\
                {id:"overtimeDamage", name:"Danno overtime", prefix:"+", suffix:"%", default:33, min:0, max:200, step:1},\
                {id:"expGain", name:"XP al secondo", prefix:"", suffix:" XP", default:8, min:0, max:20, step:1},\
                {id:"expMelee", name:"XP per colpo", prefix:"", suffix:" XP", default:4, min:0, max:20, step:1},\
                {id:"comboXPgain", name:"XP bonus combo", prefix:"", suffix:" XP", default:2, min:0, max:20, step:1}\
            ]},\
        {id:"2v2", name:"2v2", players:4, teams:2, quick:1b,\
            description:"Due contro due: vite di squadra, niente fuoco amico. Il round lo vince l'ultima squadra in piedi.",\
            options:[\
                {id:"playerLives", name:"Vite", prefix:"", suffix:"", default:2, min:1, max:5, step:1},\
                {id:"maxHealth", name:"Vita", prefix:"", suffix:" HP", default:2000, min:500, max:5000, step:100},\
                {id:"attack", name:"Attacco", prefix:"", suffix:"", default:10, min:0, max:100, step:5},\
                {id:"overtime", name:"Inizio overtime", prefix:"", suffix:" s", default:120, min:30, max:300, step:10},\
                {id:"overtimeDamage", name:"Danno overtime", prefix:"+", suffix:"%", default:33, min:0, max:200, step:1},\
                {id:"expGain", name:"XP al secondo", prefix:"", suffix:" XP", default:8, min:0, max:20, step:1},\
                {id:"expMelee", name:"XP per colpo", prefix:"", suffix:" XP", default:4, min:0, max:20, step:1},\
                {id:"comboXPgain", name:"XP bonus combo", prefix:"", suffix:" XP", default:2, min:0, max:20, step:1}\
            ]}\
    ],\
    pref_sections:[\
        {id:"actionbar", name:"Actionbar", description:"Cosa mostrare sopra la barra degli oggetti"},\
        {id:"alerts", name:"Avvisi", description:"Melodie di avviso"},\
        {id:"chat", name:"Chat", description:"Messaggi durante la partita"},\
        {id:"look", name:"Aspetto", description:"Come ti vedono gli altri in partita"}\
    ],\
    prefs:[\
        {section:"actionbar", id:"barHealth", name:"HP", type:"bool", default:1, description:"La tua vita"},\
        {section:"actionbar", id:"barBarrier", name:"Barriera", type:"bool", default:1, description:"Punti barriera rimasti, tra parentesi"},\
        {section:"actionbar", id:"barRecent", name:"Danni recenti", type:"bool", default:1, description:"Danni subiti da poco, tra parentesi"},\
        {section:"actionbar", id:"barRecentTime", name:"Durata danni recenti", prefix:"", suffix:" s", default:2, min:1, max:10, step:1, description:"Dopo quanti secondi senza danni si azzerano"},\
        {section:"actionbar", id:"barRegen", name:"Rigenerazione", type:"bool", default:1, description:"Vita rigenerativa rimasta, tra parentesi"},\
        {section:"actionbar", id:"barCombo", name:"Colpi combo XP", type:"bool", default:1, description:"Colpi consecutivi su quelli necessari per il bonus XP"},\
        {section:"actionbar", id:"barCooldowns", name:"Ricariche", type:"choice", default:"long", description:"Dove vedere i secondi di ricarica delle abilità", choices:[\
            {id:"long", name:"Actionbar lunghe", description:"CTRL, SUPP e ULT nell'actionbar"},\
            {id:"short", name:"Actionbar corte", description:"C, S e U nell'actionbar"},\
            {id:"glass", name:"Numeri sui vetri", description:"La quantità del vetro è il numero di secondi rimasti"}\
        ]},\
        {section:"actionbar", id:"barEffects", name:"Effetti", type:"bool", default:1, description:"Effetti attivi con i secondi rimasti, in fondo"},\
        {section:"alerts", id:"ultReady", name:"Suprema pronta", type:"bool", default:1, description:"Melodia quando l'abilità suprema è pronta"},\
        {section:"alerts", id:"utilReady", name:"Controllo pronta", type:"bool", default:1, description:"Melodia quando l'abilità di controllo è pronta"},\
        {section:"alerts", id:"suppReady", name:"Supporto pronta", type:"bool", default:1, description:"Melodia quando l'abilità di supporto è pronta"},\
        {section:"alerts", id:"lowHealth", name:"Vita bassa", type:"bool", default:1, description:"Melodia quando la vita scende sotto la soglia"},\
        {section:"alerts", id:"lowHealthAt", name:"Soglia vita bassa", prefix:"", suffix:"%", default:25, min:5, max:75, step:5, description:"Percentuale della vita massima"},\
        {section:"chat", id:"chatDamage", name:"Danni da abilità", type:"bool", default:1, description:"Messaggio quando subisci danni da un'abilità"},\
        {section:"chat", id:"chatHeal", name:"Cure istantanee", type:"bool", default:1, description:"Messaggio quando ricevi una cura istantanea"},\
        {section:"look", id:"head", name:"Testa", type:"choice", default:"none", description:"Cosa porti in testa durante la partita", choices:[\
            {id:"none", name:"Nessuna", icon:{type:"object",object:"atlas",atlas:"minecraft:items",sprite:"item/barrier"}},\
            {id:"note_block", name:"Blocco sonoro", icon:{type:"object",object:"atlas",atlas:"minecraft:blocks",sprite:"block/note_block"}},\
            {id:"diamond_ore", name:"Minerale di diamante", icon:{type:"object",object:"atlas",atlas:"minecraft:blocks",sprite:"block/diamond_ore"}},\
            {id:"bricks", name:"Mattoni", icon:{type:"object",object:"atlas",atlas:"minecraft:blocks",sprite:"block/bricks"}},\
            {id:"mossy_cobblestone", name:"Pietrisco muschioso", icon:{type:"object",object:"atlas",atlas:"minecraft:blocks",sprite:"block/mossy_cobblestone"}},\
            {id:"glass", name:"Vetro", icon:{type:"object",object:"atlas",atlas:"minecraft:blocks",sprite:"block/glass"}}\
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

data modify storage nevlobby:games list[{id:"arenaproject"}].cosmetics set from storage arenaproject:cosmetics catalog

# Patch notes
function arenaproject:lobby/register/patch

# Manuale di gioco
function arenaproject:lobby/register/manual
