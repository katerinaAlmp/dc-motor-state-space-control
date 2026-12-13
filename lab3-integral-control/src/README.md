# Lab 03 — Integral State Feedback Control

## Objective

Design and experimental evaluation of a state feedback controller with integral action to reduce the steady-state position tracking error of the DC motor system.

## Methodology

- Augmentation of the original state-space model with an integral state.
- Integration of the position tracking error.
- Controller design using pole placement.
- Calculation of state feedback and integral gains.
- Numerical integration using the elapsed time between control iterations.
- Experimental evaluation of the closed-loop response.

## Model Parameters

This laboratory uses a different parameter set from Lab 01, as retained in the original MATLAB implementation.

| Parameter | Value |
|---|---:|
| Tm | 0.58 s |
| km | 221 |
| ku | 1/36 |
| k0 | 0.24 |
| kt | 0.0038 |

## Experimental Results

The recorded experimental responses demonstrate the effect of integral action on position tracking.

The position approaches the reference value of 5 V, with a substantially reduced residual tracking error compared with the state feedback experiments.

The experimental response also illustrates the transient behavior of the controller and the evolution of the integrated position error.

A different model parameter set is used in this laboratory; therefore, the results should not be interpreted as a controlled comparison under identical conditions.

## Technical Concepts

- Augmented state-space systems
- Integral action
- Dynamic state feedback
- Pole placement
- Steady-state error reduction
- Numerical integration

## Source Code

[integral_state_feedback.m](src/integral_state_feedback.m)

The original experimental MATLAB implementation is preserved.

## Documentation

The controller formulation and experimental results are presented in the [technical report](../docs/report.pdf), pages 9–12.
