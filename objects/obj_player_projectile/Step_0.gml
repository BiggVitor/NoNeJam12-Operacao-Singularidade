
switch (state) {
	
    case "disparado":
        image_xscale = lerp(image_xscale, 1, 0.1);
        image_yscale = lerp(image_yscale, 1, 0.1)
    break;
    
    case "destruir":
        destroy();
    break;        

}

collide();

image_angle = direction;
