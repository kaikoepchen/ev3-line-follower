function turnLeft(b,pausetime)
%nach rechts drehen indem der linke motor nichts macht und der rechte Motor
%startet


b.motorB.setProperties('power',20)
b.motorB.start
pause(pausetime)
b.motorB.stop



end