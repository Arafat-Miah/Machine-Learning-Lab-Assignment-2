function [gw, w, g_history, w_history] = gradientDescentAD(g, w0, alpha, max_iter)
% ------------------------------------------------------------
% Task 5: Gradient Descent with Automatic Differentiation
% Course: 521289S Machine Learning (Spring 2026)
% Platform: MathWorks MATLAB Grader
%
% Description:
% This function implements Gradient Descent where the gradient
% of the objective function is computed automatically using
% MATLAB Automatic Differentiation (AD).
%
% The algorithm follows the same update logic and history
% tracking as Task 3 (Gradient Descent), but does not require
% an explicit gradient function.
%
% Author: Arafat Miah
% ------------------------------------------------------------

    % Convert initial point to dlarray (row vector)
    w = dlarray(w0);

    % Compute initial function value
    gw = g(w);

    % Initialize history (store initial values)
    w_history = extractdata(w);
    g_history = extractdata(gw);

    % Gradient Descent iterations
    for k = 1:max_iter

        % Compute function value and gradient via AD
        [gw, gradw] = dlfeval(@wrapper, w);

        % Gradient descent update
        w = w - alpha * gradw;

        % Store history
        w_history = [w_history; extractdata(w)];
        g_history = [g_history; extractdata(gw)];
    end

    % Convert final outputs to double
    w  = extractdata(w);
    gw = extractdata(gw);

    % --------------------------------------------------------
    % Nested wrapper function for AD
    % --------------------------------------------------------
    function [fval, gradval] = wrapper(x)
        fval = g(x);
        gradval = dlgradient(fval, x);
    end

end
