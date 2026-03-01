

draw_sprite_ext(sprite_index, image_index, x, y, drawScaleX, drawScaleY, angle, image_blend, image_alpha);


if gameOver exit;

if tool{
    var dir = point_direction(x, y, mouse_x, mouse_y);
    var _color = c_lime;
    var xx = x + lengthdir_x(200, dir)
    var yy = y + lengthdir_y(200, dir);
    var col = [obj_door, obj_core, obj_guardian_eyes];
    var line = collision_line(x, y, xx, yy , col, false, false);
    
    
    
    if line != noone{
        var dist = point_distance(x, y, line.x, line.y);
        xx = x + lengthdir_x(dist, dir);
        yy = y + lengthdir_y(dist, dir);
        draw_line_colour(x, y, xx, yy, _color, _color);
    }

}

draw_sprite_ext(tools[tool], 0, x, y, drawScaleX + cannonScaleX, drawScaleY + cannonScaleY, point_direction(x, y, mouse_x, mouse_y), image_blend, image_alpha);
