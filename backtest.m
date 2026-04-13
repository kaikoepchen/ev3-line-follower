function backtest(b,playtime,colorvalue,CR)
pausetime=0.5;

b.playTone(100,playtime,50)


b.sensor3.mode=DeviceMode.Color.Col;
b.sensor4.mode=DeviceMode.Color.Col;

if sensor3.value == colorvalue || sensor4.value== colorvalue
    soundfinish(b)

elseif sensor3.value ==6 && sensor4.value == 5
    while sensor3.value ~= 5
        turnLeft(b,pausetime)
    end 

elseif sensor3.value == 5 && sensor4.value == 6
    while sensor4.value~= 5
        tunrRight(b,pausetime)
    end 

elseif sensor3.value == 6 || sensor.value== 6
    b.sensor3.mode=DeviceMode.Color.Reflect;
    b.sensor4.mode=DeviceMode.Color.Reflecto;
    while sensor3.value <CR || sensor4.value<CR
        synchedstartbackward(b);

    end 
end


end