
number = irandom(1);

speed = random_range(0.5, 1.2);
gravity_direction = 90;
gravity = 0.03;

alarm[0] = FPS * random_range(1, 1.5);


destroy = false;



destroy_ys = function(){
    if destroy{
    
        image_xscale -= 0.1;

        if image_xscale <= 0 instance_destroy();
        
    }
}