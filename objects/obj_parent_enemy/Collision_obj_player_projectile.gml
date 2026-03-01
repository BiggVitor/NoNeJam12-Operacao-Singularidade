instance_destroy(other);

if state == "sleeping" exit

audio_play_sound(snd_player_hit, 0, 0, global.volume, , random_range(0.9, 1.5));
if takeKnockback{
    knockback = other.direction
    knockbackForce = 3;
}


take_damage(other.damage, other.direction);

repeat(irandom_range(5, 9)) {
    var _dir = other.direction+irandom_range(-40, 40);
	create_particles(_dir, 1);
}

