% ------------------------------------------------------------
% Task 2: Coordinate Search Optimization
% Course: 521289S Machine Learning (Spring 2026)
% Platform: MathWorks MATLAB Grader
% Status: All tests passed
%
% Description:
% This function implements a coordinate search optimization
% algorithm using fixed unit step sizes. At each iteration,
% the algorithm evaluates the objective function in all
% coordinate directions (+ and -) simultaneously and selects
% the direction that yields the lowest function value.
%
% The implementation is fully vectorized and supports
% arbitrary dimensionality of the input variable.
%
% Outputs include:
%  - g_min: final function value
%  - w_min: final location of the minimum
%  - g_history: cost values across iterations
%  - w_history: visited points during optimization
%
% Author: Arafat Miah
% ------------------------------------------------------------

function [g_min, w_min, g_history, w_history] = coordinateSearch(g, w0, max_iter)

    % Dimension of the problem
    N = numel(w0);

    % Standard basis directions (+ and -)
    B = [eye(N); -eye(N)];

    % Initialize minimum point and value
    w_min = w0;
    g_min = g(w_min);

    % Initialize history (if requested)
    if nargout > 2
        w_history = w_min;
        g_history = g_min;
    end

    % Perform coordinate descent
    for i = 1:max_iter

        % Generate candidate points in all directions
        w_candidates = w_min + B;

        % Evaluate function at all candidate points
        g_candidates = g(w_candidates);

        % Find best direction
        [g_min, best_ind] = min(g_candidates);

        % Update minimum location
        w_min = w_candidates(best_ind, :);

        % Store history if requested
        if nargout > 2
            g_history = [g_history; g_min];
            w_history = [w_history; w_min];
        end
    end
end
