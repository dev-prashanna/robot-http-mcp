# Robot HTTP MCP

Standalone Codex MCP and Python client for the ESP32 web server in `firmware/robot.main.cpp`. The firmware exposes motor direction routes, PWM settings, and LDR/MPU6050 readings over HTTP.

## Firmware setup

1. Open `firmware/robot.main.cpp` in Arduino IDE with the ESP32 board package and MPU6050 library installed.
2. Copy `firmware/secrets.example.h` to `firmware/secrets.h` and enter your Wi-Fi credentials. Keep `secrets.h` local; it is ignored by Git.
3. Compile and upload the firmware. Open Serial Monitor at 115200 baud to find the ESP32 IP address.

## Python / Codex setup

Create the environment with `python3 -m venv .venv`, install dependencies with `.venv/bin/pip install -r requirements.txt`, then add the server to Codex using `config/codex-mcp.toml`. Replace `/path/to/robot-http-mcp` with the clone path and `ROBOT_IP` with the board address.

Tools: `read_sensors`, `watch_sensors`, `set_pwm`, `move`, `stop`, and `get_status`. The MCP maps logical `forward` to `/backward` and logical `backward` to `/forward` to match the installed chassis wiring. Left and right keep their web routes. A timed move requests STOP after its interval.

## Sensor data

`/getSensorData` returns `ldrValue`, `pitch`, `roll`, and `yaw`. The firmware refreshes these about every 800 ms. Yaw is integrated gyro data and drifts; it is not a compass heading.

## Hardware limitations

This original firmware has no onboard motor watchdog, no obstacle sensor interlock, and no motor state endpoint. Timed MCP moves depend on the host sending STOP over Wi-Fi. Keep movement tests supervised and short. HTTP acknowledgements confirm server replies, not wheel movement or braking.
