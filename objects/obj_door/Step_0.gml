



switch (state) {
	
    case "disabled":
        color = c_grey
        if global.level >= level state = "closed";
    break;    
    
    case "locked":
        color = c_white;
    break;        

    case "closed":
        color = c_white;
    break;

    case "denied":
        color = c_red;
        shake();
    break;            
    
    case "open":
        scaleX = lerp(scaleX, baseScaleX, 0.2);
        scaleY = lerp(scaleY, baseScaleY, 0.1);
        color = c_lime;
    break;    
    
    case "destroy":
        scaleX = lerp(scaleX, 0, 0.2);
        scaleY = lerp(scaleY, 0, 0.1);
        if scaleY <= .2 {
            explode();
            instance_destroy()
        }
    break; 

    case "loading":
        spawn_enemies(); 
        scaleX = lerp(scaleX, baseScaleX, 0.2);
        scaleY = lerp(scaleY, baseScaleY, 0.1);
    break;
}



posX = lerp(posX, x, 0.2);
posY = lerp(posY, y, 0.2);