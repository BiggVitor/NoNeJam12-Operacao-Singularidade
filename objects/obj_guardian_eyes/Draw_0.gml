draw_sprite_ext(sprite_index, image_index, x, y, scaleX*image_xscale, scaleY*image_yscale, guardian.image_angle, image_blend, image_alpha);

if state == "closed"{ 
    draw_sprite(spr_guardian_hologram, 0, x, y-4)
    var text = scribble("[wheel]" + string(password)).starting_format("fnt_ingame", c_lime);
    text.align(fa_center, fa_middle);
    text.draw(x, y-32);   
}
