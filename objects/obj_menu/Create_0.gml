
music = audio_play_sound(snd_menu, 0, 0, global.volumeMusic);

selected = noone;
option = 0;
optionsText = ["Entrar", "Opções", "Sair"]

optionsOptions = ["Movimento de tela", "Efeitos sonoros", "Músicas", "Voltar"];


maxSize = 0;
size = maxSize;

waveSpeed = 0;

transition = 1;
transitionMax = 0;

switch_options = function(){
	
    
    var up = keyboard_check_pressed(ord("W"));
    var down = keyboard_check_pressed(ord("S"));
    var select = keyboard_check_pressed(vk_space)
    var right = keyboard_check_pressed(ord("D"));
    var left = keyboard_check_pressed(ord("A"));
    
    if up option--;
    else if down option++
    
    if select audio_play_sound(snd_door_open, 0, 0, global.volume);
    if up or down or right or left audio_play_sound(snd_switch_tool, 0, 0, global.volume);    
    
    if selected == noone{
        
        option = clamp(option, 0, array_length(optionsText)-1);
        
        if select{
         selected = optionsText[option];
         option = 0;
        }
    }else if selected == "Entrar"{
        
        transitionMax = 1;
        
        if transition >= 0.9{
            audio_stop_all();
            if alarm[1] <= 0 alarm[1] = FPS*2;
        }
      
    }else if selected == "Opções" {
        option = clamp(option, 0, array_length(optionsOptions)-1)
        
        if option == 0{
            if right and global.screenMotion < 1 global.screenMotion+=0.1;
            if left and global.screenMotion > 0 global.screenMotion-=0.1    
            if right or left screenShake(10*global.screenMotion);
        }
        if option == 1{
            if right and global.volume < 1 global.volume+=0.1;
            if left and global.volume > 0 global.volume-=0.1    
            if right or left audio_play_sound(snd_player_shoot, 0, 0, global.volume);
        }
        if option == 2{
            if right and global.volumeMusic < 1 global.volumeMusic+=0.1;
            if left and global.volumeMusic > 0 global.volumeMusic-=0.1    
            audio_sound_gain(music, global.volumeMusic, 0);
        }
        if option == 3 and select{
            selected = noone;
            option = 0;
        }
    }else if selected == "Sair"{

        transitionMax = 1;
        
        if transition >= 0.9{
            audio_stop_all();   
            if alarm[0] <= 0 alarm[0] = FPS*3;
        }
        
    }
   
    transition = lerp(transition, transitionMax, 0.2);
}
