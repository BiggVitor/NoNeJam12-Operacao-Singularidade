if room == rm_credits image_alpha = 0;

if gameOver{
    x = room_width/2;
    y = room_height/2;
    drawScaleX = lerp(drawScaleX, baseScaleX, 0.2);
    drawScaleY = lerp(drawScaleY, baseScaleY, 0.2);
    exit
}
if ded{
    image_alpha = 0;
    exit;
}


move();
shoot();
invincibility_status();
switch_tool();
use_decoder()


