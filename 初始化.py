import traci
import numpy as np

# 初始化SUMO仿真
def start_sumo_simulation():
    # 输入SUMO配置文件
    sumo_cmd = ["sumo", "-c", "your_sumo_config_file.sumocfg"]
    traci.start(sumo_cmd)
    
def run_sumo_step():
    traci.simulationStep()  # 执行每一时间步长的仿真
    
    # 获取交通信号灯状态
    signal_state = traci.trafficlight.getRedYellowGreenState("your_traffic_light_id")
    
    # 获取应急车辆（EV）的位置与速度
    ev_position = traci.vehicle.getPosition("your_ev_id")
    ev_speed = traci.vehicle.getSpeed("your_ev_id")
    
    return signal_state, ev_position, ev_speed

def close_sumo_simulation():
    traci.close()  # 关闭仿真

# 启动仿真
start_sumo_simulation()

# 运行仿真步骤
for step in range(100000): 
    signal_state, ev_position, ev_speed = run_sumo_step()
    print(f"Step {step}: EV Position: {ev_position}, EV Speed: {ev_speed}, Signal State: {signal_state}")

close_sumo_simulation()
