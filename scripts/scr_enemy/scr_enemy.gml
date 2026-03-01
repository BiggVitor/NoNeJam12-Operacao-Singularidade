

function enemy_move(){
    if point_distance(x, y, obj_player.x, obj_player.y) <= range{
        spd = lerp(spd, 0, 0.1)
        if spd <= 0.1 {
            state = type;
            spd = 0;   
        }
   
    }else{
        spd = lerp(spd, maxSpd, 0.1);
    } 
    moveDir = point_direction(x, y, obj_player.x, obj_player.y);
}

function attack_gunner(){
    
    if dodgeTime-- <= 0{
        if dodges < maxDodges{
            var dist = 60
            moveDir = point_direction(x, y, x+irandom_range(-dist, dist), y+irandom_range(-dist, dist));
            dodgeTime = dodgeMaxTime
            dodges++;
            spd = 5;
            
            var shoot = instance_create_layer(x, y, "Projectiles", obj_enemy_projectile);
            shoot.direction = point_direction(x, y, obj_player.x, obj_player.y);
            
            drawScaleX = 2.5;
            
        }else{
            state = "recuperando"
            alarm[0] = FPS*1.5;
            dodges = 0;
            spd = 0;
        }
    }

    if spd > 0.1 create_trail();
    
    spd = lerp(spd, 0, 0.1);
}



function attack_mage(){

    if projectiles < maxProjectiles{
        drawScaleX = 1.5;
        var xx = x + lengthdir_x(12, projectilesDirection + (359/maxProjectiles*projectiles));
        var yy = y + lengthdir_y(12, projectilesDirection + (359/maxProjectiles*projectiles));
        var shoot = instance_create_layer(xx, yy, "projectiles", obj_enemy_projectile);
        shoot.direction = projectilesDirection + (359/maxProjectiles*projectiles);
        shoot.speed = 0.1;
        shoot.alarm[2] = FPS-projectiles;
        
        projectiles++;
    }else{
        state = "recuperando"
        alarm[0] = FPS*2.5;
        projectiles = 0;
    }
}


function attacks_guardian(_atk = irandom(phase)){

    if _atk == 0{
        state = "bullet hell"
    }
    else if _atk == 1{
    	state = "comet barrage"
    }
    else if _atk == 2{
        state = "side shoot";
        sideShootTimesMax = irandom_range(1, 3);
        alarm[1] = FPS;
    }
    
    
}

function attacks_guardian_bullet_hell(){
    
    
    if repeats < maxRepeats*phase{ 
        if repeatsTimer <= 0{
            if projectiles < maxProjectiles{
                drawScaleX = 1.5;
                var xx = x + lengthdir_x(32, 0 + (359/maxProjectiles*projectiles+ (repeats*8)));
                var yy = y + lengthdir_y(32, 0 + (359/maxProjectiles*projectiles+ (repeats*8)));
                var shoot = instance_create_layer(xx, yy, "projectiles", obj_enemy_projectile);
                shoot.direction = 0 + (359/maxProjectiles*projectiles + (repeats*8));
                shoot.speed = 0.1;
                shoot.normalSpeed = 1;
                shoot.alarm[2] = FPS-projectiles;
                    
                projectiles++;
            }else{
                projectiles = 0;
                repeatsTimer = FPS/(phase*2);
                repeats++
            }
        }else{
            repeatsTimer--;
        }
    }else{
        state = "recuperando"
        alarm[0] = FPS*2.5;
        repeats = 0;
    }
        
}
function attacks_guardian_comet_barrage(){
    if dodgeTime-- <= 0{
        if dodges < maxDodges+(phase-1){
            var dist = 120
            moveDir = point_direction(x, y, x+irandom_range(-dist, dist), y+irandom_range(-dist, dist));
            dodgeTime = dodgeMaxTime/phase;
            dodges++;
            spd = 5;
            
            var dir = point_direction(x, y, obj_player.x, obj_player.y);
            var xx = lengthdir_x(32, dir);
            var yy = lengthdir_y(32, dir);
            repeat (6) {
                var shoot = instance_create_layer(x + xx, y + yy, "Projectiles", obj_enemy_projectile);
                shoot.direction = dir + irandom_range(-30, 30);
            }

            
            drawScaleX = 2.5;
            
        }else{
            state = "recuperando"
            alarm[0] = FPS*1.5;
            dodges = 0;
            spd = 0;
        }
    }

    if spd > 0.1 create_trail();
    
    spd = lerp(spd, 0, 0.1);
}
function attacks_guardian_ambush(){
    
    if !ambush return;
    
    var p = obj_player;
    
    
    if aProjectiles < maxAProjectiles{
        var proj = instance_create_layer(p.x + ambushDirection, p.y-16+(aProjectiles*8), "projectiles", obj_enemy_projectile);
        if p.x > proj.x proj.direction = 0;
        else proj.direction = 180;    
        
        aProjectiles++
    }else{
        ambush = false;
        aProjectiles = 0;
        alarm[2] = ambushTime;
    }

}
function attacks_guardian_side_shoot(){
    
    x = lerp(x, obj_player.x + (175*side), 0.2)
    y = lerp(y, obj_player.y, 0.1);
    
    if sideShootCd-- <= 0 and point_distance(x, y, obj_player.x, obj_player.y) > 150{
        var shoot = instance_create_layer(x, y, "Projectiles", obj_enemy_projectile);
        shoot.direction = point_direction(x, y, obj_player.x, obj_player.y) + irandom_range(-30, 30);
        sideShootCd = FPS/6;
    }

    create_trail();   
}





