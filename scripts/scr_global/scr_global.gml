

#macro FPS game_get_speed(gamespeed_fps)

global.collisions = [obj_collision, obj_door, obj_wall, obj_core];

global.level = 0;


global.screenMotion = 1;
global.volume = 1;
global.volumeMusic = 1;
global.ending = 0;


function fullscreen(){
    if keyboard_check_pressed(vk_f11) {
        window_set_fullscreen(!window_get_fullscreen());
    }
}



