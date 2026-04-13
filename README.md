# EV3 Line Follower

A line-following robot built with LEGO Mindstorms EV3, programmed in MATLAB. This was the elective experiment (*Wahlversuch*) for the introductory robotics course at RWTH Aachen University.

## What it does

The robot follows a black line on a white surface using two color sensors. It detects obstacles via an ultrasonic sensor and plays audio feedback when objects are nearby. When the robot reaches a red marker, it signals completion.

## Hardware Setup

| Component       | Port   |
|-----------------|--------|
| Left Motor      | A      |
| Right Motor     | B      |
| Servo Motor     | D      |
| Ultrasonic      | 1      |
| Color (right)   | 3      |
| Color (left)    | 4      |

## How it works

The main control loop in `linefollowing.m` reads both color sensors and the ultrasonic sensor continuously:

- **Both sensors on black** — drive straight (`synchedstartforward`)
- **Right on white, left on black** — turn right (`turnRight`)
- **Left on white, right on black** — turn left (`turnLeft`)
- **Both on white** — recovery mode (`backtest`): the robot checks for the red finish marker, attempts to re-align with the line, or reverses
- **Obstacle detected** — plays a warning tone (`soundobject`)

## Files

| File | Description |
|------|-------------|
| `linefollowing.m` | Main line-following control loop |
| `backtest.m` | Recovery logic when the robot loses the line |
| `synchedstartforward.m` | Synchronized forward driving |
| `synchedstartbackward.m` | Synchronized backward driving |
| `turnLeft.m` | Left turn (right motor only) |
| `turnRight.m` | Right turn (left motor only) |
| `soundobject.m` | Obstacle warning tone |
| `soundfinish.m` | Task completion tone |
| `morse.m` | Morse code audio encoder for SOS signals |
| `trytime.m` | Timer utility for calibrating movement durations |

## Requirements

- MATLAB with the [LEGO Mindstorms EV3 support package](https://www.mathworks.com/hardware-support/lego-mindstorms-ev3-matlab.html)
- LEGO Mindstorms EV3 brick connected via USB

## Usage

1. Connect the EV3 brick via USB
2. Run `linefollowing` in MATLAB
3. Place the robot on a black line on a white surface
