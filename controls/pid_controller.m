function [u, integral_e] = pid_controller(Kp, Ki, Kd, e, e_prev, integral_e, dt)
% PID_CONTROLLER  One step of a discrete PID controller.
%   u = Kp*e + Ki*(integral of e) + Kd*(de/dt)
%
%   e           error now
%   e_prev      error at the previous step
%   integral_e  integral of the error up to the previous step
%   dt          time between steps (s)
%
% Returns the control output u and the updated integral, so you can
% feed it back in on the next step if you run this in a loop.

if dt <= 0
    error('Time step has to be greater than zero.');
end

integral_e = integral_e + e * dt;      % add this step to the running integral
derivative = (e - e_prev) / dt;        % simple backward difference

u = Kp * e + Ki * integral_e + Kd * derivative;
end
