


draw_set_alpha(alpha);
draw_rectangle_colour(0, 0, room_width, room_height, color, color, color, color, false);
draw_set_alpha(1);


    

if tutorial{
    
    var cx = display_get_gui_width() / 2;
    var cy = display_get_gui_height() -80;
    
    var _skip = scribble("Espaço para pular").starting_format("fnt_interface2", c_white);
    _skip.draw(cx, cy-70);
    _skip.scale(0.5)
    _skip.align(fa_center, fa_middle);
    
    var _floating = levitate_effect(1, .08)
    var text;
    draw_sprite_ext(spr_dialog_box, 0, cx, cy, 3, 3, _floating , c_white, 1);
    if global.ending != 1{
        text = scribble(tutorialText[tutorialDialog]).starting_format("fnt_interface2", c_black);
    }else{
        text = scribble(timeTravelerText[timeTravelerDialog]).starting_format("fnt_interface2", c_black);
    }

    text.align(fa_left, fa_top);
    text.origin(text.get_width()/2, 0);
    text.transform(0.5, 0.5, _floating);
    text.wrap(700);
    text.draw(cx-5, cy-50, typist);
    
    
    
    skip_text();
    
}

if gameOver{
    
    var cx = display_get_gui_width() / 2;
    var cy = display_get_gui_height() / 2;
    
    var text = scribble("[shake]" + string(gameOverMessages[gameOverMessage])).starting_format("fnt_interface2", c_lime);
    text.scale(1.5);
    text.align(fa_center, fa_middle);
    text.draw(cx, cy, gameOverTypist);
    
}

if room == rm_credits{

    if global.ending == 2 and !tutorial{
        
        if glitchDuration-- < FPS*10 and glitchDuration > 0{
            if glitch-- <= 2{
                creditColor = c_lime
                if glitch <= 0 glitch = FPS*random(1.5);
            }else{
                creditColor = c_white
            }

        }else if glitchDuration <= 0{
            close = true;
            creditColor = c_lime
        }
        if close{
            if closeTime-- <= 0{
                show_message("01101110 11100011 01101111 00100000 01110110 01101111 01101100 01110100 01100101 00100001");
                game_end();
            }
        }
        
    }
    
    
    obj_player.gameOver = true;
    
    var cx = display_get_gui_width() / 2;
    var cy = display_get_gui_height() / 2;
    
    var _end = scribble("Final " + string(global.ending+1) + "/3: " + string(endings[global.ending])).starting_format("fnt_interface2", c_white);
    _end.align(fa_center, fa_middle);
    _end.scale(0.8);
    _end.draw(cx, 24);
    
    var text = scribble("Você consegiu!! Você salvou a humanidade!!\nEspero que tenha se divertido!\nE muito obrigado por jogar!\n\nMúsicas por: DavidKBD\nO resto: Eu").starting_format("fnt_interface2", creditColor);
    text.align(fa_center, fa_middle);
    text.draw(cx, cy-16,typist);
    
}
