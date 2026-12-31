# NeuroPlay — Adaptive Interactive Learning Game

**Project status: Ongoing development.** NeuroPlay began as an academic project, and I intend to keep developing it as my software engineering skills grow. I plan to refine sensor reliability, improve the user experience, expand testing, and implement new features over time.

NeuroPlay is an interactive reaction-time game developed using MATLAB and Arduino as part of my first-year Software Engineering studies at York University. The system combines software programming, hardware integration and real-time sensor processing to create an interactive experience that adapts to the player's performance.

![Physical NeuroPlay prototype connected to MATLAB](images/prototype.webp)

*Physical prototype: MATLAB communicates with the Arduino Grove board through USB.*

## Key features

- Interactive graphical user interface.
- Randomized light and sound challenges: cover the light sensor or clap your hands.
- Three adaptive difficulty levels across 15 rounds.
- Real-time scoring and reaction-time measurement.
- LED and buzzer feedback.
- Modular response detection, difficulty adjustment and results calculation.
- Automated performance analysis, data storage and three visualization graphs.

## Technologies used

- MATLAB
- Arduino Nano 3
- Grove sensors and actuators
- MATLAB Support Package for Arduino Hardware

## System architecture

![NeuroPlay system architecture](images/system-architecture.webp)

The Arduino reads the physical sensors and controls the LED and buzzer; MATLAB implements the game logic, interface and performance graphs.

### Hardware configuration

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

After rounds 5 and 10, the game evaluates the previous five responses: 4–5 correct increases difficulty, 3 maintains it, and 0–2 decreases it, within the three available levels. A successful response earns 10 points.

## Software design

| File | Responsibility |
|---|---|
| `NeuroPlay.m` | Main game loop, interface, Arduino communication and data storage |
| `detectResponse.m` | Sensor threshold comparisons |
| `adjustDifficulty.m` | Performance-based difficulty adjustment |
| `calculateResults.m` | Accuracy and successful reaction-time analysis |

### Program flowcharts

| Overall program | Individual reaction challenge |
|---|---|
| <img src="images/main-flowchart.webp" alt="Overall program flowchart" width="350"> | <img src="images/challenge-flowchart.webp" alt="Individual reaction challenge flowchart" width="350"> |

## Testing and experimental results

In one documented 15-round test, the player completed all challenges within their time limits. All six function unit tests reported in the final project report passed.

| Metric | Observed result |
|---|---:|
| Score | 150/150 |
| Accuracy | 100% (15/15) |
| Mean successful reaction time | 0.7128 s |
| Highest difficulty | Hard |
| Unit tests passed | 6/6 |

![Player reaction time versus response time limit](images/reaction-time.png)

| Adaptive difficulty progression | Cumulative score progression |
|---|---|
| ![Adaptive difficulty progression](images/difficulty-progression.png) | ![Cumulative score progression](images/score-progression.png) |

### Sensor calibration

The light sensor threshold was set to 1.871945 V. Initial sound testing used 0.90 V and 0.30 V thresholds; false detections prompted a change to a single upper threshold of 1.10 V in the final implementation.

| Light sensor calibration | Initial sound sensor calibration |
|---|---|
| ![Light sensor voltage calibration](images/light-calibration.png) | ![Initial sound sensor voltage calibration](images/sound-calibration.png) |

These results reflect a documented test session, not guaranteed performance in every environment.

## Getting started

1. Download all four MATLAB source files into the same folder.
2. Install the MATLAB Support Package for Arduino Hardware.
3. Connect the Arduino and sensors according to the hardware configuration.
4. Update the serial port in `NeuroPlay.m` to match your device and adjust sensor thresholds if needed.
5. Run `NeuroPlay.m` and press the physical button to begin.

## Limitations and future improvements

Sensor accuracy depends on surrounding light and noise levels. The game works best in a quiet, well-lit environment. Future improvements include automatic sensor calibration and more robust sound detection.

## Skills demonstrated

- Procedural programming and modular software development
- Hardware-software integration
- Algorithm design
- Debugging, calibration and unit testing
- Data analysis and visualization

## Author

**Ashil Domun** — Software Engineering Student, York University

[LinkedIn](https://www.linkedin.com/in/ashildomun/)

Individual academic project developed as part of my first-year Software Engineering studies at York University.
