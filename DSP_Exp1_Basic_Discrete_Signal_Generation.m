clc;
clear all;
close all;

n_max = 50;
n = -n_max:1:n_max;
length_n = length(n);
v_n = zeros(1,length_n);

type_of_signal = 8;   % CHANGE THIS

a     = 0.8;
a1    = 0.5;
a2    = 0.9;
a_neg = -0.8;
fm    = 0.05;

for ii = 1:length_n

    % Unit Impulse
    if type_of_signal == 1
        if n(ii) == 0
            v_n(ii) = 1;
        else
            v_n(ii) = 0;
        end
        ttl = 'Unit Impulse Signal';
        ylb = '\delta(n)';

    % Unit Step
    elseif type_of_signal == 2
        if n(ii) >= 0
            v_n(ii) = 1;
        else
            v_n(ii) = 0;
        end
        ttl = 'Unit Step Signal';
        ylb = 'u(n)';

    % Unit Ramp
    elseif type_of_signal == 3
        if n(ii) >= 0
            v_n(ii) = n(ii);
        else
            v_n(ii) = 0;
        end
        ttl = 'Unit Ramp Signal';
        ylb = 'r(n)';

    % Signum
    elseif type_of_signal == 4
        if n(ii) > 0
            v_n(ii) = 1;
        elseif n(ii) == 0
            v_n(ii) = 0;
        else
            v_n(ii) = -1;
        end
        ttl = 'Signum Signal';
        ylb = 'sgn(n)';

    % Right-Sided Exponential
    elseif type_of_signal == 5
        if n(ii) >= 0
            v_n(ii) = a^n(ii);
        else
            v_n(ii) = 0;
        end
        ttl = 'Right-Sided Exponential Signal';
        ylb = 'a^n u(n)';

    % Left-Sided Exponential (Mirror of Right-Sided)
    elseif type_of_signal == 6
        if n(ii) <= 0
            v_n(ii) = a^(-n(ii));
        else
            v_n(ii) = 0;
        end
        ttl = 'Left-Sided Exponential (Time-Reversed)';
        ylb = 'a^{-n} u(-n)';

    % Increasing Exponential
    elseif type_of_signal == 7
        if n(ii) >= 0
            v_n(ii) = exp(0.1*n(ii));
        else
            v_n(ii) = 0;
        end
        ttl = 'Exponentially Increasing Signal';
        ylb = 'e^{an}u(n)';

    % Two-Sided Exponential
    elseif type_of_signal == 8
        if n(ii) >= 0
            v_n(ii) = a^n(ii);
        else
            v_n(ii) = a^(-n(ii));
        end
        ttl = 'Two-Sided Exponential Signal';
        ylb = 'a^{|n|}';
   
    % Exponential with a < 0
    elseif type_of_signal == 9
        v_n(ii) = a_neg^n(ii);
        ttl = 'Exponential Signal (a < 0)';
        ylb = '(-a)^n';
    
    % Sine Signal
    elseif type_of_signal == 10
        v_n(ii) = sin(2*pi*fm*n(ii));
        ttl = 'Discrete-Time Sine Signal';
        ylb = 'sin(2\pi f n)';

    % Cosine Signal
    elseif type_of_signal == 11
        v_n(ii) = cos(2*pi*fm*n(ii));
        ttl = 'Discrete-Time Cosine Signal';
        ylb = 'cos(2\pi f n)';

    % Sinc Signal
    elseif type_of_signal == 12
        if n(ii) == 0
            v_n(ii) = 1;
        else
            v_n(ii) = sin(pi*n(ii))/(pi*n(ii));S
        end
        ttl = 'Sinc Signal';
        ylb = 'sinc(n)';
    end

end

% ----------- Single Plot ------------
stem(n, v_n, 'filled');
grid on;
xlabel('n','FontSize',12);
ylabel(ylb,'FontSize',12);
title(ttl,'FontSize',12);