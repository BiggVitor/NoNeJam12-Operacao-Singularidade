var xx = x + irandom_range(-sprite_width/2, sprite_width/2);
var yy = y + irandom_range(-sprite_height/2, sprite_height/2);

var part = instance_create_layer(xx, yy, "particles", obj_particles);
part.direction = irandom(359);

