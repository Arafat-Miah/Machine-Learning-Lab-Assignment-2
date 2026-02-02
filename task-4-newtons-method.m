% ------------------------------------------------------------
% Task 4: Regularized Newton's Method
% Course: 521289S Machine Learning (Spring 2026)
% Platform: MATLAB Grader
%
% Description:
% This function implements the regularized Newton’s method for
% minimizing a scalar-valued cost function. The method uses both
% first-order (gradient) and second-order (Hessian) information.
%
% A small regularization parameter is added to the Hessian to
% ensure numerical stability. The function records the history
% of parameter updates and cost values across iterations.
%
% Status: All MATLAB Grader tests passed
%
% Author: Arafat Miah
% ------------------------------------------------------------

function [gw, w, g_history, w_history] = newtonsMethod( g, g_grad, g_hessian, w0, max_iter, epsilon )

    % Initialize current point
    w = w0;
    gw = g(w);

    % Initialize history containers
    w_history = w;
    g_history = gw;

    % Newton iterations
    for k = 1:max_iter

        % Compute gradient and Hessian
        grad = g_grad(w);
        hess = g_hessian(w);

        % Regularized Newton update
        step = grad ./ (hess + epsilon);
        w = w - step;

        % Evaluate cost
        gw = g(w);

        % Store history
        w_history = [w_history; w];
        g_history = [g_history; gw];

    end
end
