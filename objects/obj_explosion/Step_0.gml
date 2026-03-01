obj_gamemaster.alpha = lerp(obj_gamemaster.alpha, 0, 0.1);

image_xscale += 0.2;
image_yscale += 0.2;

image_alpha -= 0.003;

if image_alpha <= 0 {
    instance_destroy();
}

image_angle += 10;