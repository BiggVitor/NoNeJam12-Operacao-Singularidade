obj_player.notify = 2;
audio_stop_all();
global.level += 1;
obj_gamemaster.switch_music(snd_calm);
obj_gamemaster.color = c_white;
obj_gamemaster.alpha = 1;

repeat (4) {
	create_pieces(irandom(359));
}

screenShake(80*global.screenMotion);
obj_camera.target = obj_player
instance_destroy(eyes);
with (obj_enemy_projectile) {
	instance_destroy();
}
audio_play_sound(snd_big_explosion, 0, 0, global.volume);
audio_play_sound(snd_scream, 0, 0, global.volume);
instance_create_layer(x, y, "projectiles", obj_explosion);


var game_path = working_directory;

var file_path = game_path + "senha_C.txt";
    
var file = file_text_open_write(file_path);
file_text_write_string(file, "Tenho 6 lados, sou usado para apostar e vivo dentro dos computadores. Quem sou eu?");
file_text_close(file);
    
