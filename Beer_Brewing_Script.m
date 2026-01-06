% Beer Brewing Mash Model: Temperature and Sugar Dynamics
% Brooks Emerick - April 2025

% Parameters
k = 0.05;              % Heat loss coefficient [1/min]
T_env = 80;            % Ambient temperature [°C]
T_target = 65;         % Target temperature [°C]
H = 0;                 % Constant heating rate [°C/min]

S_max = 100;           % Max sugar concentration [g/L]
r0 = 0.08;              % Max sugar conversion rate [1/min]
T_opt = 65;            % Optimal enzyme temperature [°C]
sigma = 10;             % Width of optimal range [°C]

% Time span and initial conditions
tspan = linspace(0,100,1e4);        % Simulate for 60 minutes
T0 = 10;               % Initial temperature [°C]
S0 = 0;                % Initial sugar concentration [g/L]
y0 = [T0; S0];         % Initial state vector
r  = @(y) r0 * exp(-((y - T_opt).^2) / sigma^2);

% ODE system
mash_rhs = @(t, y) [
    -k * (y(1) - T_env) + H;                                           % dT/dt
    r(y(1)) * (S_max - y(2))           % dS/dt
];

% Solve
[t, Y] = ode45(mash_rhs, tspan, y0);

% Extract results
T = Y(:,1);
S = Y(:,2);

% Plot results
figure(1)
subplot(3,1,1)
plot(t, T, 'b', 'LineWidth', 2)
xlabel('Time [min]'), ylabel('Temperature [°C]')
title('Mash Temperature Over Time'), grid on
subplot(3,1,2)
plot(t, S, 'r', 'LineWidth', 2)
xlabel('Time [min]'), ylabel('Sugar Concentration [g/L]')
title('Sugar Concentration Over Time'), grid on
subplot(3,1,3)
plot(T, r(T), 'g', 'LineWidth', 2)
xlabel('Mash Temperature'), ylabel('production rate')
title('Sugar Concentration Over Time'), grid on


