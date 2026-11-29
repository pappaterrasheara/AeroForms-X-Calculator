function structures_menu()
% STRUCTURES_MENU  Stress, strain and a cantilever beam.

while true
    clc;
    fprintf('=== Structures & Materials ===\n');
    fprintf('1. Cantilever beam tip deflection\n');
    fprintf('2. Stress (sigma = F / A)\n');
    fprintf('3. Strain (epsilon = dL / L)\n');
    fprintf('4. Stress from Hooke''s law (sigma = E * epsilon)\n');
    fprintf('5. Back to main menu\n');

    choice = ask_choice(5);
    if choice == 5
        return;
    end

    try
        switch choice
            case 1
                F = ask_number('Load at the tip (N)');
                L = ask_number('Beam length (m)');
                E = ask_number('Young''s modulus (Pa)');
                I = ask_number('Area moment of inertia (m^4)');
                fprintf('\nTip deflection = %.6f m\n', beam_deflection(F, L, E, I));

            case 2
                F = ask_number('Force (N)');
                A = ask_number('Cross-sectional area (m^2)');
                fprintf('\nStress = %.3f Pa\n', stress(F, A));

            case 3
                dL = ask_number('Change in length (m)');
                L = ask_number('Original length (m)');
                fprintf('\nStrain = %.6f\n', strain(dL, L));

            case 4
                E = ask_number('Young''s modulus (Pa)');
                epsilon = ask_number('Strain');
                fprintf('\nStress = %.3f Pa\n', hookes_law(E, epsilon));
        end
    catch err
        fprintf('\nCouldn''t calculate that: %s\n', err.message);
    end
    wait_for_key();
end
end
