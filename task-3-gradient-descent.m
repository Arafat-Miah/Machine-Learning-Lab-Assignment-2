% ------------------------------------------------------------
% Task 3: Gradient Descent Optimization
% Course: 521289S Machine Learning – Online Labs (Spring 2026)
% Platform: MATLAB Grader
%
% Description:
% This function implements the Gradient Descent (GD) algorithm
% with a fixed step size to minimize a given cost function.
% The algorithm iteratively updates the parameters using the
% gradient of the function and records both the cost history
% and parameter trajectory.
%
% The implementation is fully vectorized and supports problems
% of arbitrary dimensionality.
%
% Author: Arafat Miah
% ------------------------------------------------------------

function [gw, w, g_history, w_history] = gradientDescent(g, g_grad, w0, alpha, max_iter)

    % Initialize current point and cost
    w  = w0;        % Current parameter vector (row vector)
    gw = g(w);      % Cost at current point

    % Initialize history storage
    g_history = gw;
    w_history = w;

    % Gradient Descent loop
    for k = 1:max_iter

        % Compute gradient at current point
        grad = g_grad(w);

        % Update parameters using fixed step size
        w = w - alpha * grad;

        % Evaluate cost at new point
        gw = g(w);

        % Store history
        g_history = [g_history; gw];
        w_history = [w_history; w];

    end

end
