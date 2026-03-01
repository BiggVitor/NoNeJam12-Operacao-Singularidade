


gameOver = false;
gameOverTypist = scribble_typist();
gameOverTypist.in(.15, 0);
gameOverMessage = 0;
gameOverMessages = [
    "Esse mundo em breve será nosso...",
    "Você não é bem vindo aqui humano...",
    "SAIA!!"
]

var game_path = working_directory;

var file_path = game_path + "nj12_console.txt";
    
var file = file_text_open_write(file_path);
file_text_write_string(file, "");
file_text_close(file);
    



audio_play_sound(snd_calm, 0, 1, global.volumeMusic);

typist = scribble_typist();
typist.in(.7, 0);
typist.sound_per_char(snd_radio, 0.7, 1.3);
waveSpeed = 0;

tutorial = 1;
tutorialDialog = 0;
tutorialText = [
    "Entendeu? Não? Você não estava prestando atenção, né? Ok. Resumo rápido. Os robôs vão dominar o mundo.",
    "Mas eles esconderam o controle de tudo em um lugar seguro: um [c_green][wave]mundo virtual[/wave][/c] dentro da internet.",
    "Lá dentro fica a [c_red][shake]Singularidade[/shake][/c]. O sistema que comanda todos os robôs. Se aquilo cair, Nós vencemos.",
    "Só tem um jeito de entrar lá. Um robô pilotável especial, apelidado de [rainbow][wave]NJ-12[/wave][/rainbow].",
    "E adivinha quem foi designado como capitão? Isso mesmo. [c_red]Você!![/c]",
    "A partir de agora, você controla esse robô remotamente da sua casa.",
    "Certo, capitão. Vamos aos comandos do [rainbow]NJ-12[/rainbow]. [c_blue]W[/c] acelera. [c_blue]A[/c] e [c_blue]D[/c] viram o robô.",
    "Você tem duas ferramentas. O [c_red]Canhão de Dados[/c] e o [c_green]Decodificador.[/c]",
    "Use o mouse esquerdo para usar a ferramenta atual e use o [c_blue]scroll do mouse[/c] para trocar entre elas",
    "O Canhão de Dados serve para causar dano nos robôs inimigos.",
    "O Decodificador serve para abrir caminhos e cofres protegidos. Você vai precisar disso.",
    "Para destruir a [c_red]Singularidade[/c], precisamos de [shake][c_green]3 senhas codificadas[/c][/shake]. Elas estão espalhadas por aqui.",
    "Encontre as três e abrimos o caminho até o núcleo. Boa sorte, capitão. A humanidade confia em você",
    "",
    "Capitão. A maioria das portas e cofres aqui não abrem na força bruta. Eles usam [shake][c_red]quebra-cabeças.[/c][/shake]",
    "Podem ser contas matemáticas, palavras embaralhadas ou algum enigma estranho que os robôs inventaram.",
    "Pra resolver, você vai usar o [rainbow]console da NJ-12[/rainbow]. Ele está aí no [c_blue]diretório onde esse jogo foi instalado.[/c]",
    "Quando descobrir a resposta do puzzle, você precisará escrevê-la no arquivo do console.",
    "E não esquece do mais importante: [c_green][wave]Ctrl + S[/wave][/c]. Se você não salvar o sistema não vai ler sua resposta.",
    "Então resolve o puzzle, escreve no console, salva e o caminho abre. Simples. Bom na teoria.",
    "",
    "Capitão!?",
    "Capitão! [c_red]você conseguiu![/c] As três senhas foram usadas, a Singularidade foi destruída e a rede dos robôs caiu.",
    "[c_green]Missão completa.[/c] Não é todo dia que alguém salva o mundo digitando em um bloco de notas.",
    "O nosso [wave][c_blue]mundo[/wave][/c] foi salvo graças a [c_red]você[/c]. Excelente trabalho, Capitão."
]


timeTravelerDialog = 0;
timeTravelerText = [
    "Capitão, missão concluída! As três senhas foram aceitas e a [c_red][shake]singularidade[/shake][/c] foi destruída.",
    "Espera... já? Meus registros indicam que a operação acabou de começar.",
    "Não tenho certeza de como você fez isso, mas...",
    "O nosso [wave][c_blue]mundo[/wave][/c] foi salvo graças a [c_red]você[/c]. Excelente trabalho, Capitão."
    
]

endings = ["O Herói da humanidade", "O Viajante do tempo", "A Teoria da simulação"]

stop = [5];

alpha = 1;

color = c_black

skip = 0;

alphaText = 1;

creditColor = c_white;

simulationAlpha = 0;
glitchDuration = FPS*20;
glitch = FPS/2;
close = false;
closeTime = FPS*7;


freePlayer = false;

skip_text = function(){
    if keyboard_check_pressed(vk_space) {
        if skip >= 1{
            tutorialDialog++;
            if global.ending == 1 timeTravelerDialog++;
            skip = 0;
        }else{
            typist.skip(true);
            skip++;
        }
        if tutorialDialog == 13 or tutorialDialog == 20{
            tutorial = false;
            tutorialDialog++;
            if global.ending == 1 timeTravelerDialog++;
        }
        if tutorialDialog >= array_length(tutorialText) || timeTravelerDialog >= array_length(timeTravelerText){
            if tutorialDialog >= 25 || timeTravelerDialog >= 4{
                room_goto(rm_credits)
            }
            tutorial = false;
        }
    }
}

switch_music = function(_music = snd_chaos){
    audio_stop_all();
    audio_play_sound(_music, 0, 1, global.volumeMusic);
}