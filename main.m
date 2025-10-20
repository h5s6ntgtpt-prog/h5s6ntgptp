% 训练过程初始化
num_actions = 3;  % 信号灯有三种可能的动作：绿灯、黄灯、红灯
state_dim = 6;    % 状态空间维度（例如：车流量、EV位置、信号周期等）

Q_net = build_dqn_model(state_dim, num_actions);
target_Q_net = build_dqn_model(state_dim, num_actions); % 目标网络
target_Q_net = Q_net;  % 复制Q网络的权重到目标网络

% 设置训练参数
gamma = 0.99;  % 折扣因子
epsilon = 1.0;  % 初始探索率
epsilon_min = 0.1;  % 最小探索率
epsilon_decay = 0.995;  % 探索率衰减
learning_rate = 0.001;  % 学习率
batch_size = 64;  % 批量大小

% 经验回放池
replay_memory_capacity = 10000;   
replay_memory = cell(replay_memory_capacity, 1);  
memory_count = 0;

% 训练循环
for episode = 1:1000
    state = initialize_environment();  % 初始化环境
    total_reward = 0;
    
    while ~is_terminal_state(state)  % 仿真继续，直到达到最大步数或目标完成
        % epsilon-greedy策略
        if rand < epsilon
            action = randi([1, num_actions]);  % 随机选择一个动作（探索）
        else
            q_values = predict(Q_net, state);  % 使用Q网络预测Q值
            [~, action] = max(q_values);  % 选择Q值最大的动作（利用）
        end
        
        % 执行动作，获取新的状态和奖励
        [next_state, reward, done] = take_action(state, action);
        
        % 存储经验
        memory_count = memory_count + 1;
        replay_memory{memory_count} = {state, action, reward, next_state, done};
        
        % 从经验回放池中随机采样
        if memory_count > batch_size
            batch = sample_batch(replay_memory, batch_size);
            
            % 计算Q值目标
            for i = 1:batch_size
                state_batch = batch{i, 1};
                action_batch = batch{i, 2};
                reward_batch = batch{i, 3};
                next_state_batch = batch{i, 4};
                done_batch = batch{i, 5};
                
                q_target = reward_batch + gamma * max(predict(target_Q_net, next_state_batch), [], 2) .* ~done_batch;
                
                % 训练Q网络
                loss = mse(predict(Q_net, state_batch) - q_target);
                gradients = dlgradient(loss, Q_net.Learnables);
                Q_net = adamupdate(Q_net, gradients, learning_rate);
            end
        end
        
        % 更新epsilon
        epsilon = max(epsilon_min, epsilon * epsilon_decay);
        
        state = next_state;  % 转移到下一个状态
        total_reward = total_reward + reward;
    end
    
    disp(['Episode: ', num2str(episode), ' Total Reward: ', num2str(total_reward)]);
end
