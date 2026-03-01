if state == "regenerating" exit;

if sideShootTimes < sideShootTimesMax{
    sideShootTimes++;
    side = -side;
    alarm[1] = FPS;
}else{
    sideShootTimes = 0;
    state = "recuperando"
    alarm[0] = FPS;
}
