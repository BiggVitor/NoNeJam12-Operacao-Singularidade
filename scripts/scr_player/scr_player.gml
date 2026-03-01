
function player_particles(){
    

    playerParticles = part_system_create();
    part_system_draw_order(playerParticles, true);
    
    

    playerParticlesWalk = part_type_create();
    part_type_shape(playerParticlesWalk, pt_shape_disk);
    part_type_size(playerParticlesWalk, 1, 2, -0.05, 0);
    part_type_scale(playerParticlesWalk, 0.1, 0.1);
    part_type_speed(playerParticlesWalk, 0, 0, 0, 0);
    part_type_direction(playerParticlesWalk, 80, 100, 0, 0);
    part_type_gravity(playerParticlesWalk, 0, 270);
    part_type_orientation(playerParticlesWalk, 0, 0, 0, 0, false);
    part_type_colour3(playerParticlesWalk, $FFFFFF, $FFFFFF, $FFFFFF);
    part_type_alpha3(playerParticlesWalk, 1, 1, 1);
    part_type_blend(playerParticlesWalk, false);
    part_type_life(playerParticlesWalk, 60, 60);
    
    
    playerParticlesShoot = part_type_create();
    part_type_shape(playerParticlesShoot, pt_shape_disk);
    part_type_size(playerParticlesShoot, 1, 2, -0.05, 0);
    part_type_scale(playerParticlesShoot, 0.1, 0.1);
    part_type_speed(playerParticlesShoot, 3, 4, -0.1, 0);
    part_type_direction(playerParticlesShoot, 80, 100, 0, 0);
    part_type_gravity(playerParticlesShoot, 0, 270);
    part_type_orientation(playerParticlesShoot, 0, 0, 0, 0, false);
    part_type_colour3(playerParticlesShoot, $FFFFFF, $FFFFFF, $FFFFFF);
    part_type_alpha3(playerParticlesShoot, 1, 1, 1);
    part_type_blend(playerParticlesShoot, false);
    part_type_life(playerParticlesShoot, 60, 60);
    

    
}

function create_particles(_direction = irandom(359), _speedBonus = 0){
    
    var part = instance_create_layer(x, y, "Particles", obj_particles);
    part.direction = _direction;
    part.speed += _speedBonus
    
}

function create_trail(_sprite = sprite_index, _alpha = 0.1, _scaleX = 0, _scaleY = 0){
    
    var t = instance_create_layer(x, y, layer, obj_trail);
    t.sprite_index = _sprite;
    t.alpha = _alpha;
    t.image_blend = image_blend;
    t.image_angle = direction
    t.image_xscale = image_xscale;
    t.image_yscale = image_yscale;
    t.scaleX = _scaleX;
    t.scaleY = _scaleY;
    
}


function levitate_effect(_amp, _speed) {

    waveSpeed += _speed;
    return sin(waveSpeed) * _amp;
}

