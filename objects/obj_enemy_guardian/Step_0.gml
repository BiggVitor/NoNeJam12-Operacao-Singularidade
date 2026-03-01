// Inherit the parent event
event_inherited();

switch (state) {
	case "bullet hell":
        
        attacks_guardian_bullet_hell();
        return_scale();
    break;    

    case "comet barrage":
        
        return_scale();
        attacks_guardian_comet_barrage();
        
    break;    
    
    case "side shoot":
        return_scale();
        attacks_guardian_side_shoot()
    break;    
    
    case "regenerating":
        x = lerp(x, xstart, 0.1);
        y = lerp(y, ystart, 0.1);
        return_scale();
        image_blend = c_grey;
    break    

    case "destroying":
        return_scale();
        obj_camera.target = id;
        obj_camera.zoom = 0.8;
        
        image_blend = c_white;
        y-=.1
        image_angle = irandom_range(-1, 1);
        
        
        
        if destroying++ >= FPS*5{
            instance_destroy();
        }
        if destroyingSound-- <- 0{
            screenShake(15*global.screenMotion);
            audio_play_sound(snd_explosion, 0, 0, global.volume);
            destroyingSound = FPS/2;
            drawScaleX = random_range(1.1, 1.5);
            drawScaleY = random_range(1.1, 1.5);
        }
            
    break;    

}



if phase == 2 and hp > 0{
    attacks_guardian_ambush();   
}

if hp <= maxHp/2 and phase == 1{
    phase = 2;
    audio_play_sound(snd_scream, 0, 0, global.volume);
    alarm[2] = FPS*5
}
