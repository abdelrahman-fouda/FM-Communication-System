# FM Communication System

A modulation and demodulation study implemented with MATLAB and LabVIEW for both synthetic and recorded audio signals.

## What was implemented

- Generated an FM waveform from a baseband signal and carrier.
- Recovered the original signal through FM demodulation.
- Added white Gaussian noise to evaluate behavior under a controlled channel impairment.
- Compared clean and noisy reconstructions using root-mean-square error.
- Repeated the workflow with a human-voice input and represented the system in LabVIEW.

## Reference configuration

| Parameter | Value |
|---|---:|
| Sampling frequency | 100 kHz |
| Carrier frequency | 10 kHz |
| Modulating frequency | 300 Hz |
| Channel SNR | 20 dB |
| Frequency sensitivity | 0.1 |

## Repository contents

- [`FM Communication System. Project Report.pdf`](FM%20Communication%20System.%20Project%20Report.pdf) — theory, implementation, and results
- [`matlab/Communications_Theory_Project.m`](matlab/Communications_Theory_Project.m) — FM simulation with a 300 Hz test tone
- [`matlab/Communications_Theory_Project_record_input.m`](matlab/Communications_Theory_Project_record_input.m) — the same workflow with a recorded voice, `matlab/myrecording.wav`
- [`labview/`](labview) — LabVIEW project and block diagram

## Technology

`MATLAB` · `LabVIEW` · `Frequency Modulation` · `Signal Processing` · `AWGN`

## Team

Developed with Donia Mohamed.
