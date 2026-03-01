
hp = maxHp

state = "creating"

spd = 0;

moveDir = 0

drawScaleX = 1;
drawScaleY = 1;

#region Gunner
dodgeMaxTime = FPS/2;
dodgeTime = dodgeMaxTime;
dodges = 0;
maxDodges = 3;
#endregion

#region Mage
maxProjectiles = 12;
projectiles = 0;
projectilesDelay = FPS/12;
projectilesDirection = point_direction(x, y, obj_player.x, obj_player.y);

#endregion

#region Guardian

eyes = noone;

#endregion

z= 32;
image_alpha = 0;

hit = 0;

takeKnockback = true;
knockback = 0;
knockbackForce = 3;


take_damage = function(_damage, _direction = 0){
    
    if state == "sleeping" return;
    
    screenShake(4*global.screenMotion)
    hp -= _damage;
    hit = FPS*0.1;
    
    if hp <= 0{
        audio_play_sound(snd_destroy_enemy, 0, 0, global.volume, , random_range(0.7, 1.3));
        repeat (irandom_range(7, 10)) {
            var dir = irandom(359);
            create_particles(dir)
        }
        create_pieces(_direction);
        obj_camera.zoom -= 0.1*global.screenMotion
        instance_destroy();
    }
    
    
}

create_pieces = function(_direction = irandom(359)){
    
    repeat (choose(3, 4)) {
    	
        var part = instance_create_layer(x, y, layer, obj_piece);
        part.direction = _direction+irandom_range(-40, 40)
        
    }
    
}

create = function(){
    
    z = lerp(z, 0, 0.2);
    drawScaleX = 0.7;
    drawScaleY = 1.2;
    
    if z <= 0.5{

        z = 0;
        state = "normal";
    }
    
}

return_scale = function(){
    
    drawScaleX = lerp(drawScaleX, 1, 0.2);
    drawScaleY = drawScaleX;
    
}