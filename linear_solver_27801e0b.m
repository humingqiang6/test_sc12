function [x, info] = solve_linear_system(A, b)
% SOLVE_LINEAR_SYSTEM 求解线性方程组 Ax = b
% 输入:
%   A - 系数矩阵
%   b - 常数向量
% 输出:
%   x - 解向量
%   info - 求解信息结构体
%
% 示例:
%   A = [2, 1; 1, -1];
%   b = [3; 0];
%   [x, info] = solve_linear_system(A, b);

    % 初始化信息结构体
    info = struct();
    
    % 检查输入矩阵的维度是否匹配
    [m, n] = size(A);
    if length(b) ~= m
        error('系数矩阵A的行数必须与常数向量b的长度相同');
    end
    
    % 检查矩阵是否为方阵（对于唯一解的情况）
    if m ~= n
        info.warning = '系数矩阵不是方阵，可能有无穷解或无解';
    end
    
    % 检查矩阵的条件数，判断是否为病态矩阵
    cond_num = cond(A);
    info.condition_number = cond_num;
    
    if cond_num > 1e12
        info.warning = [info.warning, ' 系数矩阵可能为病态矩阵，解可能不稳定'];
    end
    
    % 检查矩阵的秩
    rank_A = rank(A);
    augmented_matrix = [A, b];
    rank_aug = rank(augmented_matrix);
    
    info.rank_A = rank_A;
    info.rank_augmented = rank_aug;
    
    % 根据矩阵的秩判断解的情况
    if rank_A ~= rank_aug
        % 无解情况
        info.solution_status = '无解';
        x = [];
    elseif rank_A < n
        % 无穷解情况
        info.solution_status = '有无穷多解';
        % 求一个特解
        x = A \ b;
    else
        % 唯一解情况
        info.solution_status = '有唯一解';
        
        % 尝试使用左除法求解
        try
            x = A \ b;
        catch ME
            % 如果左除法失败，尝试使用伪逆
            x = pinv(A) * b;
            info.method_used = 'pseudo-inverse';
        end
    end
    
    % 验证解的正确性
    if ~isempty(x)
        residual = A * x - b;
        info.residual_norm = norm(residual);
        
        % 如果残差较小，则认为解是正确的
        if info.residual_norm < 1e-10
            info.solution_verified = true;
        else
            info.solution_verified = false;
            info.warning = [info.warning, ' 解的验证失败，残差较大'];
        end
    end
end