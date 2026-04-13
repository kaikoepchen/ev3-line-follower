function linefollowing

%%DOCUMENTATION
%motorLINKS = A
%motorRECHTS=B
%motorOBEN=D
%Ultrasensor=1
%LichtsensorLINKS=4
%LichtsensorRECHTS=3
%power fürs FAHREN GERADEAIS:10
%power fürs DREHEN:20


%Connect mit Roboter
b=EV3
b.connect('usb');
b.beep;


%Variablen definieren
t=0;
N=200; %Anzahl der Iterationen die wir durchlaufen müssen für diesen Test
CR=20; %dies ist das CriticalRatio bei dem der Lichtsensor im reflect Modus schwarz erkennt
pausetime=0.5;
stoppdistance= 25; %hier definieren wir ab welcher Entfernung der Roboter stoppen soll;
playtimeultra=2;
playtimeSOS=3;
colorvalue=5;%hier muss der Wert für die rote Farbe eingefügt werden

%N neu definieren, sodass N nun nur noch die Zeit in Sekunden misst

tic
while toc<N
    toc




%Diese komplette Funktion wird N Iterationen durchlaufen

tic

while toc<numberOfSeconds
    t=t+1;
    lsensor_light=b.sensor3.value;
    rsensor_light= b.sensor4.value;
    ultrasensor=b.sensor1.value;
    linksmessen(t)=lsensor_light;
    rechtsmessen(t)=rsensor_light
    ultramessen(t)=ultrasensor;
    time(t)=t;
    

    if ultrasensor<stoppdistance
        soundobject(b,playtimeultra);

    elseif ultrasensor>stoppdistance
        if lsensor_light <CR && rsensor_light<CR
            %Falls beide Werte unter dem CR liegen, fährt der Roboter sychron nach vorne 
            synchedstartforward(b,pausetime);
        
        
        elseif lsensor_light<CR && rsensor_light>CR
        %Falls der rechte Sensor auf der weißen Fläche ist und der linke auf dem schwarzen, so muss dieser
        %nach links drehen bis der wieder komplett auf dem schwarzen ist
        
            turnRight(b,pausetime);
        
        elseif lsensor_light>CR && rsensor_light<CR
        %Falls der linke Sensor auf der weißen Fläche ist und der rechte auf dem schwarzen, so muss dieser
        %nach links drehen bis der wieder komplett auf dem schwarzen ist
        
            turnLeft(b,pausetime);
        elseif lsensor_light>CR && rsensor_light>CR
        
            backtest(b,playtimeSOS,colorvalue,CR);
        
        end
    end
end 
        

%%PROBLEME 
%wir müssen ein waitFor einbauen, da wir nicht wissen wie lange wir welche
%Funktion ausführen müssen=> gefixet mit pausetime
%experimentell CR genauer bestimmen, damit es besser an der Kante der Linie
%handelt
%erweitern mit collision control=> aktuell durch lauten sound

%Wollen wir ein PDC mit einbauen im Rückwärtsfahren?
%wir können noch PowerUps mit einbringen




%Messwerte darstellen
linksmessen 
rechtsmessen
ultramessen



%Plot unsere Ergebnisse
figure("MessDaten")
hold on
plot(time,linksmessen)
plot(time,rechtsmesen)
plot(time,ultramessen)


b.disconnect
end 