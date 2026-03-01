
state = "closed";

shakeMax = 1;
shakeDuration = 0;

texts = ["C", "A", "B"];
passwords= ["dado", "servidor", "senha"]
password = 0;
corrects = 0;

baseScaleX = 1;
scaleX = baseScaleX;
baseScaleY = 1;
scaleY = baseScaleY

incialState = "closed";

posX = x;
posY = y

shake = function(){
    
    if shakeDuration-- > 0{
        
        posX = x + irandom_range(-shakeMax, shakeMax);
        posY = y + irandom_range(-shakeMax, shakeMax);
        
    }else{
        state = incialState;
    }
    
}
soundCd = 0;
life = FPS*7;