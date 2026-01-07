%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% File: dripIrrigationModel.m
%
% Descripton: Simulate and size a drip irrigation system based on user inputs
%
% System Characteristics:
%  - 9 inch hole spacing
%  - 1/8 inch hole diameter
%  - 3 inch hose diameter (polyethylene)
%  - 3 inch PVC diameter
%  - 4 inch feed pipe diameter (schedule 40 galvanized steel)
%
% Record of Revisions (Date | Programmer | Change):
%  12/04/2023 | Rhys DeLoach | Original program
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

clear; close all; clc;

% Inputs
SourceDistance = input('Enter the Distance from the Water Source to the Field (Feet) >>> ');
Elevation     = input('Elevation with the Source being the Datum (Feet) >>> ');
FieldSize     = input('Field Area in Acres >>> ');
Inches        = input('Number of Inches of Water needed in a Week >>> ');
RowSpacing    = input('Row Spacing in Inches >>> ');
RowLength     = input('Length of Rows in whole feet >>> ');
Qhole         = input('Desired Flow Rate per Hole (GPH) >>> ');

% Variables
FieldSizeFt2 = FieldSize * 43560; % Acres to square feet
WaterHeight  = Inches / 12; % Inches to feet
VolumeWater  = WaterHeight * FieldSizeFt2;

RowSpacingFt = RowSpacing / 12; % Inches to feet
Rows         = floor(FieldSizeFt2 / RowLength / RowSpacingFt);

% Fittings
Tees     = Rows - 1;
Bends    = 2;
Reducer  = 1;
Couplings = ceil(SourceDistance / 20) - 1;

Lpipe = SourceDistance;
Lpvc  = Rows * RowSpacingFt;
Lhose = RowLength;

NumberOfHoles = RowLength / 0.75; % 0.75 ft spacing per hole

% Flow
QholeFt3s = Qhole / 26930;          
Qpipe      = QholeFt3s * NumberOfHoles * Rows;

RuntimeHours = VolumeWater / Qpipe / 3600;

% Areas and Velocities
Dpipe  = 4 / 12; % ft
Apipe  = pi * (Dpipe/2)^2;
vpipe  = Qpipe / Apipe;

Dpvc   = 3 / 12; % ft
Apvc   = pi * (Dpvc/2)^2;
vpvc   = Qpipe / Apvc;

Dhose  = 3 / 12; % ft
Ahose  = pi * (Dhose/2)^2;
vhose  = Qpipe / Ahose / Rows;

Dhole  = 1/8 / 12; % ft
Ahole  = pi * (Dhole/2)^2;
vhole  = Qpipe / Ahole / NumberOfHoles;

% Head Loss
p = 1.94; % lb/ft³
mu = 2.34e-5; % lb/(ft·s)
g = 32.1741; % ft/s²

% Friction factor calculation using Colebrook function
fpipe  = colebrook(0.01, p*vpipe*Dpipe/mu, Dpipe, 4.9e-4);
fpvc   = colebrook(0.01, p*vpvc*Dpvc/mu, Dpvc, 0.49e-5);
fhose  = colebrook(0.01, p*vhose*Dhose/mu, Dhose, 2.3e-5);

% Major head losses
hmajor = fpipe*Lpipe*vpipe^2/(2*g*Dpipe) + ...
         fpvc*Lpvc*vpvc^2/(2*g*Dpvc) + ...
         fhose*Lhose*vhose^2/(2*g*Dhose);

% Minor head losses
hminor = Tees*0.9*vpvc^2/(2*g) + ...
         Reducer*0.5*vpipe^2/(2*g) + ...
         Couplings*0.08*vpipe^2/(2*g) + ...
         Bends*0.5*vpvc^2/(2*g);

headloss = hmajor + hminor;

% Pump Calculations
headpump = headloss + Elevation + vhole^2/(2*g);

WorkPumpHP = (headpump * p * Qpipe * g) * 0.0018; % Base sizing
WorkPumpHP = WorkPumpHP * 1.15; % Add 15% safety margin

% Display Results
fprintf('\nEstimated Runtime (hours): %.2f\n', RuntimeHours);
fprintf('Required Pump Head (ft): %.2f\n', headpump);
fprintf('Estimated Pump Power (HP): %.2f\n', WorkPumpHP);