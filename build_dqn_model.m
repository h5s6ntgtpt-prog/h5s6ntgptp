function model = build_dqn_model(state_dim, num_actions)
    layers = [
        % 使用 sequenceInputLayer 来处理一维的状态输入
        sequenceInputLayer(state_dim, 'Name', 'state', 'Normalization', 'none') 
        fullyConnectedLayer(64, 'Name', 'fc1')  % 第一个全连接层
        reluLayer('Name', 'relu1')  % 激活函数
        fullyConnectedLayer(64, 'Name', 'fc2')  % 第二个全连接层
        reluLayer('Name', 'relu2')  % 激活函数
        fullyConnectedLayer(num_actions, 'Name', 'output')  % 输出层
        softmaxLayer('Name', 'softmax')  % 输出类别
    ];

    model = dlnetwork(layers);
end
