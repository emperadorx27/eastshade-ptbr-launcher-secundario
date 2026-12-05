#Requires AutoHotkey v2.0
#SingleInstance Force

; =====================================================================
;  Launcher do Eastshade (traducao PT-BR)
;
;  1. Abre o jogo.
;  2. Espera a janela do jogo aparecer (tela preta do Unity).
;  3. 7 segundos depois, mostra o urso + mensagem + barra ornamental
;     POR CIMA da janela do jogo (cobrindo ela, como uma tela de loading).
;  4. Frases amigaveis aparecem e somem enquanto espera.
;  5. Depois de 2 minutos o aviso some sozinho.
;
;  ARQUIVOS (todos na mesma pasta deste .ahk ao compilar com "Compile script"):
;     urso.png         imagem do urso
;     (nao precisa de fonte.ttf: o texto usa a fonte Georgia do Windows)
;     barra\b01.png ... barra\b30.png   quadros da barra animada
;  O Ahk2Exe embute tudo dentro do .exe (FileInstall).
;
;  USO (Steam > Propriedades > Opcoes de inicializacao):
;     "C:\caminho\do\jogo\LauncherEastshade.exe" %command%
;
;  Sem argumentos (clique duplo / atalho), ele abre o jogo pela Steam
;  usando o SteamAppID abaixo.
; =====================================================================

; ------------------------- CONFIGURACAO ------------------------------
Mensagem        := "Aguarde um momento, o grande urso está aplicando a tradução..."
Aviso           := "Isso pode demorar até 2 minutos."
FraseSeg        := 5                 ; quanto tempo cada frase fica na tela
EmbaralharFrases := true            ; true = ordem aleatoria a cada abertura
FonteNome       := "Fondamento"      ; so usada se voce embutir um fonte.ttf (veja fonteArq abaixo)
FonteReserva    := "Georgia"         ; fonte usada no texto
ProcessoJogo    := "Eastshade.exe"   ; nome do executavel do jogo
SteamAppID      := "1706510"         ; Songs of Glimmerwick (so e usado no clique duplo, sem a Steam passar o %command%)
DelayMostrarSeg := 7                 ; segundos depois que a janela do jogo aparece ate mostrar o aviso
DuracaoSeg      := 120               ; quanto tempo o aviso fica na tela (2 minutos)
CobrirJanela    := true              ; true = cobre a janela do jogo (parece tela de loading do jogo)
                                     ; false = so um cartao no centro da tela
TimeoutSeg      := 240               ; tempo maximo esperando a janela do jogo aparecer
VelocidadeMs    := 70                ; intervalo entre quadros da barra (menor = mais rapido)
; ----------------------------------------------------------------------

; ------------------------- EASTER EGG ---------------------------------
OvoDePascoa := "Easter egg: esta tradução foi feita com carinho, a pedido de Kevyn, para sua amada Grazy ♥"
OvoPosicao  := 10     ; aparece como a 10a frase (uns 60 s depois do aviso abrir). Texto vazio = desliga

