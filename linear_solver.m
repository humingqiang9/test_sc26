function x = solveLinearSystem(A, b)
% SOLVELINEARSYSTEM Solves a linear system of equations Ax = b
% Inputs:
%   A - coefficient matrix (n x n)
%   b - right-hand side vector (n x 1)
% Output:
%   x - solution vector (n x 1)

% Check if A is square
[rows, cols] = size(A);
if rows ~= cols
    error('Matrix A must be square');
end

% Check if dimensions match
if length(b) ~= rows
    error('Dimensions of A and b do not match');
end

% Check if the system has a unique solution
if det(A) == 0
    warning('Matrix A is singular. System may have no solution or infinitely many solutions.');
    x = A \ b;  % Use backslash operator which handles singular systems
else
    % Solve the system using MATLAB's backslash operator
    x = A \ b;
end

% Display results
fprintf('System: Ax = b\n');
fprintf('Solution: x = \n');
disp(x);

end