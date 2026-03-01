


state = "disabled"; 
color = c_white;

posX = x;
posY = y;

baseScaleX = image_xscale;
baseScaleY = image_yscale;

scaleX = baseScaleX;
scaleY = baseScaleY;

shakeMax = 1;
shakeDuration = 0;


letter = 0;
final_word = "";


decodingTextSize = 5;
decodingTextAlpha = 0;
decodingImpactSound = false;
decodingTextPulse = FPS/2;

corrects = 0;



shake = function(){
    
    if shakeDuration-- > 0{
        
        posX = x + irandom_range(-shakeMax, shakeMax);
        posY = y + irandom_range(-shakeMax, shakeMax);
        
    }else{
        state = incialState;
    }
    
}


active = function(){
    obj_gamemaster.switch_music();
    audio_play_sound(snd_unlock, 0, 0, global.volume);
    image_blend = c_yellow
    state = "loading";
    alarm[1] = FPS*waveDuration;
    scaleX = baseScaleX * 1.15;
    scaleY = baseScaleY * 1.15;
}


spawnCDMax= FPS*5;
spawnCD = spawnCDMax;
spawn_enemies = function(){
    
    if spawnCD-- <= 0{
        
        repeat (choose(2, 3)) {
            var xx = obj_player.x + irandom_range(-400, 400);
            var yy = obj_player.y + irandom_range(-400, 400);
        	var en = instance_create_layer(xx, yy, "Enemies", choose(enemy1, enemy2));
            en.state = "creating";
            spawnCD = spawnCDMax + irandom(FPS*2);
        }
        
        
    }
    
    
}

explode = function(){
    
    if detonate{
        obj_gamemaster.switch_music(snd_calm);
        audio_play_sound(snd_explosion, 0, 0, global.volume);
        instance_create_layer(x, y, "Projectiles", obj_explosion);  
        detonate = false;
        screenShake(50*global.screenMotion)
        obj_gamemaster.alpha = 1;
        obj_gamemaster.color = c_white;
        if output{
            var game_path = working_directory;
        
            var file_path = game_path + outputName;
            
            var file = file_text_open_write(file_path);
            file_text_write_string(file, outputText);
            file_text_close(file);
            
            obj_player.notify = 2;
        }
        
    }
    
    
}

enigma_function = function (){
    
    if enigma alarm[2] = FPS/6;
    
}

enigma_function();