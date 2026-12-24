# NeuroPlay — Adaptive Interactive Learning Game

NeuroPlay is an interactive reaction-time game developed using MATLAB and Arduino as part of my first-year Software Engineering studies at York University.

The system combines software programming, hardware integration and real-time sensor processing to create an interactive experience that automatically adapts to the player's performance.

## Key features

- Interactive graphical user interface.
- Randomized light and sound challenges.
- Three adaptive difficulty levels across 15 rounds.
- Real-time scoring and reaction-time measurement.
- LED and buzzer feedback.
- Automated performance analysis and data storage.
- Three performance visualization graphs.

## Technologies used

- MATLAB
- Arduino Nano 3
- Grove sensors and actuators
- MATLAB Support Package for Arduino Hardware

## Hardware configuration

| Component | Arduino pin |
|---|---|
| Light sensor | A6 |
| Sound sensor | A2 |
| Push button | D6 |
| LED | D4 |
| Buzzer | D5 |

## Adaptive difficulty

| Level | Response time limit |
|---|---:|
| Easy | 5 seconds |
| Medium | 3 seconds |
| Hard | 2 seconds |

Player performance is evaluated after every five rounds to determine whether difficulty should increase, decrease or remain unchanged.

## Getting started

1. Download all four MATLAB source files.
2. Install the MATLAB Support Package for Arduino Hardware.
3. Connect the Arduino and sensors.
4. Update the serial port in `NeuroPlay.m` to match your device.
5. Run `NeuroPlay.m` and press the physical button to begin.

## Limitations

Sensor accuracy depends on surrounding light and noise levels. Sensor thresholds may require recalibration in different environments.

## Skills demonstrated

- Procedural programming
- Modular software development
- Hardware-software integration
- Algorithm design
- Debugging and testing
- Data analysis and visualization

## Author

**Ashil Domun**

Software Engineering Student — York University

[LinkedIn](https://www.linkedin.com/in/ashildomun/)

Individual academic project developed as part of my first-year Software Engineering studies at York University.
