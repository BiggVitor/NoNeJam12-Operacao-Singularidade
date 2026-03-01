
shake()

if corrects >= 3 and state == "closed"{
    state = "open"
    audio_stop_all();
}
if state == "closed"{
    password = passwords[corrects];
}
if state == "open"{
    obj_camera.target = id;
    obj_camera.zoom = lerp(obj_camera.zoom, 0.8, 0.01);
    
    if soundCd-- <= 0{
        audio_play_sound(snd_explosion, 0, 0, global.volume, , random_range(0.7, 1.3));
        repeat (irandom_range(5, 12)) {
        	create_particles(irandom(359), random_range(0.8, 1.5))
        }
        soundCd = FPS/2;
        shakeDuration = FPS/6;
        scaleX += 0.05;
        scaleY += 0.05
    }
       
    if life-- <= 0{
        if instance_exists(obj_enemy_guardian) || instance_exists(obj_vault){
               global.ending = 1;
        }else{
            var _end = irandom(9)
            if _end <= 0{
                global.ending = 2;
            }else{
                global.ending = 0;
            }
        }
        obj_gamemaster.color = c_black;
        audio_play_sound(snd_big_explosion, 0, 0, global.volume);
        obj_gamemaster.alarm[2] = FPS*5;
        obj_gamemaster.alpha = 1;
        obj_player.gameOver = true;
        obj_camera.target = obj_player;
        instance_destroy();
    }
    
}else{
    scaleX = lerp(scaleX, baseScaleX, 0.2);
    scaleY = lerp(scaleY, baseScaleY, 0.1);
}

posX = lerp(posX, x, 0.2);
posY = lerp(posY, y, 0.2);
