function gas_dynamics_menu()
% GAS_DYNAMICS_MENU  Isentropic flow relations: going between static and
% total (stagnation) conditions with the Mach number.

while true
    clc;
    fprintf('=== Gas Dynamics ===\n');
    fprintf('1. Pressure ratio P0/P\n');
    fprintf('2. Temperature ratio T0/T\n');
    fprintf('3. Stagnation pressure from static pressure\n');
    fprintf('4. Stagnation temperature from static temperature\n');
    fprintf('5. Static pressure from stagnation pressure\n');
    fprintf('6. Static temperature from stagnation temperature\n');
    fprintf('7. Back to main menu\n');

    choice = ask_choice(7);
    if choice == 7
        return;
    end

    C = constants();
    try
        M = ask_number('Mach number');
        gamma = ask_number('Gamma (Cp/Cv)', C.gamma_air);
        switch choice
            case 1
                fprintf('\nP0/P = %.4f\n', isentropic_pressure_ratio(M, gamma));
            case 2
                fprintf('\nT0/T = %.4f\n', isentropic_temperature_ratio(M, gamma));
            case 3
                P = ask_number('Static pressure (Pa)');
                fprintf('\nStagnation pressure = %.1f Pa\n', stagnation_pressure(P, M, gamma));
            case 4
                T = ask_number('Static temperature (K)');
                fprintf('\nStagnation temperature = %.2f K\n', stagnation_temperature(T, M, gamma));
            case 5
                P0 = ask_number('Stagnation pressure (Pa)');
                fprintf('\nStatic pressure = %.1f Pa\n', static_pressure(P0, M, gamma));
            case 6
                T0 = ask_number('Stagnation temperature (K)');
                fprintf('\nStatic temperature = %.2f K\n', static_temperature(T0, M, gamma));
        end
    catch err
        fprintf('\nCouldn''t calculate that: %s\n', err.message);
    end
    wait_for_key();
end
end
