% 参数初始化
L = 1000;  % 路段长度（单位：米）
rho_max = 200;  % 最大车密度（单位：辆/公里）
v_max = 60;  % 最大车速（单位：公里/小时）
time_step = 1;  % 时间步长（单位：秒）
dt = time_step / 3600;  % 转换为小时单位
time_horizon = 100;  % 仿真时间（单位：小时）
num_cells = 100;  % 路段被分割成100个小单元格

% 初始化车密度（单位：辆/公里）
rho = zeros(num_cells, 1);  % 每个小单元格的初始车密度
rho(1:10) = 100;  % 假设前几个单元格车流量较大，初始密度为100辆/公里

% 仿真
time = 0:dt:time_horizon;  % 时间向量
flow = zeros(num_cells, numel(time));  % 车流量矩阵
density = zeros(num_cells, numel(time));  % 车密度矩阵

for t = 1:numel(time)
    % 计算每个单元格的车速（车速与车密度的非线性关系，假设一个简化函数）
    v = v_max * (1 - (rho / rho_max));  % 车速与密度成反比

    % 计算车流量（流量是车速与车密度的乘积）
    q = min(rho, rho_max) .* v;  % 车流量

    % 更新车密度
    for i = 2:num_cells
        rho(i) = rho(i) + (q(i-1) - q(i)) * dt / L;
    end

    % 存储当前时刻的车密度和车流量
    density(:, t) = rho;
    flow(:, t) = q;
end

% 绘制结果
figure;
subplot(2, 1, 1);
plot(time, density);
title('Traffic Density over Time');
xlabel('Time (hours)');
ylabel('Density (vehicles/km)');

subplot(2, 1, 2);
plot(time, flow);
title('Traffic Flow over Time');
xlabel('Time (hours)');
ylabel('Flow (vehicles/hour)');
