  %% Make sure to remove the arduino object from workspace
clear
clc
close all

% Connections
    spicyArduino = arduino('/dev/cu.usbmodem101','uno'); %Arduino load in
    thermistor_Pin = 'A0' %temperature sensor pin number
    ledPin = 'D13'; %LED pin number




%Setup
    %Constants for the Steinhart-Hart equation and calculation of resistance
        A = 1.009249522e-03; 
        B = 2.378405444e-04; 
        C = 2.019202697e-07; 
        R1 = 10000;
        V_in = 5;
    
        
    delayTime = 1; %Time between readings
    voltage(1) = readVoltage(spicyArduino,thermistor_Pin); % Grabs voltage from the arduino
    threshold = 73; % tempF threshold to turn on LED at 80F 


    %This calculates the resistance of the thermistor
        R2(1) = R1 * (V_in/voltage(1) - 1);






%Startup
    writeDigitalPin(spicyArduino, ledPin, 0); %Turns off LED
    disp('Starting Reading...'); %Startup Message
    dataPoints = 32; % number of data points to capture



for j = 1:dataPoints %Data Reading Loop (Time and Temperature)   

    pause(delayTime);   % Pause for delayTime. Replace the ? in the pause command below.
 
    voltage(j) = readVoltage(spicyArduino,thermistor_Pin);  %Reads voltage at each time interval

    R2(j) = R1 * (V_in/voltage(j) - 1); %Resistance calculation for tempK calculation
    tempK(j) = 1./(A+(B*log(R2(j)))+C*(log(R2(j))).^3);  %Calculates TempK at each time interval (Steinhart-Hart equation)
    tempF(j) = 1.8.*(tempK(j) - 273.15)+32   %Calculates TempF at each time interval (TempK to TempF)

    time(j) = [delayTime*(j-1)] %time interval arrary

     %   disp(tempF)        %For testing
     %  disp(voltage)       %For testing
      
    
    if tempF(j) >= threshold % Checks if the temperature being read is greater than threshold
      writeDigitalPin(spicyArduino, ledPin, 1); %Turns on LED if true (temp meets or exceeds threshold)
      
       
    else %Temp threshold req not met
      writeDigitalPin(spicyArduino, ledPin, 0); %turn off LED

    end %end if

    
end %end loop

disp('Done reading voltages!'); %Message displays when arduino is done taking measurements

%Testing
    % disp(tempF)        
    % disp(time)      
   timeVsTemp = [time;tempF];
    disp(timeVsTemp)
 

% Plot the temperature data
plot(time, tempF);
xlabel('Time (s)');
ylabel('Temperature (°F)');
title('Temperature vs Time');
grid on;


