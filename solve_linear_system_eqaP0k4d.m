function x = solve_linear_system(A, b)
% SOLVE_LINEAR_SYSTEM 求解线性方程组 Ax = b
%
% 输入:
%   A - n×n 系数矩阵
%   b - n×1 常数向量
%
% 输出:
%   x - n×1 解向量
%
% 示例:
%   A = [3, 2; 1, 4];
%   b = [7; 8];
%   x = solve_linear_system(A, b);

    % 检查输入有效性
    if nargin ~= 2
        error('需要两个输入参数：系数矩阵 A 和常数向量 b');
    end
    
    [m, n] = size(A);
    
    if m ~= n
        error('系数矩阵 A 必须是方阵');
    end
    
    if length(b) ~= n
        error('常数向量 b 的维度必须与矩阵 A 匹配');
    end
    
    % 检查矩阵是否奇异
    if abs(det(A)) < eps
        warning('矩阵接近奇异，可能没有唯一解');
    end
    
    % 使用 MATLAB 内置的反斜杠运算符求解
    x = A \ b;

end
