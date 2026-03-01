destroy();
obj_camera.zoom -= 0.02*global.screenMotion
repeat(irandom_range(5, 9)) {
    var _dir = other.direction+irandom_range(-40, 40);
	create_particles(_dir, 1);
}

instance_destroy(other);