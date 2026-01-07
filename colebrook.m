%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% File: colebrook.m
%
% Description: Solve for friction factor using the Colebrook equation
%
% Record of Revisions (Date | Programmer | Change):
%  11/08/2023 | Rhys DeLoach | Original program
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

function f = colebrook(f0, Re, Dh, k)
    % Initialize
    f  = 0;
    ea = 100;
    
    % Iterative solution until relative error < 5%
    while ea >= 5
        f  = (1 ./ (-2 .* log10((k/Dh)/3.7 + 2.51 ./ (Re .* sqrt(f0))))) .^ 2;
        ea = abs((f - f0) ./ f) * 100;  % Relative error (%)
        f0 = f;                          % Update guess
    end
end