# Experimental DC Motor Modeling and State-Space Control

An experimental control engineering project exploring DC motor system identification, state-space modeling, feedback controller design and state estimation using MATLAB and Arduino.

## Project Overview

This repository presents a series of four laboratory experiments focused on the modeling and control of a physical DC motor system.

The project follows a progressive development process, starting with experimental system identification and continuing with state feedback control, integral action and observer-based output feedback control.

The controllers were evaluated using a physical laboratory setup, allowing the investigation of practical control engineering challenges such as measurement noise, sensor offsets, external disturbances and model uncertainty.

## Development Environment

- **Programming language:** MATLAB
- **Hardware interface:** Arduino
- **Controlled system:** DC motor
- **Measurement equipment:** Oscilloscope and multimeter
- **Sensors:** Position potentiometer and tachogenerator
- **Actuation:** PWM-based motor control through a power amplifier
- **External disturbance:** Magnetic brake
- **Control design:** MATLAB Control System Toolbox

## Laboratory Projects

| Lab | Title | Main Focus |
|---|---|---|
| [Lab 01](lab1-system-identification/) | Experimental System Identification | Motor parameter estimation, sensor calibration and mathematical modeling |
| [Lab 02](lab2-state-feedback/) | State Feedback Control | Controllability, pole placement, reference tracking and disturbance response |
| [Lab 03](lab3-integral-control/) | Integral State Feedback Control | Augmented state-space modeling, integral action and steady-state error reduction |
| [Lab 04](lab4-observer-based-control/) | Observer-Based Output Feedback Control | Observability, state estimation and the separation principle |

## Key Technical Concepts

### System Modeling and Identification

- Experimental parameter estimation
- DC motor transfer functions
- State-space representation
- Motor time constant identification
- Sensor calibration
- Analog signal acquisition

### Feedback Control

- Controllability analysis
- Full-state feedback
- Pole placement
- Reference tracking gain
- Integral action
- Steady-state error reduction
- Disturbance response

### State Estimation

- Observability analysis
- Luenberger observer design
- Observer gain calculation
- State estimation error dynamics
- Observer-based output feedback
- Separation principle

### Experimental Implementation

- MATLAB–Arduino communication
- Analog sensor measurements
- PWM-based motor actuation
- Numerical integration
- Experimental data logging
- Position and velocity response analysis

## Experimental Findings

| Experiment | Recorded Observation |
|---|---|
| State feedback control | Position tracking without visible overshoot, with a residual steady-state error |
| Magnetic brake disturbance | Increased position tracking error |
| Sinusoidal reference tracking | Increased amplitude attenuation and phase lag at higher reference frequencies |
| Integral state feedback | Position response approaching the reference with reduced residual error |
| Open-loop state estimation | Estimation errors associated with discontinuities in the position measurement |
| Observer-based output feedback | Close agreement between measured and estimated position signals |

The experimental results were obtained from the physical laboratory setup in May 2025.

The original measurements and experimental plots are preserved in the technical report. Lab 03 uses a different model parameter set, which is documented separately in its laboratory directory.

## Repository Structure

    .
    ├── lab1-system-identification/
    │   └── README.md
    │
    ├── lab2-state-feedback/
    │   ├── src/
    │   │   └── state_feedback_control.m
    │   └── README.md
    │
    ├── lab3-integral-control/
    │   ├── src/
    │   │   └── integral_state_feedback.m
    │   └── README.md
    │
    ├── lab4-observer-based-control/
    │   ├── src/
    │   │   └── observer_based_control.m
    │   └── README.md
    │
    ├── docs/
    │   └── report.pdf
    │
    ├── .gitignore
    └── README.md

## Technical Documentation

The complete technical report includes:

- Experimental system identification
- Mathematical model development
- State-space controller design
- Pole placement calculations
- Observer design
- Experimental response plots
- Analysis of the recorded results

[Read the full technical report (PDF)](docs/report.pdf)

The report is written in Greek.

## Hardware Requirements and Reproducibility

The MATLAB scripts were developed for a specific university laboratory setup and require:

- MATLAB with Control System Toolbox
- A compatible Arduino board and communication interface
- The original or an equivalent DC motor laboratory setup
- Position and velocity measurement circuitry
- A compatible motor power amplifier
- An initialized Arduino connection in the MATLAB workspace

The source code is preserved in its original experimental form. Some experimental configurations are represented through commented code sections.

The archived scripts are not standalone simulations and may require configuration or software compatibility adjustments before execution. They should not be run on different hardware without reviewing the electrical connections, calibration parameters and actuator limits.

The original experimental results have not been independently reproduced using the archived scripts.

The technical report is retained as historical coursework and contains limitations and inconsistencies in some of its theoretical calculations.

## Academic Context

- **University:** Aristotle University of Thessaloniki (AUTH)
- **Department:** Electrical and Computer Engineering
- **Course:** Automatic Control Systems II
- **Academic year:** 2024–2025
- **Completion:** May 2025

## Author

**Katerina Almpani**

Developed as part of university laboratory coursework in Automatic Control Systems.

## Acknowledgements

The experimental hardware setup, laboratory instructions and initial MATLAB–Arduino interface script were provided as part of the university coursework.

The laboratory-provided script `simple_position_v5.m` and the original assignment documents are not redistributed in this repository.
