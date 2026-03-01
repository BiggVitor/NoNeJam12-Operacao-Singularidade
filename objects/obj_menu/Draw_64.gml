draw_text(32, 32, selected)


var cx = display_get_gui_width();
var cy = display_get_gui_height();
var color = c_black
var textColor = c_lime;
var pad = 100;
 
draw_set_alpha(0.9)
draw_rectangle_colour(0, 0, cx/3+size, cy, color, color, color, color, false);

size = lerp(size, maxSize, 0.5);

draw_set_alpha(1);


if selected == noone{
    maxSize = 0;
    for (var i = 0; i < array_length(optionsText); i++) {
    var text;
    if option == i {
        textColor = c_white;
        text = scribble("[wave]" + string(optionsText[i])).starting_format("fnt_interface2", textColor);
    }
    else {
        textColor = c_lime;  
        text = scribble(optionsText[i]).starting_format("fnt_interface2", textColor);
    }  
	   text.draw(64, 300+(pad*i), );
    }
}else if selected == "Opções"{
    maxSize = 250;
    for (var i = 0; i < array_length(optionsOptions); i++) {
    var text;
    var _var = [global.screenMotion, global.volume, global.volumeMusic, ""];
    if option == i {
        textColor = c_white;
        text = scribble("[wave]" + string(optionsOptions[i]) + " " + string(_var[i])).starting_format("fnt_interface2", textColor);
    }
    else {
        textColor = c_lime;  
        text = scribble(string(optionsOptions[i]) + " " + string(_var[i])).starting_format("fnt_interface2", textColor);
    }  
	   text.draw(64, 300+(pad*i), );
    }
    
}


var eft = levitate_effect(3, 0.01);
var eft2 = levitate_effect(.2, 0.01)
draw_sprite_ext(spr_black_hole, 0, 212, 160, eft2+2.5, eft2+2.5, eft+15, c_white, 1);


draw_set_alpha(transition)
draw_rectangle_colour(0, 0, cx, cy, c_black, c_black, c_black, c_black, 0);

draw_set_alpha(1);

if selected == "Sair" and transition > 0.9{
    var text = scribble("Muito bem...").starting_format("fnt_interface2", c_lime);
    text.align(fa_center, fa_middle);
    text.draw(cx/2, cy/2);
}

if transition <= 0.1{
    var crdt = scribble("F11 Tela cheia\nMúsicas por: DavidKBD").starting_format("fnt_interface2", c_lime);
    crdt.scale(0.5);
    crdt.draw(16, cy-48);
}
