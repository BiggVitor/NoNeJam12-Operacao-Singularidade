var inst = instance_nearest(xstart, y, obj_vault);

if instance_exists(inst) and inst.state == "loading" or instance_exists(obj_enemy_guardian) and obj_enemy_guardian.state !="sleeping"{
    
    if alarm[0] <= 0 alarm[0] = FPS/12;
    x = xstart;
    
}else{
    x = -100
}