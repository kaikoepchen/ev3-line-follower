function synchedstartbackward(b,pausetime)

%Variabeln definieren
% motorR=b.motorB;
% motorL=b.motorA;

%BrakeModus Brake, da wir nicht wollen, dass der gesamte Roboter in der
%weißen Fläche landet
b.motorB.brakeMode = 'Brake';
b.motorB.speedRegulation = 'Off';
b.motorB.power = -10; %geringe Geschwindigkeit, da sonst die Messungen alle zu ungenau sind

%%MOTOR STARTEN
b.motorB.syncedStart(b.motorA,'turnRatio',0)


pause(pausetime)
b.motorB.stop
end