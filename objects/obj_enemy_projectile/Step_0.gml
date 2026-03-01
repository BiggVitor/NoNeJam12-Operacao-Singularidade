image_angle = direction;


if color image_blend = #ff4d4d;
else image_blend = #ff0000;    


image_xscale = lerp(image_xscale, 1, 0.2);
image_yscale = image_xscale;




if life-- <= 0{
    repeat (irandom_range(5, 10)){
        create_particles();
    }
    instance_destroy()
}