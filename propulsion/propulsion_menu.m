function propulsion_menu()
% PROPULSION_MENU  Thrust, Isp and the rocket equation.

while true
    clc;
    fprintf('=== Propulsion ===\n');
    fprintf('1. Thrust\n');
    fprintf('2. Burn time\n');
    fprintf('3. Exhaust velocity from Isp\n');
    fprintf('4. Mass flow rate\n');
    fprintf('5. Isp from exhaust velocity\n');
    fprintf('6. Delta-v (rocket equation)\n');
    fprintf('7. Back to main menu\n');

    choice = ask_choice(7);
    if choice == 7
        return;
    end

    C = constants();
    try
        switch choice
            case 1
                m_dot = ask_number('Mass flow rate (kg/s)');
                v_e = ask_number('Exhaust velocity (m/s)');
                P_e = ask_number('Exit pressure (Pa)');
                P_a = ask_number('Ambient pressure (Pa)', C.P0);
                A_e = ask_number('Exit area (m^2)');
                fprintf('\nThrust = %.1f N\n', thrust(m_dot, v_e, P_e, P_a, A_e));

            case 2
                m0 = ask_number('Starting mass (kg)');
                mf = ask_number('Final mass (kg)');
                m_dot = ask_number('Mass flow rate (kg/s)');
                fprintf('\nBurn time = %.2f s\n', burn_time(m0, mf, m_dot));

            case 3
                Isp = ask_number('Specific impulse (s)');
                g0 = ask_number('Standard gravity (m/s^2)', C.g0);
                fprintf('\nExhaust velocity = %.1f m/s\n', exhaust_velocity(Isp, g0));

            case 4
                F = ask_number('Thrust (N)');
                v_e = ask_number('Effective exhaust velocity (m/s)');
                fprintf('\nMass flow rate = %.4f kg/s\n', mass_flow_rate(F, v_e));

            case 5
                v_e = ask_number('Effective exhaust velocity (m/s)');
                g0 = ask_number('Standard gravity (m/s^2)', C.g0);
                fprintf('\nIsp = %.1f s\n', specific_impulse(v_e, g0));

            case 6
                v_e = ask_number('Effective exhaust velocity (m/s)');
                m0 = ask_number('Starting mass (kg)');
                mf = ask_number('Final mass (kg)');
                fprintf('\nDelta-v = %.1f m/s\n', rocket_equation(v_e, m0, mf));
        end
    catch err
        fprintf('\nCouldn''t calculate that: %s\n', err.message);
    end
    wait_for_key();
end
end
