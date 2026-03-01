if state == "destroying" exit;

create_trail(sprite_index, 0.01, 0.02, .02);
image_blend = c_white;
drawScaleX = 1.3;
drawScaleY = 1.3;
state = "recuperando";
alarm[0] = FPS
hp = 200;
audio_play_sound(snd_scream, 0,0 ,global.volume);

#region resetando varaiveis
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
#endregion