; ------------------------- FRASES (pode editar, apagar ou acrescentar) ---------
Frases := [
    "Enquanto espera, que tal beber uma água?",
    "Você já comeu hoje?",
    "Aproveite para esticar as costas e respirar fundo.",
    "Dê uma descansada nos olhos: olhe para longe por alguns segundos.",
    "Que tal alongar as mãos enquanto isso?",
    "Ajeite a postura: ombros para trás, queixo para cima.",
    "Respire fundo três vezes. O urso agradece.",
    "Já piscou hoje? Dê umas piscadinhas.",
    "Solte os ombros. Eles estavam quase nas orelhas.",
    "Uma caneca de chá cairia muito bem agora.",
    "Que tal um lanchinho enquanto o urso trabalha?",
    "Levante, dê uma voltinha e volte com calma.",
    "Gire os punhos devagar. Suas mãos merecem carinho.",
    "A luz do ambiente está confortável para os olhos?",
    "Incline a cabeça de um lado para o outro e relaxe o pescoço.",
    "Hora de uma pausa mental. Pense em algo bom.",
    "Sua coluna manda um oi e pede uma esticadinha.",
    "Já fez carinho em algum bichinho hoje?",
    "Um sorriso rápido não custa nada. Experimente!",
    "Respire pelo nariz, solte pela boca. Simples assim.",
    "Se tiver uma plantinha por perto, dê uma olhada nela.",
    "Que tal abrir a janela e deixar o ar entrar?",
    "Estique as pernas: seus pés querem se mexer.",
    "Boa hora para mandar uma mensagem para alguém que você gosta.",
    "Em Glimmerwick, a magia é uma canção.",
    "Todo bom feitiço começa com uma boa afinação.",
    "A flauta está afinada? A aula já vai começar.",
    "Ninguém fica bravo se você chegar atrasado à aula. Aqui a calma é regra.",
    "O jardim da universidade sente saudade de você.",
    "Que tal cuidar do jardim assim que o jogo abrir?",
    "Na aula de poções, o segredo é a paciência.",
    "Cogumelos, sílex, conchas... a ilha guarda muitos ingredientes.",
    "Já colheu algo diferente na ilha hoje?",
    "A ilha de Glimmerwick tem mais mistérios do que parece.",
    "Cada estação em Glimmerwick tem seu próprio encanto.",
    "São quatro estações para viver na ilha. Aproveite cada uma.",
    "As festas da ilha reúnem todo mundo. Não perca!",
    "Faça amizade com colegas e moradores da cidade.",
    "Cada morador tem uma história para contar.",
    "Sempre tem alguém novo para conversar por aí.",
    "Conheça a ilha sem pressa: ninguém aqui corre.",
    "Para lançar um feitiço, é só tocar uma música.",
    "Feitiços ficam mais fáceis com um pouco de ritmo.",
    "Aprender uma canção nova pode abrir caminhos inesperados.",
    "A universidade de magia está te esperando de portas abertas.",
    "Você já está matriculado! Bem-vindo à universidade.",
    "Entre uma aula e outra, vale explorar um cantinho novo da ilha.",
    "Será que hoje é dia de aula de poções?",
    "Uma boa poção pede ingredientes frescos.",
    "Tem muita coisa para descobrir por aí: livros, plantas, canções...",
    "Dê uma olhada nas atividades extracurriculares: tem algo para todo gosto.",
    "O jogo levou oito anos de carinho. A espera de agora é só mais um pouquinho.",
    "Feito pelos criadores de Eastshade, com o mesmo cuidado em cada cantinho.",
    "Quem jogou Eastshade vai reconhecer o carinho em cada detalhe.",
    "O visual de livro ilustrado de Glimmerwick combina com um chá quentinho.",
    "Todos os personagens têm voz própria. Escute com atenção!",
    "Cada conversa pode render uma missão nova.",
    "Missões em Glimmerwick: boa conversa, calma e um pouquinho de magia.",
    "Às vezes a melhor aventura é só passear pela ilha.",
    "Aqui ninguém tem pressa, nem você.",
    "A ilha esconde mais de um segredo. Procure com carinho.",
    "Todo estudante de magia confere o céu antes de sair.",
    "Que música você tocaria agora?",
    "Pense no que vai fazer primeiro quando o jogo abrir.",
    "Seus colegas de classe também estão ansiosos para te ver.",
    "A magia está no ar... e na flauta.",
    "O jardim não cuida de si mesmo, mas espera com paciência.",
    "Tem ingredientes raros espalhados pela ilha. Será que você acha todos?",
    "Aprender um feitiço é tocar uma musiquinha no ritmo certo.",
    "Bons feitiços pedem ritmo, e boas aulas pedem chá.",
    "Quanto mais você explora, mais a ilha revela.",
    "O grande urso está dando brilho em cada acento.",
    "Cada ç, cada ã e cada é estão sendo colocados no lugar pelo urso.",
    "O urso não é rápido, mas é muito caprichoso.",
    "Traduzido com carinho para você jogar em português.",
    "O urso pede desculpas pela demora e agradece sua paciência.",
    "Quase lá... o urso garante.",
    "Dica do urso: respire fundo e aproveite a pausa.",
    "O urso está conferindo os textos mais uma vez, só por garantia.",
    "Cada frase do jogo está sendo recebida em português pelo urso.",
    "O urso trabalha sem parar, mas aceita um agradecimento depois.",
    "Prometo que vai valer a pena esperar.",
    "Esta tradução foi feita com muito carinho.",
    "Sua paciência é o ingrediente mais raro de todos.",
    "Nada de pressa: o urso quer tudo no lugar certo.",
    "Se o urso demorar, é porque ele está caprichando.",
    "Tradução em andamento: acentos sendo polidos.",
    "Daqui a pouco o jogo abre, prometido.",
    "O urso está na terceira xícara de chá.",
    "Já sabe qual feitiço vai aprender primeiro?",
    "Hoje é um bom dia para fazer um amigo novo na ilha.",
    "Procure o que está escondido entre as folhas do jardim.",
    "Respire, relaxe e deixe o jogo carregar.",
    "Boas histórias levam tempo. Esta também.",
    "Já escolheu em qual canto da ilha quer começar?",
    "Se der vontade, cantarole uma melodia enquanto espera.",
    "Poções, plantas e canções: tudo na mesma escola.",
    "Um bom estudante bebe água entre uma aula e outra.",
    "Que tal planejar o que vai fazer no jardim?",
    "Aqui o tempo passa devagar, e isso é bom.",
]

