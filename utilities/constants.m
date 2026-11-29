function C = constants()
% CONSTANTS  Values that show up all over the place, in one struct.
% Use it like:  C = constants();  C.g0

C.g0 = 9.80665;               % standard gravity, m/s^2
C.G = 6.67430e-11;            % gravitational constant, m^3/(kg s^2)
C.R_air = 287.058;            % specific gas constant for air, J/(kg K)
C.R_universal = 8.314462618;  % universal gas constant, J/(mol K)
C.gamma_air = 1.4;            % ratio of specific heats for air
C.Earth_radius = 6371000;     % mean radius, m
C.Earth_mass = 5.972e24;      % kg
C.mu_Earth = 3.986004418e14;  % G * M for Earth, m^3/s^2
C.P0 = 101325;                % sea-level pressure, Pa
C.T0 = 288.15;                % sea-level temperature, K
C.rho0 = 1.225;               % sea-level air density, kg/m^3
end
