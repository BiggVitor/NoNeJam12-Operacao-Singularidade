if tutorialDialog > 5 and tutorialDialog < 21{
       alpha = lerp(alpha, 0, 0.1);
        if !freePlayer{
            freePlayer = true;
            obj_player.ded = false;
        }
}


fullscreen();