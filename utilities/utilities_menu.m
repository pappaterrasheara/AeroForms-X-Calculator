function utilities_menu()
% UTILITIES_MENU  Constants, standard atmosphere and a unit converter.

while true
    clc;
    fprintf('=== Utilities ===\n');
    fprintf('1. Show common constants\n');
    fprintf('2. Standard atmosphere at an altitude (0-20 km)\n');
    fprintf('3. Unit converter\n');
    fprintf('4. Back to main menu\n');

    choice = ask_choice(4);
    if choice == 4
        return;
    end

    try
        switch choice
            case 1
                C = constants();
                fprintf('\nStandard gravity g0         %.5f m/s^2\n', C.g0);
                fprintf('Gravitational constant G    %.5e m^3/(kg s^2)\n', C.G);
                fprintf('Gas constant for air        %.3f J/(kg K)\n', C.R_air);
                fprintf('Universal gas constant      %.6f J/(mol K)\n', C.R_universal);
                fprintf('Gamma for air               %.1f\n', C.gamma_air);
                fprintf('Earth radius (mean)         %.0f m\n', C.Earth_radius);
                fprintf('Earth mass                  %.3e kg\n', C.Earth_mass);
                fprintf('Earth mu (G*M)              %.6e m^3/s^2\n', C.mu_Earth);
                fprintf('Sea-level pressure          %.0f Pa\n', C.P0);
                fprintf('Sea-level temperature       %.2f K\n', C.T0);
                fprintf('Sea-level air density       %.3f kg/m^3\n', C.rho0);

            case 2
                h = ask_number('Altitude (m)');
                [T, P, rho] = standard_atmosphere(h);
                fprintf('\nAt %.0f m:\n', h);
                fprintf('Temperature  %.2f K\n', T);
                fprintf('Pressure     %.1f Pa\n', P);
                fprintf('Density      %.4f kg/m^3\n', rho);

            case 3
                fprintf('\nUnits: m/s km/h mph knots | kg lb | N lbf | Pa kPa bar atm psi | m km ft\n');
                value = ask_number('Value');
                fromUnit = input('From unit (like m/s): ', 's');
                toUnit = input('To unit (like km/h): ', 's');
                result = unit_converter(value, fromUnit, toUnit);
                fprintf('\n%g %s = %.4f %s\n', value, strtrim(fromUnit), result, strtrim(toUnit));
        end
    catch err
        fprintf('\nCouldn''t calculate that: %s\n', err.message);
    end
    wait_for_key();
end
end
