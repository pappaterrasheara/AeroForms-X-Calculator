% RUN_TESTS  Quick checks that the formulas give known answers.
% Run it from anywhere:  run('tests/run_tests.m')  or open it and press Run.
% If something's off, an assert fails and tells you which check it was.

here = fileparts(mfilename('fullpath'));
addpath(genpath(fullfile(here, '..')));
C = constants();
close_to = @(x, expected, tol) abs(x - expected) <= tol;
n = 0;

% --- aerodynamics: hand-checkable numbers
assert(close_to(drag_force(1.225, 50, 10, 0.03), 459.375, 1e-9), 'drag_force');  n = n + 1;
assert(close_to(lift_force(1.225, 70, 16, 0.5), 24010, 1e-9), 'lift_force');      n = n + 1;

% --- orbits: LEO (300 km) to GEO, the classic textbook transfer
[dv1, dv2, ~, t] = hohmann_transfer_delta_v(C.G, C.Earth_mass, 6678e3, 42164e3);
assert(close_to(dv1, 2425.7, 0.5), 'hohmann burn 1');                             n = n + 1;
assert(close_to(dv2, 1466.8, 0.5), 'hohmann burn 2');                             n = n + 1;
assert(close_to(t / 3600, 5.275, 0.01), 'hohmann transfer time');                 n = n + 1;
% ISS-ish orbit at 400 km takes about 92.6 minutes
assert(close_to(kepler_third_law(6778e3, C.mu_Earth), 5553.5, 1), 'kepler');      n = n + 1;

% --- standard atmosphere: published values at 11 km and 15 km
[T, P, rho] = standard_atmosphere(11000);
assert(close_to(T, 216.65, 1e-6), 'ISA T at 11 km');                              n = n + 1;
assert(close_to(P, 22632.6, 1), 'ISA P at 11 km');                                n = n + 1;
assert(close_to(rho, 0.3639, 1e-4), 'ISA rho at 11 km');                          n = n + 1;
[~, P15] = standard_atmosphere(15000);
assert(close_to(P15, 12045, 1), 'ISA P at 15 km');                                n = n + 1;

% --- propulsion: mass ratio of 2 gives v_e * ln(2)
assert(close_to(rocket_equation(3000, 2, 1), 2079.44, 0.01), 'rocket_equation');  n = n + 1;

% --- gas dynamics: at Mach 1 for air, P0/P = 1.893 and T0/T = 1.2
assert(close_to(isentropic_pressure_ratio(1, 1.4), 1.89293, 1e-4), 'P0/P at M=1');     n = n + 1;
assert(close_to(isentropic_temperature_ratio(1, 1.4), 1.2, 1e-12), 'T0/T at M=1');     n = n + 1;
P0 = stagnation_pressure(50000, 2, 1.4);
assert(close_to(static_pressure(P0, 2, 1.4), 50000, 1e-6), 'static/stagnation round trip');  n = n + 1;

% --- utilities
assert(close_to(unit_converter(100, 'm/s', 'km/h'), 360, 1e-9), 'm/s to km/h');   n = n + 1;
assert(close_to(unit_converter(1, 'ATM', 'psi'), 14.6959, 1e-3), 'atm to psi');    n = n + 1;

% --- controls
[pitchOK, yawOK] = stability_check(-0.5, 0.1);
assert(pitchOK && yawOK, 'stability_check');                                      n = n + 1;

% --- bad inputs should give an error, not a wrong number
errored = false;
try
    turn_radius(50, 9.81, 0);
catch
    errored = true;
end
assert(errored, 'turn_radius should reject a 0 degree bank');                     n = n + 1;

fprintf('All %d checks passed.\n', n);
