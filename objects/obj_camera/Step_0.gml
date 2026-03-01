
//x = target.x;
//y = target.y
if obj_player.gameOver{
    zoom = lerp(zoom, 0.8, 0.1);
    x = target.x;
    y = target.y;
    
}else{
    var dir = point_direction(target.x, target.y, mouse_x, mouse_y);
    var dist = point_distance(target. x, target.y, mouse_x, mouse_y);
    x = lerp(x, target.x + lengthdir_x(clamp(dist, 0, 16), dir), 0.2)
    y = lerp(y, target.y + lengthdir_y(clamp(dist, 0, 16), dir), 0.2)
    //x = lerp(x, target.x, 0.2);
    //y = lerp(y, target.y, 0.2);
    zoom = lerp(zoom, zoomTarget, 0.1);
}


var cx = camera_get_view_x(cam) + camera_get_view_width(cam) * 0.5;
var cy = camera_get_view_y(cam) + camera_get_view_height(cam) * 0.5;




width = baseW * zoom;
height = baseH * zoom;



camera_set_view_size(cam, width, height);
camera_set_view_pos(cam, cx - width * 0.5, cy - height * 0.5);

//view_set_hport(view_current, height)
//view_set_wport(view_current, width)