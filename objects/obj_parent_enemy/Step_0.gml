
image_alpha = lerp(image_alpha, 1, .1);

switch (state) {

    case "sleeping":
        
        image_blend = c_grey
        
        if point_distance(x, y, obj_player.x, obj_player.y) < 100 and alarm[1] <= 0 {
            obj_camera.target = id;
            obj_gamemaster.switch_music();
            image_blend = c_white;
            state = "waking up"
        }
    break;

    case "waking up":
        obj_camera.zoom = 0.9
        if eyes == noone{
            eyes = instance_create_layer(x, y, "Projectiles", obj_guardian_eyes);
            eyes.guardian = id;   
        }
    break;    
        
    case "creating":
        create()
    break;    
    
    case "normal":
        image_blend = c_white
        behavior();
        return_scale()
    break;
    
    case "gunner":
        attack_gunner();
        return_scale();
    break;    
    	
    case "mage":
        return_scale();
        attack_mage();
    break;

    case "guardian":
        attacks_guardian();
        return_scale();
    break;    

    case "recuperando":
        return_scale();
    break;    
}



if hit-- <= 0{
    image_index = 0;
    x += lengthdir_x(spd, moveDir);
    y += lengthdir_y(spd, moveDir);
}
else{
    image_index = 1;  
    if takeKnockback{
        x += lengthdir_x(knockbackForce, knockback);
        y += lengthdir_y(knockbackForce, knockback);
        knockbackForce = lerp(knockbackForce, 0, 0.1);  
    }else {
        x += lengthdir_x(spd, moveDir);
        y += lengthdir_y(spd, moveDir);
    }
}



