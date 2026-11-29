function flight_mechanics_menu()
% FLIGHT_MECHANICS_MENU  Climbing, accelerating and turning.

while true
    clc;
    fprintf('=== Flight Mechanics ===\n');
    fprintf('1. Climb rate\n');
    fprintf('2. Acceleration (F = m a)\n');
    fprintf('3. Load factor\n');
    fprintf('4. Turn radius\n');
    fprintf('5. Back to main menu\n');

    choice = ask_choice(5);
    if choice == 5
        return;
    end

    try
        switch choice
            case 1
                V = ask_number('True airspeed (m/s)');
                gamma_deg = ask_number('Flight path angle (degrees)');
                fprintf('\nClimb rate = %.3f m/s\n', climb_rate(V, gamma_deg));

            case 2
                F = ask_number('Net force (N)');
                m = ask_number('Mass (kg)');
                fprintf('\nAcceleration = %.3f m/s^2\n', equation_of_motion(F, m));

            case 3
                L = ask_number('Lift (N)');
                W = ask_number('Weight (N)');
                fprintf('\nLoad factor = %.3f\n', load_factor(L, W));

            case 4
                C = constants();
                V = ask_number('Airspeed (m/s)');
                g = ask_number('Gravity (m/s^2)', C.g0);
                bank = ask_number('Bank angle (degrees)');
                fprintf('\nTurn radius = %.1f m\n', turn_radius(V, g, bank));
        end
    catch err
        fprintf('\nCouldn''t calculate that: %s\n', err.message);
    end
    wait_for_key();
end
end