; ---------- arquivos embutidos ----------
imagem := A_Temp "\eastshade_ptbr_urso.png"
FileInstall("urso.png", imagem, 1)
fonteArq := ""   ; sem fonte embutida: usa a FonteReserva (Georgia)
FileInstall("barra\b01.png", A_Temp "\esb_01.png", 1)
FileInstall("barra\b02.png", A_Temp "\esb_02.png", 1)
FileInstall("barra\b03.png", A_Temp "\esb_03.png", 1)
FileInstall("barra\b04.png", A_Temp "\esb_04.png", 1)
FileInstall("barra\b05.png", A_Temp "\esb_05.png", 1)
FileInstall("barra\b06.png", A_Temp "\esb_06.png", 1)
FileInstall("barra\b07.png", A_Temp "\esb_07.png", 1)
FileInstall("barra\b08.png", A_Temp "\esb_08.png", 1)
FileInstall("barra\b09.png", A_Temp "\esb_09.png", 1)
FileInstall("barra\b10.png", A_Temp "\esb_10.png", 1)
FileInstall("barra\b11.png", A_Temp "\esb_11.png", 1)
FileInstall("barra\b12.png", A_Temp "\esb_12.png", 1)
FileInstall("barra\b13.png", A_Temp "\esb_13.png", 1)
FileInstall("barra\b14.png", A_Temp "\esb_14.png", 1)
FileInstall("barra\b15.png", A_Temp "\esb_15.png", 1)
FileInstall("barra\b16.png", A_Temp "\esb_16.png", 1)
FileInstall("barra\b17.png", A_Temp "\esb_17.png", 1)
FileInstall("barra\b18.png", A_Temp "\esb_18.png", 1)
FileInstall("barra\b19.png", A_Temp "\esb_19.png", 1)
FileInstall("barra\b20.png", A_Temp "\esb_20.png", 1)
FileInstall("barra\b21.png", A_Temp "\esb_21.png", 1)
FileInstall("barra\b22.png", A_Temp "\esb_22.png", 1)
FileInstall("barra\b23.png", A_Temp "\esb_23.png", 1)
FileInstall("barra\b24.png", A_Temp "\esb_24.png", 1)
FileInstall("barra\b25.png", A_Temp "\esb_25.png", 1)
FileInstall("barra\b26.png", A_Temp "\esb_26.png", 1)
FileInstall("barra\b27.png", A_Temp "\esb_27.png", 1)
FileInstall("barra\b28.png", A_Temp "\esb_28.png", 1)
FileInstall("barra\b29.png", A_Temp "\esb_29.png", 1)
FileInstall("barra\b30.png", A_Temp "\esb_30.png", 1)

