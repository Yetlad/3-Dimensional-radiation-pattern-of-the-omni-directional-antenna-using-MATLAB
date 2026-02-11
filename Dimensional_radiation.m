clc;
close all;
clear ;

%% Input Commands
tmin = input('The lower bound of theta in degree = 0');
tmax = input('The upper bound of theta in degree = 360');
pmin = input('The lower bound of phi in degree = 0');
pmax = input('The upper bound of phi in degree = 360');

%% Assign increments and conversion factor
tinc = 2;
pinc = 4;
rad  = pi/180;

%% Theta and Phi ranges
theta1 = tmin:tinc:tmax;
phi1   = pmin:pinc:pmax;

theta = theta1 * rad;
phi   = phi1 * rad;

%% Meshgrid
[THETA, PHI] = meshgrid(theta, phi);

%% Field Pattern Input (for display only)
y1 = input('The field pattern: E(THETA,PHI)= 1');
v  = input('The field pattern: P(THETA,PHI)= 1','s');

%% Omni-directional field pattern
y = ones(size(THETA));   % FIXED: matrix, not scalar

%% Convert spherical to Cartesian coordinates
AZ = THETA;
EL = PHI - pi/2;         % FIXED: correct elevation
R  = y;

[X, Y, Z] = sph2cart(AZ, EL, R);

%% Plot 3D Radiation Pattern
figure;
mesh(X, Y, Z);
axis equal;
xlabel('X');
ylabel('Y');
zlabel('Z');
title('3 D Pattern','Color','b','FontName','Helvetica','FontSize',12,'FontWeight','demi');
grid on;

%% Display Input Parameters
fprintf('\n Input Parameters: \n-------------------- ');
fprintf('\n Theta = %2.0f : %2.0f : %2.0f', tmin, tinc, tmax);
fprintf('\n Phi   = %2.0f : %2.0f : %2.0f', pmin, pinc, pmax);
fprintf('\n FIELD PATTERN : %s', v);
fprintf('\n \n Output is shown in the figure below----------- ');
fprintf('\n');
