if gameOver exit;

var cx = display_get_gui_width() / 2;
var cy = display_get_gui_height() / 2;
var text = scribble("Nova senha adicionada ao diretório...").starting_format("fnt_interface2", c_yellow);
text.scale(0.8);
text.align(fa_center, fa_middle);
text.blend(c_white, notify);
text.draw(cx, cy-32);

notify = lerp(notify, 0, 0.005);

draw_sprite_ext(spr_interface, 0, 0, 36, 3, 3, 0, c_white, 1);
draw_set_font(fnt_interface);
draw_set_colour(c_lime);
    draw_text(56, 62, hp);
    draw_text(56, 124, lifes);
draw_set_colour(c_white)
draw_set_font(-1);