NQuadros := 30
quadros := []
Loop NQuadros
    quadros.Push(A_Temp "\esb_" Format("{:02}", A_Index) ".png")

; ---------- fonte do texto (carregada so para este programa) ----------
fonteUsar := FonteReserva
if FileExist(fonteArq) && DllCall("gdi32\AddFontResourceExW", "str", fonteArq, "uint", 0x10, "uint", 0)
    fonteUsar := FonteNome

; ---------- ordem aleatoria das frases ----------
Embaralhar(lista) {
    i := lista.Length
    while i > 1 {
        j := Random(1, i)
        tmp := lista[i]
        lista[i] := lista[j]
        lista[j] := tmp
        i -= 1
    }
}
if EmbaralharFrases
    Embaralhar(Frases)
if OvoDePascoa != ""
    Frases.InsertAt(Min(OvoPosicao, Frases.Length + 1), OvoDePascoa)   ; fica numa posicao fixa, para todo mundo ver

; ---------- janela de aviso (so e criada aqui; aparece mais tarde) ----------
g := Gui("-Caption +ToolWindow +AlwaysOnTop +E0x02000000")   ; E0x02000000 = menos piscada
g.BackColor := "000000"
g.MarginX := 30
g.MarginY := 24
cs := []   ; controles, para centralizar depois
urso := AddImagem("x100 ym w300 h300", imagem)     ; x100 = margem 30 + (440 - 300) / 2
if urso
    cs.Push(urso)
g.SetFont("s16 cE8F0FF", fonteUsar)
cs.Push(g.Add("Text", "xm w440 Center y+16", Mensagem))
g.SetFont("s12 cA9B8D6", fonteUsar)
cs.Push(g.Add("Text", "xm w440 Center y+8", Aviso))
g.SetFont("s13 c000000", fonteUsar)                              ; comeca invisivel (preto) e aparece aos poucos
frase := g.Add("Text", "xm w440 h56 Center y+16", Frases[1])
cs.Push(frase)
barra := AddImagem("xm w440 h44 y+6", quadros[1])
if barra
    cs.Push(barra)

; medidas do bloco de conteudo (para centralizar)
cs[1].GetPos(, &topo)
cs[cs.Length].GetPos(, &ult, , &ultH)
blocoH := ult + ultH - topo

visivel := false
oculto := false
fechado := false
quadroAtual := 1
fraseIdx := 1
fase := 0          ; 0 = aparecendo, 1 = parada, 2 = sumindo
tickFrase := 0
FadeTicks := 10
HoldTicks := Round(FraseSeg * 1000 / VelocidadeMs)

MostrarAviso() {
    global g, cs, topo, blocoH, visivel, CobrirJanela, ProcessoJogo, VelocidadeMs
    hwnd := WinExist("ahk_exe " ProcessoJogo)
    ok := false
    if CobrirJanela && hwnd {
        try {
            WinGetClientPos(&gx, &gy, &gw, &gh, "ahk_id " hwnd)
            ok := (gw > 300 && gh > 300)
        }
    }
    if ok {
        dx := (gw - 440) / 2 - 30
        dy := Max(0, (gh - blocoH) / 2) - topo
        for c in cs {
            c.GetPos(&cx, &cy)
            c.Move(Round(cx + dx), Round(cy + dy))
        }
        g.Show("x" gx " y" gy " w" gw " h" gh " NoActivate")
    } else {
        g.Show("AutoSize Center NoActivate")
    }
    visivel := true
    SetTimer(Anima, VelocidadeMs)
}

Anima() {
    global g, barra, quadros, NQuadros, quadroAtual, visivel, oculto, ProcessoJogo
    if !visivel
        return
    ; so aparece enquanto o jogo esta em primeiro plano (nao atrapalha se voce trocar de janela)
    ativo := WinActive("ahk_exe " ProcessoJogo) || WinActive("ahk_id " g.Hwnd)
    if ativo && oculto {
        g.Show("NoActivate")
        oculto := false
    } else if !ativo && !oculto {
        g.Hide()
        oculto := true
    }
    if oculto
        return
    quadroAtual := quadroAtual >= NQuadros ? 1 : quadroAtual + 1
    try barra.Value := quadros[quadroAtual]
    AtualizaFrase()
}

