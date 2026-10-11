# ROS 2 Humble + Gazebo + TurtleBot3 with a desktop you open in your web browser.
# Works on Windows/macOS/Linux with Docker Desktop — no Ubuntu install needed.
FROM tiryoh/ros2-desktop-vnc:humble

ENV DEBIAN_FRONTEND=noninteractive
RUN apt-get update && apt-get install -y --no-install-recommends \
        ros-humble-gazebo-ros-pkgs \
        ros-humble-turtlebot3-gazebo \
        ros-humble-turtlebot3-description \
        python3-numpy \
        python3-scipy \
        python3-matplotlib \
        python3-colcon-common-extensions \
    && rm -rf /var/lib/apt/lists/*

# Build the workspace
COPY src /opt/tb3_ws/src
RUN bash -c "source /opt/ros/humble/setup.bash && cd /opt/tb3_ws && colcon build --symlink-install" \
    && chmod -R a+rwX /opt/tb3_ws

# Every terminal opened in the browser desktop is ready to use
RUN printf '%s\n' \
        'source /opt/ros/humble/setup.bash' \
        'source /opt/tb3_ws/install/setup.bash' \
        'export TURTLEBOT3_MODEL=burger' \
        >> /etc/bash.bashrc

COPY docker/run_demo.sh /usr/local/bin/run_demo
RUN chmod +x /usr/local/bin/run_demo
