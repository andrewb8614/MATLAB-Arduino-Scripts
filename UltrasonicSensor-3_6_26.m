

%Clears previous Arduino
clear
clc
close all

%Loads Current Arduino
andrewsArduino = arduino('/dev/cu.usbmodem101','uno', 'libraries','ultrasonic');
TRIG_PIN = 'D8';
ECHO_PIN = 'D7';
SPEAK_PIN = 'D5';

% Setup ultrasonic sensor
ultraSensor = ultrasonic(andrewsArduino,TRIG_PIN,ECHO_PIN);


for numTests = 1:20
    distance = readDistance(ultraSensor)
    pause(0.25)
    if (distance < 1.25 && distance > 1)
playTone(andrewsArduino,SPEAK_PIN,440,1);

    elseif (distance < 1 && distance >0.75)
        % Warn the driver with lights
    playTone(andrewsArduino,SPEAK_PIN,880,1);

    elseif (distance < 0.75)
        
        playTone(andrewsArduino,SPEAK_PIN,1360,.1);
       
    end


end
