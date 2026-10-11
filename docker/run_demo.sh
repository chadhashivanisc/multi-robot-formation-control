#!/usr/bin/env bash
# Start the 3-robot formation simulation (Gazebo opens on the desktop).
source /opt/ros/humble/setup.bash
source /opt/tb3_ws/install/setup.bash
export TURTLEBOT3_MODEL=burger
ros2 launch formation_control formation_sim.launch.py
