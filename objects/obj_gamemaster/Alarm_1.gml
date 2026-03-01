if gameOverMessage+1 <= array_length(gameOverMessages)-1{
    gameOverMessage++
    alarm[1] = FPS*6;
}else{
    game_end();
}