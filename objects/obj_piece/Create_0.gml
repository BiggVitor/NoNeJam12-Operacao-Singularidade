
speed = random_range(1.5, 2.5);
spdM = random_range(0.02, 0.07);

image_angle = irandom(359);

alarm[0] = FPS * random_range(0.8, 1.7);


destroy = function(){
    repeat (irandom_range(4, 8)) {
        var dir = irandom(359);
        create_particles(dir);
    }

    instance_destroy();
}