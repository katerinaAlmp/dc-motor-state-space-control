# Lab 02 — State Feedback Control

## Objective

Design and experimental evaluation of a state feedback controller for DC motor position control using the state-space model obtained from system identification.

## Methodology

- State-space representation of the DC motor system.
- Controllability analysis.
- Controller design using pole placement.
- Calculation of the reference tracking gain.
- Implementation of the controller using MATLAB and Arduino.
- Experimental evaluation under different operating conditions.

## Experimental Scenarios

| Scenario | Description |
|---|---|
| Constant reference | Position control with a 5 V reference |
| External disturbance | Position control with the magnetic brake applied |
| Sinusoidal reference 1 | Angular frequency of 1.2π rad/s |
| Sinusoidal reference 2 | Angular frequency of 0.4π rad/s |
| Sinusoidal reference 3 | Angular frequency of 0.1π rad/s |

## Experimental Results

The recorded responses illustrate:

- Position tracking without visible overshoot for a constant reference.
- Residual steady-state position error.
- Increased tracking error when the magnetic brake is applied.
- Frequency-dependent amplitude attenuation and phase lag during sinusoidal reference tracking.
- The influence of measurement noise and model uncertainty on the control response.

## Technical Concepts

- State-space modeling
- Controllability
- Pole placement
- Full-state feedback
- Reference tracking
- Disturbance response
- Steady-state error

## Source Code

[state_feedback_control.m](src/state_feedback_control.m)

The original experimental MATLAB implementation is preserved.

## Documentation

The theoretical formulation, controller design and experimental responses are presented in the [technical report](../docs/report.pdf), pages 3–9.
