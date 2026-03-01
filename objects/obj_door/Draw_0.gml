
draw_sprite_ext(sprite_index, image_index, posX, posY, scaleX, scaleY, image_angle, image_blend, image_alpha);
draw_sprite_ext(spr_door2, 0, posX, posY, scaleX, scaleY, image_angle, color, image_alpha);





        
if state != "destroy" and state != "disabled"{
    if !enigma{
        var _text = scribble("[wheel]" + string(message)).starting_format("fnt_ingame", c_lime);
        _text.scale(0.5);
        _text.align(fa_center, fa_middle);
        _text.draw(posX, posY);
    }else{
        var _text = scribble("[wheel]" + string(word[letter])).starting_format("fnt_ingame", c_lime);
        _text.scale(0.5);
        _text.align(fa_center, fa_middle);
        _text.draw(posX, posY);
    }

}


