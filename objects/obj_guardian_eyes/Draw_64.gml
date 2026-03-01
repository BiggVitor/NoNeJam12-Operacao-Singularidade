if draw{

    
    var cx = display_get_gui_width() / 2;
    //var cy = display_get_gui_height() / 2;
    
    var _text = scribble("Suprema guardiã da [wave]singularidade").starting_format("fnt_interface2", c_yellow);
    _text.scale(decodingTextSize-0.4);
    _text.blend(c_white, decodingTextAlpha);
    _text.align(fa_center, fa_middle);
    _text.draw(cx, 60);
    
    var _text2;
    
    if guardian.hp < guardian.maxHp/2{
        _text2 = scribble("[c_red][shake]" + string(guardian.hp) + "/" + string(guardian.maxHp)).starting_format("fnt_interface", c_yellow);
    }else{
        _text2 = scribble(string(guardian.hp) + "/" + string(guardian.maxHp)).starting_format("fnt_interface", c_yellow);
    }
    _text2.scale(decodingTextSize-0.6);
    _text2.blend(c_white, decodingTextAlpha);
    _text2.align(fa_center, fa_middle);
    _text2.draw(cx, 100);
    
    if decodingTextPulse-- <= 0{
        decodingTextSize += 0.1 
        decodingTextPulse = FPS*0.65;
    }
    
    decodingTextSize = lerp(decodingTextSize, 1.2, 0.1);
    decodingTextAlpha = lerp(decodingTextAlpha, 1, 0.1);
    
    if decodingTextSize <= 1.3 and !decodingImpactSound{
        decodingImpactSound = true;
        audio_play_sound(snd_impact, 0, 0, global.volume);
    }
    
}