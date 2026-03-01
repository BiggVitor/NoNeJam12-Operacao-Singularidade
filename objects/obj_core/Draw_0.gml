draw_sprite_ext(sprite_index, image_index, posX, posY, scaleX, scaleY, image_angle, image_blend, image_alpha);

if state == "closed"{ 
    var text = scribble("[wheel]" + string(texts[corrects])).starting_format("fnt_ingame", c_lime);
    text.align(fa_center, fa_middle);
    text.draw(x, y);   
}
