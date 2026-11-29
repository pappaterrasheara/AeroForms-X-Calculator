function aerodynamics_menu()
% AERODYNAMICS_MENU  Lift, drag and the numbers that go into them.
% Defaults in [brackets] are sea-level air, press Enter to use them.

while true
    clc;
    fprintf('=== Aerodynamics ===\n');
    fprintf('1. Drag force\n');
    fprintf('2. Lift force\n');
    fprintf('3. Dynamic pressure\n');
    fprintf('4. Lift-to-drag ratio\n');
    fprintf('5. Mach number\n');
    fprintf('6. Reynolds number\n');
    fprintf('7. Back to main menu\n');

    choice = ask_choice(7);
    if choice == 7
        return;
    end

    try
        switch choice
            case 1
                rho = ask_number('Air density (kg/m^3)', 1.225);
                V = ask_number('Airspeed (m/s)');
                S = ask_number('Reference area (m^2)');
                Cd = ask_number('Drag coefficient Cd');
                fprintf('\nDrag = %.3f N\n', drag_force(rho, V, S, Cd));

            case 2
                rho = ask_number('Air density (kg/m^3)', 1.225);
                V = ask_number('Airspeed (m/s)');
                S = ask_number('Wing area (m^2)');
                Cl = ask_number('Lift coefficient Cl');
                fprintf('\nLift = %.3f N\n', lift_force(rho, V, S, Cl));

            case 3
                rho = ask_number('Air density (kg/m^3)', 1.225);
                V = ask_number('Airspeed (m/s)');
                fprintf('\nDynamic pressure = %.3f Pa\n', dynamic_pressure(rho, V));

            case 4
                L = ask_number('Lift (N)');
                D = ask_number('Drag (N)');
                fprintf('\nL/D = %.3f\n', lift_to_drag_ratio(L, D));

            case 5
                V = ask_number('Speed (m/s)');
                a = ask_number('Speed of sound (m/s)', 340.3);
                fprintf('\nMach = %.3f\n', mach_number(V, a));

            case 6
                rho = ask_number('Density (kg/m^3)', 1.225);
                V = ask_number('Speed (m/s)');
                L = ask_number('Characteristic length (m)');
                mu = ask_number('Dynamic viscosity (Pa s)', 1.81e-5);
                fprintf('\nRe = %.3e\n', reynolds_number(rho, V, L, mu));
        end
    catch err
        fprintf('\nCouldn''t calculate that: %s\n', err.message);
    end
    wait_for_key();
end
end
