// Inherit the parent event
event_inherited();

state = "sleeping"
z = 0;
takeKnockback = false;
//instance_create_layer(x, y, "Projectiles", obj_guardian_eyes);

phase = 1;

maxRepeats = 5
repeats = 0;
repeatsTimer = 0;

maxProjectiles = 24;
projectiles = 0;
projectilesDelay = FPS/12;
projectilesDirection = point_direction(x, y, obj_player.x, obj_player.y);


dodgeMaxTime = FPS/2;
dodgeTime = dodgeMaxTime;
dodges = 0;
maxDodges = 5;

ambush = 0;
ambushTime = FPS*6;
ambushDirection = 0;
maxAProjectiles = 10;
aProjectiles = 0;
aProjectilesDelay = FPS/12;


sideShootCd = FPS/6;
sideShootTimesMax = 2
sideShootTimes = 0;
side = choose(-1, 1);

destroying = 0;
destroyingSound = 0;


take_damage = function(_damage, _direction = 0){
    
    if state == "sleeping" or state == "destroying" return;
    
    screenShake(4*global.screenMotion)
    hp -= _damage;
    hit = FPS*0.1;
    
    if hp <= 0 and state != "regenarating"{
        audio_play_sound(snd_destroy_enemy, 0, 0, global.volume, , random_range(0.7, 1.3));
        repeat (irandom_range(7, 10)) {
            var dir = irandom(359);
            create_particles(dir)
        }
        spd = 0;
        obj_camera.zoom -= 0.1*global.screenMotion
        state = "regenerating"
        alarm[3] = FPS*20;
    }
    
}
