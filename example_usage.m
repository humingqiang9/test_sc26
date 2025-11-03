% Example usage of the linear solver function
% Define a system of linear equations:
% 2x + 3y = 7
% 4x - y = 1
% This corresponds to:
% A = [2, 3; 4, -1]
% b = [7; 1]

% Define coefficient matrix A
A = [2, 3; 4, -1];

% Define right-hand side vector b
b = [7; 1];

% Solve the system
x = solveLinearSystem(A, b);

% Verify the solution
fprintf('Verification: A*x should equal b\n');
result = A * x;
disp(result);
fprintf('Original b vector:\n');
disp(b);