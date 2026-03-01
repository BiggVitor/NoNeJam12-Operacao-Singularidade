

if state == "loading"{
    
    var cx = display_get_gui_width() / 2;
    //var cy = display_get_gui_height() / 2;
    
    var _text = scribble("DECODIFICANDO").starting_format("fnt_interface", c_yellow);
    _text.scale(decodingTextSize);
    _text.blend(c_white, decodingTextAlpha);
    _text.align(fa_center, fa_middle);
    _text.draw(cx, 60);
    
    var _text2;
    
    if alarm[1] <= FPS*10{
        _text2 = scribble("sobreviva: [c_red][shake]"  + string(round(alarm[1]/FPS))).starting_format("fnt_interface", c_yellow);
    }else{
        _text2 = scribble("sobreviva: [c_white]" + string(round(alarm[1]/FPS))).starting_format("fnt_interface", c_yellow);
    }
    _text2.scale(decodingTextSize-0.5);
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


