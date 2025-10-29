% 测试线性方程组求解函数

% 测试案例1: 唯一解的情况
fprintf('测试案例1: 唯一解\n');
A1 = [2, 1; 1, -1];
b1 = [3; 0];
[x1, info1] = solve_linear_system(A1, b1);
fprintf('方程组:\n');
fprintf('2x1 + x2 = 3\n');
fprintf('x1 - x2 = 0\n');
fprintf('解: x1 = %.4f, x2 = %.4f\n', x1(1), x1(2));
fprintf('解的状态: %s\n', info1.solution_status);
fprintf('条件数: %.4f\n', info1.condition_number);
fprintf('\n');

% 测试案例2: 三阶方程组
fprintf('测试案例2: 三阶方程组\n');
A2 = [1, 2, 3; 4, 5, 6; 7, 8, 10];
b2 = [1; 2; 3];
[x2, info2] = solve_linear_system(A2, b2);
fprintf('解: x = [%.4f, %.4f, %.4f]\n', x2(1), x2(2), x2(3));
fprintf('解的状态: %s\n', info2.solution_status);
fprintf('残差范数: %.2e\n', info2.residual_norm);
fprintf('\n');

% 测试案例3: 病态矩阵
fprintf('测试案例3: 病态矩阵 (Hilbert矩阵)\n');
A3 = hilb(4);
b3 = [1; 1; 1; 1];
[x3, info3] = solve_linear_system(A3, b3);
fprintf('4x4 Hilbert矩阵方程组\n');
fprintf('解的状态: %s\n', info3.solution_status);
fprintf('条件数: %.2e\n', info3.condition_number);
fprintf('残差范数: %.2e\n', info3.residual_norm);
fprintf('\n');

% 测试案例4: 无解的情况
fprintf('测试案例4: 无解的情况\n');
A4 = [1, 1; 2, 2];  % 两行成比例，但右边不匹配
b4 = [1; 3];
[x4, info4] = solve_linear_system(A4, b4);
fprintf('方程组:\n');
fprintf('x1 + x2 = 1\n');
fprintf('2x1 + 2x2 = 3\n');
fprintf('解的状态: %s\n', info4.solution_status);
fprintf('矩阵A的秩: %d\n', info4.rank_A);
fprintf('增广矩阵的秩: %d\n', info4.rank_augmented);
fprintf('\n');

% 测试案例5: 无穷解的情况
fprintf('测试案例5: 无穷解的情况\n');
A5 = [1, 1; 2, 2];  % 两行成比例，右边也匹配
b5 = [1; 2];
[x5, info5] = solve_linear_system(A5, b5);
fprintf('方程组:\n');
fprintf('x1 + x2 = 1\n');
fprintf('2x1 + 2x2 = 2\n');
fprintf('解: x1 = %.4f, x2 = %.4f\n', x5(1), x5(2));
fprintf('解的状态: %s\n', info5.solution_status);
fprintf('矩阵A的秩: %d\n', info5.rank_A);
fprintf('增广矩阵的秩: %d\n', info5.rank_augmented);