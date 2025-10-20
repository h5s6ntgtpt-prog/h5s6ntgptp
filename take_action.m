function [next_state, reward, done] = take_action(state, action)
    % 处理状态更新，奖励计算
    % 状态：包括车流量、EV位置、信号周期等
    traffic_density = state(1);  % 当前车流密度
    ev_position = state(2);  % EV的位置
    signal_state = state(3);  % 当前信号状态（例如：绿灯）
    ev_arrival_time = state(4);  % EV的预计到达时间
    
    % 根据动作选择信号状态：1 = 绿灯，2 = 黄灯，3 = 红灯
    if action == 1  % 绿灯
        signal_state = 1;
    elseif action == 2  % 黄灯
        signal_state = 2;
    else  % 红灯
        signal_state = 3;
    end
    
    % 奖励函数
    reward = 0;
    if ev_position < ev_arrival_time  % 应急车辆及时通过
        reward = reward + 10;  % 给高奖励
    end
    reward = reward - traffic_density * 0.1;  % 高车流量时惩罚

    % 增加信号切换频繁的惩罚
    if signal_state == 2  % 如果切换信号过于频繁
        reward = reward - 2;  % 惩罚
    end
    
    % 更新状态
    next_state = [traffic_density, ev_position + 1, signal_state, ev_arrival_time];
    done = false;  % 假设没有终止条件
end

function batch = sample_batch(replay_memory, batch_size)
    idx = randi([1, numel(replay_memory)], [batch_size, 1]);
    batch = replay_memory(idx);
end
