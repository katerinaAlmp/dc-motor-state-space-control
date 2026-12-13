# Lab 01 — Experimental System Identification

## Objective

Experimental identification of a DC motor system and estimation of its mathematical model parameters using measurements obtained from a physical laboratory setup.

## Methodology

- Experimental measurements using an oscilloscope and a multimeter.
- Estimation of the motor time constant from its transient response.
- Identification of the motor and tachogenerator gains.
- Determination of the gearbox transmission ratio.
- Identification of the position sensor gain.
- Calibration of the Arduino analog measurement interface.

## Identified System Parameters

| Parameter | Description | Recorded Value |
|---|---|---:|
| Tm | Motor time constant | 0.606 s |
| km | Motor gain | 209.663 |
| kt | Tachogenerator gain | 0.0011 |
| ku | Gearbox transmission ratio | 1/36 |
| k0 | Position sensor gain | 0.241 |

The values are preserved as recorded in the original experimental work.

## Technical Concepts

- Experimental system identification
- DC motor modeling
- First-order system response
- Transfer functions
- Sensor calibration
- Analog data acquisition

## Implementation Notes

The calibration procedure was performed using MATLAB, Arduino and a laboratory-provided script (`simple_position_v5.m`).

The supplied script is not redistributed in this repository.

## Documentation

The experimental procedure, recorded measurements and parameter calculations are presented in the [technical report](../docs/report.pdf), pages 1–2.
