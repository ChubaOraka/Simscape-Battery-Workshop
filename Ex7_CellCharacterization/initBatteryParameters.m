% initBatteryParameters script specify initial parameters
%
%  To load these parameters in a Simulink model workspace, use:
%     ws=get_param('sl_battery','ModelWorkspace');
%     evalin(ws,'initBatteryParameters')

%  Copyright 2023-2024 The MathWorks, Inc.

% SOC breakpoints (more at low breakpoints SOC)
SOC_vec = [0:0.05:0.25 0.3:0.1:1] ;
Temperature_vec = [0 10 25 35 45];

% constant initial lookup tables of correct size
v0 = 3.7;    %  [V]
rc = 0.01;   %  [Ohms]
tc1 = 1;     %  [s]
tc2 = 30;    %  [s]
tc3 = 200;   %  [s]

% make lookup tables of correct size
numSOCBP = length(SOC_vec);
numTemperatureBP = length(Temperature_vec);
Em = ones(numSOCBP,numTemperatureBP)*v0;

% resistance
R0 = ones(numSOCBP,numTemperatureBP)*rc;
R1 = ones(numSOCBP,numTemperatureBP)*rc;
R2 = ones(numSOCBP,numTemperatureBP)*rc;
R3 = ones(numSOCBP,numTemperatureBP)*rc;

% Time constants
Tau1 = ones(numSOCBP,numTemperatureBP)*tc1;
Tau2 = ones(numSOCBP,numTemperatureBP)*tc2;
Tau3 = ones(numSOCBP,numTemperatureBP)*tc3;

% Capacitance lookup tables for Powertrain Blockset
C1 = Tau1./R1;
C2 = Tau2./R2;
C3 = Tau3./R3;

% Battery Capacity
AH = 2.8;  % [Ahr]