; cria um controle de imagem; se falhar, anota o motivo em um arquivo de log e segue sem a imagem
AddImagem(opcoes, arquivo) {
    global g
    try {
        return g.Add("Picture", opcoes, arquivo)
    } catch Error as e1 {
        Registra("Picture com arquivo falhou: " e1.Message " | arquivo=" arquivo " | existe=" (FileExist(arquivo) ? "sim" : "NAO"))
    }
    try {
        c := g.Add("Picture", opcoes)
        c.Value := arquivo
        return c
    } catch Error as e2 {
        Registra("Picture sem arquivo falhou: " e2.Message)
    }
    return ""
}

Registra(msg) {
    try FileAppend(FormatTime(, "yyyy-MM-dd HH:mm:ss") "  " msg "`n", A_Temp "\launcher_ptbr_log.txt", "UTF-8")
}

; frases que aparecem e somem (efeito de fade pela cor do texto)
AtualizaFrase() {
    global frase, Frases, fraseIdx, fase, tickFrase, FadeTicks, HoldTicks, fonteUsar
    tickFrase += 1
    if fase = 0 {
        k := Min(1, tickFrase / FadeTicks)
        if tickFrase >= FadeTicks {
            fase := 1
            tickFrase := 0
        }
    } else if fase = 1 {
        k := 1
        if tickFrase >= HoldTicks {
            fase := 2
            tickFrase := 0
        }
    } else {
        k := Max(0, 1 - tickFrase / FadeTicks)
        if tickFrase >= FadeTicks {
            fase := 0
            tickFrase := 0
            fraseIdx := Mod(fraseIdx, Frases.Length) + 1
            frase.Value := Frases[fraseIdx]
            k := 0
        }
    }
    cor := Format("{:02X}{:02X}{:02X}", Round(232 * k), Round(240 * k), Round(255 * k))
    try frase.SetFont("s13 c" cor, fonteUsar)
}

FecharAviso(*) {
    global g, fechado
    fechado := true
    SetTimer(Anima, 0)
    try g.Destroy()
}

; ---------- abre o jogo ----------
pid := 0
if A_Args.Length > 0 {
    ; modo Steam: %command% chega como argumentos (caminho do exe + parametros)
    cmd := ""
    for a in A_Args
        cmd .= (InStr(a, " ") ? '"' a '"' : a) " "
    cmd := Trim(cmd)
    SplitPath(A_Args[1], , &pasta)
    try Run(cmd, pasta, , &pid)
    catch {
        MsgBox("Não consegui abrir o jogo:`n" cmd, "Launcher Eastshade", 16)
        ExitApp
    }
} else {
    ; modo atalho: pede para a Steam abrir o jogo
    try Run("steam://rungameid/" SteamAppID)
    catch {
        MsgBox("Não consegui chamar a Steam.", "Launcher Eastshade", 16)
        ExitApp
    }
}

; ---------- espera a janela do jogo aparecer ----------
inicio := A_TickCount
achou := false
while (A_TickCount - inicio) < TimeoutSeg * 1000 {
    if WinExist("ahk_exe " ProcessoJogo) {
        achou := true
        break
    }
    if pid && !ProcessExist(pid)
        break   ; o jogo fechou sozinho
    Sleep 250
}

; ---------- espera 7 s, mostra o aviso por 2 min e fecha ----------
if achou {
    t := A_TickCount
    while (A_TickCount - t) < DelayMostrarSeg * 1000 {
        if pid && !ProcessExist(pid)
            break
        Sleep 250
    }
    if !(pid && !ProcessExist(pid)) {
        MostrarAviso()
        fim := A_TickCount + DuracaoSeg * 1000
        while A_TickCount < fim && !fechado {
            if pid && !ProcessExist(pid)
                break
            Sleep 250
        }
    }
}
FecharAviso()

; ---------- mantem o launcher vivo enquanto o jogo roda (a Steam continua contando como "jogando") ----------
if pid
    ProcessWaitClose(pid)
ExitApp
