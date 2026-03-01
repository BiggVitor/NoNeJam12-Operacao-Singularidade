speed = 4;

state = "disparado"

damage = 5;


destroy = function(){
    
    image_xscale -= 0.1;
    image_yscale = image_xscale
    
    speed = lerp(speed, 0, 0.2);
    
    if image_xscale <= 0 instance_destroy();
    
}

collide = function(){
    
    if place_meeting(x, y, global.collisions){
        repeat irandom_range(5, 8){
            var dir = irandom_range(-40, 40);
            create_particles(direction+dir, 1)
        }
        instance_destroy(); 
    }
    
}


alarm[0] = FPS*3;
alarm[1] = FPS/45;


image_xscale = 4;
image_yscale = 2;