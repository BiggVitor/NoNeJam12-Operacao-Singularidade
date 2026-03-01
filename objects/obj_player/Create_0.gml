
player_particles();



maxSpd = 2;
spd = 0;

c = obj_camera

spawnX = x
spawnY = y;


lifes = 3;
maxHp = 50;
hp = maxHp;

angle = 0;
baseScaleX = 1
drawScaleX = baseScaleX;

baseScaleY = 1;
drawScaleY = baseScaleY;

tool = 0;
tools = [spr_cannon, spr_decoder];


cannonBaseScaleX = 0
cannonScaleX = cannonBaseScaleX;

cannonBaseScaleY = 0;
cannonScaleY = cannonBaseScaleY;


maxAtkSpd = FPS/6
atkSpd = 0;

invincibility = 0;
invincibilityMaxTime = FPS*.05;
invincibilityTime = invincibilityMaxTime;

ded = true;
gameOver = false;

notify = 0;

move = function(){
    
    var _accelerate = keyboard_check(ord("W"));
    var _left = keyboard_check(ord("A"));
    var _right = keyboard_check(ord("D"));
    
    
    if _accelerate{
        spd = lerp(spd, maxSpd, 0.2);
        drawScaleX = lerp(drawScaleX, 1.2, 0.2);
        drawScaleY = lerp(drawScaleY, 0.8, 0.2);
        
        
        var _dir = point_direction(x, y, obj_camera.x, obj_camera.y);
        var xx = x + lengthdir_x(-12, direction);
        var yy = y + lengthdir_y(-12, direction);

        part_system_depth(playerParticles, depth+10);
        part_particles_create(playerParticles, xx, yy, playerParticlesWalk, 1);
        
        
        //Camera
        c.zoomTarget = lerp(c.zoomTarget, 1.2, 0.02);
        
        
    }else {
        spd = lerp(spd, 0, 0.2);
        
        
        drawScaleX = lerp(drawScaleX, baseScaleX, 0.2);
        drawScaleY = lerp(drawScaleY, baseScaleY, 0.2);
        
        //Camera
        c.zoomTarget = 1
    }
    
    direction += (_left - _right) * 5
    
    
    var moveX = lengthdir_x(spd, direction);
    var moveY = lengthdir_y(spd, direction);
    

    angle = direction;
    
    
    if place_meeting(x + moveX, y, global.collisions){
        while !place_meeting(x + moveX, y, global.collisions) {
        	x += sign(moveX)
        }
        moveX = 0;
    }
    if place_meeting(x, y + moveY, global.collisions){
        while !place_meeting(x, y + moveY, global.collisions) {
        	y += sign(moveY)
        }
        moveY = 0;
    }
    
    x += moveX;
    y += moveY;
    
}

shoot = function(){
    
    if mouse_check_button(mb_left) and atkSpd-- <= 0 and tool == 0{
        
        cannonScaleX = -0.5;
        cannonScaleY = 0.8;
        
        audio_play_sound(snd_player_shoot, 0, 0, global.volume, , random_range(0.7, 1.3))
        
        //c.zoomTarget = 1.5
        var dir = point_direction(x, y, mouse_x, mouse_y);
        var xx = lengthdir_x(8, dir);
        var yy = lengthdir_y(8, dir);
        var _proj = instance_create_layer(x + xx, y + yy, "Projectiles", obj_player_projectile);
        _proj.direction = dir;
        
        
        repeat (irandom_range(8, 12)) {
            part_type_direction(playerParticlesShoot, dir-20, dir+20, 0, 0);
        	part_particles_create(playerParticles, x+xx, y+yy, playerParticlesShoot, 1);
        }
        
        atkSpd = maxAtkSpd
        
    }
    
    cannonScaleX = lerp(cannonScaleX, cannonBaseScaleX, 0.2);
    cannonScaleY = lerp(cannonScaleY, cannonBaseScaleY, 0.2);
    
}

reset = function(){
    
    lifes--
    hp = maxHp;
    x = spawnX;
    y = spawnY;
    
} 

take_damage = function(_damage = other.damage){
    
    if invincibility > 0 return;
    
    instance_destroy(other);
    
    audio_play_sound(snd_take_damage, 0, 0, global.volume);
    
    hp -= _damage;
    invincibility = FPS;
    screenShake(6);
    c.zoom += .1;
    
    drawScaleX += .2;
    drawScaleY -= .2;
    
    if hp <= 0{
        repeat (irandom_range(5, 8)) {
            var rng = irandom(359);
            var spd = random(1);
            create_particles(rng, spd)
        }                    
        if lifes <= 1{
            audio_stop_all();
            gameOver = true;
            alarm[1] = FPS*3;
            room_goto(rm_game_over); 
        }else{
            ded = true;
            alarm[0] = FPS*1.5
        }
        
    }
    
    
}

invincibility_status = function(){
 
    
    if invincibility-- > 0{
        
        if invincibilityTime-- <= 0{
            image_alpha = -image_alpha;
            invincibilityTime = invincibilityMaxTime;
        }
        
    }else{
        image_alpha = 1;
    }
       
}

switch_tool = function(){
    
    if mouse_wheel_up() or mouse_wheel_down(){
        audio_play_sound(snd_switch_tool, 0, 0, global.volume, , random_range(0.7, 1.3));
        tool = !tool;
        cannonScaleX = cannonBaseScaleX+0.3;
        cannonScaleY = cannonBaseScaleY+0.3;
    }
    
}

use_decoder = function(){
    if tool != 1 return;
    
    var objs = [obj_door, obj_guardian_eyes, obj_core];    
    var dir = point_direction(x, y, mouse_x, mouse_y);
    var line = collision_line(x, y, x + lengthdir_x(200, dir), y + lengthdir_y(200, dir), objs, false, false);
    
    if mouse_check_button_pressed(mb_left) and line != noone{
        
        var game_path = working_directory;
        var file_path = game_path + "nj12_console.txt";
    
        if (!file_exists(file_path)) {
            return;
        }
    
        var f = file_text_open_read(file_path);
        var content = "";
    
        while (!file_text_eof(f)) {
            content += file_text_read_string(f);
            file_text_readln(f);
        }
    
        file_text_close(f);
    
        content = string_trim(content);
    
        if line.state == "closed"{
            if content == line.password{
                audio_play_sound(snd_door_open, 0, 0, global.volume);
                line.state = "open";
                line.alarm[0] = FPS/2;
                line.scaleX = line.baseScaleX * 1.15;
                line.scaleY = line.baseScaleY * 1.15;
                line.corrects++;
            }else{
                audio_play_sound(snd_wrong_code, 0, 0, global.volume);
                line.state = "denied";
                line.shakeDuration = FPS/2;
            }
        }
    
        if line.state == "locked"{
            if content == line.password{
                line.active();
            }else{
                audio_play_sound(snd_wrong_code, 0, 0, global.volume);
                line.state = "denied";
                line.shakeDuration = FPS/2;
            }
        }
    }
}
