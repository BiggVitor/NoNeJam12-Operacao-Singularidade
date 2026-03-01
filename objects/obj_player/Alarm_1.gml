image_alpha = 0;
screenShake(75*global.screenMotion);
audio_play_sound(snd_big_explosion, 0, 0, global.volume);
instance_create_layer(x, y, "projectiles", obj_explosion);
repeat (irandom_range(50, 85)) {
    create_particles(irandom(359),random_range(0.2, 2));
}
obj_gamemaster.alarm[0] = FPS*5;