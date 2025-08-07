clear;  % clear the memory
clf;    % clear the figure to start new

Angle    = [-20;   -15;  -10; -5;     0;    5;   10;  15;    20];   %% enter data by hand - change to your numbers 
Voltage  = [2.03; 2.16; 2.25; 2.41; 2.54; 2.61; 2.73; 2.89; 2.98];  %% enter data by hand - change to your numbers


plot(Voltage,Angle,'*');  % plot data as * points
hold on;                  % hold the plot so that the next one will overlay

AngleCal = (Voltage-2.52)*42;   %% The linear calibration curve. Numbers were selected by hand to get a good fit
plot(Voltage, AngleCal,'r')

xlabel('Voltage')
ylabel('Angle (degrees)')