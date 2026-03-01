
if corrects >= 3{
    state = "closed";
    guardian.state = "destroying"
    if !stopSound{
        audio_stop_all();
        stopSound = 1;
    }
}else{
   password = passwords[corrects]; 
}



if !instance_exists(guardian){
    instance_destroy();
}

if guardian.phase == 2{
    image_blend = c_red;
}

if guardian.state == "regenerating"{
    state = "closed";   
}else{
    state = "open";
}

x = guardian.x;
y = guardian.y;

scaleX = lerp(scaleX, baseScaleX, 0.2);
scaleY = lerp(scaleY, baseScaleY, 0.2);

image_xscale = guardian.drawScaleX;
image_yscale = guardian.drawScaleY;