# Lab 04 — Observer-Based Output Feedback Control

## Objective

Design and experimental evaluation of a state observer and an observer-based output feedback controller for DC motor position control.

## Methodology

- State-space modeling.
- Observability analysis.
- Design of a full-order state observer.
- Observer gain calculation through pole placement.
- Estimation of position and velocity-related states.
- Design of an output feedback controller.
- Application of the separation principle.

## Experimental Scenarios

### State Observer

The state observer is evaluated under a constant control input of 7 V.

Measured and estimated position and velocity-related signals are compared to investigate the observer's performance.

### Observer-Based Output Feedback

The estimated state vector is used for feedback control, with the objective of tracking a constant position reference of 5 V.

## Pole Selection

| Component | Selected Poles in MATLAB |
|---|---|
| State observer | -14, -12 |
| State feedback controller | -8, -8.01 |

## Experimental Results

The recorded results illustrate:

- Close agreement between measured and estimated position signals.
- Estimation errors caused by discontinuities in the measured position signal.
- Negative peaks in the estimated velocity signal during position wraparound.
- Improved estimation behavior during closed-loop position control.
- The trade-off between observer convergence speed and sensitivity to measurement noise.

## Technical Concepts

- Observability
- State estimation
- Luenberger observer
- Observer-based control
- Output feedback
- Separation principle
- Pole placement
- Measurement noise sensitivity

## Source Code

[observer_based_control.m](src/observer_based_control.m)

The original MATLAB script preserves both experimental configurations through active and commented code sections. The saved version primarily implements the constant-input observer experiment.

## Documentation

The observer design, output feedback controller and experimental results are presented in the [technical report](../docs/report.pdf), pages 13–18.
