# Multi-Robot Formation Control with Collision Avoidance and Coverage

Three TurtleBot3 robots in Gazebo drive as a team. A leader visits 5 waypoints on its own while two followers hold a triangle formation behind it. All three avoid walls, pillars and each other with Control Barrier Functions (CBF), and share information through distributed consensus.

Built with **ROS 2 Humble**, **Gazebo** and **Python**.

## Demo

<!-- Drag your demo video (.mp4) into this spot while editing the README on GitHub. -->

## Features

| Feature | How it works |
| --- | --- |
| Collision avoidance | CBF constraints solved as a quadratic program (SciPy) every 0.1 s |
| Obstacle detection | 2D LiDAR scans from each robot |
| Formation control | Followers track triangle slots relative to the leader's heading |
| Navigation | Leader follows waypoints with tangent-based obstacle avoidance |
| Distributed consensus | Each robot estimates average, min and max inter-robot distance from its neighbours |
| Topology control | Keeps the communication graph connected (optional node) |
| Voronoi coverage | Splits the area between robots (optional node) |

## Results

The recorded run in [`dynamic_minmax_demo/`](dynamic_minmax_demo) (102 s) shows each robot's consensus estimate of the closest and farthest robot pair. The estimated closest-pair distance never dropped below **0.35 m**, above the followers' 0.30 m safety distance.

![Min/max consensus over the recorded run](docs/consensus_minmax.png)

## Run it on Windows or macOS (no Ubuntu needed)

The simulation runs inside Docker and shows up in your web browser.

1. Install [Docker Desktop](https://www.docker.com/products/docker-desktop/) and start it.
2. Download this repository (**Code → Download ZIP**) and unzip it.
3. **Windows:** double-click `start_windows.bat`.
   **macOS/Linux:** run in a terminal inside the folder:
   ```
   docker build -t multi-robot-formation .
   docker run --rm -it -p 6080:80 --shm-size=1g multi-robot-formation
   ```
   The first build downloads ROS 2 and Gazebo and takes 10–20 minutes. Later starts take seconds.
4. Open **http://localhost:6080** in your browser and click **Connect**. A Linux desktop appears.
5. On that desktop, open a terminal and type:
   ```
   run_demo
   ```
   Gazebo opens. The robots spawn after about 6 s and start moving after about 12 s.

## Run it natively (Ubuntu 22.04 + ROS 2 Humble)

```
sudo apt install ros-humble-gazebo-ros-pkgs ros-humble-turtlebot3-gazebo python3-scipy
mkdir -p ~/tb3_ws && cd ~/tb3_ws
git clone <this-repo-url> src_repo && cp -r src_repo/src .
colcon build && source install/setup.bash
export TURTLEBOT3_MODEL=burger
ros2 launch formation_control formation_sim.launch.py
```

## Project structure

```
src/formation_control/
├── formation_control/scripts/
│   ├── leader_explorer.py       # leader: waypoints + CBF avoidance
│   ├── follower_formation.py    # followers: triangle formation + CBF
│   ├── consensus_node.py        # distributed average/min/max consensus
│   ├── minmax_consensus_node.py # min/max consensus variant
│   ├── topology_node.py         # connectivity maintenance
│   ├── voronoi_coverage.py      # area coverage
│   └── ...                      # tests and plotting tools
├── launch/formation_sim.launch.py
└── worlds/formation_world.sdf   # walls and 5 pillars
```

## Author

Shivani Chadha · MSc ICT (Robotics and Autonomous Systems), University of Turku
