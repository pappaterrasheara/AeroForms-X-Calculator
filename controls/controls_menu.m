function controls_menu()
% CONTROLS_MENU  Rotational dynamics, a PID step and a stability check.

while true
    clc;
    fprintf('=== Controls ===\n');
    fprintf('1. Net moment (sum M = I * alpha)\n');
    fprintf('2. One PID controller step\n');
    fprintf('3. Static stability check (Cm_alpha, Cn_beta)\n');
    fprintf('4. Back to main menu\n');

    choice = ask_choice(4);
    if choice == 4
        return;
    end

    try
        switch choice
            case 1
                I = ask_number('Moment of inertia (kg m^2)');
                alpha = ask_number('Angular acceleration (rad/s^2)');
                fprintf('\nNet moment = %.3f N m\n', moment_equation(I, alpha));

            case 2
                Kp = ask_number('Kp (proportional gain)');
                Ki = ask_number('Ki (integral gain)');
                Kd = ask_number('Kd (derivative gain)');
                e = ask_number('Error now');
                e_prev = ask_number('Error at the previous step');
                integral_e = ask_number('Integral of the error so far', 0);
                dt = ask_number('Time step (s)');
                [u, integral_new] = pid_controller(Kp, Ki, Kd, e, e_prev, integral_e, dt);
                fprintf('\nControl output u = %.4f\n', u);
                fprintf('Updated error integral = %.4f (use this next step)\n', integral_new);

            case 3
                Cm_alpha = ask_number('Cm_alpha (1/rad)');
                Cn_beta = ask_number('Cn_beta (1/rad)');
                [pitchStable, yawStable] = stability_check(Cm_alpha, Cn_beta);
                words = {'unstable', 'stable'};
                fprintf('\nPitch: %s (needs Cm_alpha < 0)\n', words{pitchStable + 1});
                fprintf('Yaw:   %s (needs Cn_beta > 0)\n', words{yawStable + 1});
        end
    catch err
        fprintf('\nCouldn''t calculate that: %s\n', err.message);
    end
    wait_for_key();
end
end
