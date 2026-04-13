function turnRight(b,pausetime)
%nach rechts drehen indem der linke motor nichts macht und der rechte Motor
%startet


b.motorA.setProperties('power',20)
b.motorA.start
pause(pausetime)
b.motorA.stop



end