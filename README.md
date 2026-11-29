# Adaptive Noise Suppression in Speech Signals using VSS-LMS

MATLAB implementation of a Variable Step-Size Least Mean Squares (VSS-LMS) adaptive filtering algorithm for speech enhancement and noise suppression.

## Key Result :
Achieved **24.12 dB SNR improvement** using VSS-LMS adaptive filtering.

## Project Overview :

This project investigates adaptive noise cancellation in speech signals using a Variable Step-Size LMS algorithm. A clean speech signal is intentionally corrupted with additive noise, and a correlated reference noise signal is used by an adaptive filter to estimate and suppress the noise component.

Unlike conventional LMS filtering, the proposed approach dynamically adjusts the step size according to the instantaneous error, providing a balance between convergence speed and stability.

## Methodology :

The system consists of:

* Speech signal preprocessing and normalization
* Additive white Gaussian noise (AWGN) generation
* Correlated reference noise modeling
* FIR adaptive filtering
* Variable step-size adaptation
* Performance evaluation using SNR and MSE

## Algorithm :

The core of this project is the Variable Step-Size LMS algorithm.

Primary signal:

d(n) = s(n) + v(n)

Adaptive filter output:

y(n) = wᵀ(n)x(n)

Error signal:

e(n) = d(n) - y(n)

Variable step size:

μ(n) = βe²(n)

Weight update:

w(n+1) = w(n) + μ(n)x(n)e(n)

Unlike conventional LMS, the step size automatically increases during large errors for faster adaptation and decreases during convergence for improved stability.

## Key Results :

| Metric               | Value    |
| -------------------- | -------- |
| SNR Before Filtering | -6.79 dB |
| SNR After Filtering  | 17.33 dB |
| SNR Improvement      | 24.12 dB |

## Results :

### Time-Domain Signal Comparison
![Signal Comparison](orig_noisy_filtered.png)

### Spectrogram Analysis
![Spectrogram](noisy_filteredSpect.png)

### MSE Convergence
![MSE Convergence](blockAVGmse.png)

### 3D MSE View
![3D MSE](3dMSEconvergence.png)

### Final MSE Snapshot
![MSE](MSEcomp.png)

### Observations :

* Significant reduction in background noise.
* Preservation of important speech characteristics.
* Improved convergence compared to fixed-step LMS.
* Stable adaptive behavior demonstrated through block-averaged MSE analysis.
* Spectrogram analysis confirms suppression of unwanted frequency components.

## Repository Contents :

* MATLAB implementation (`MainDSPvsslms.m`)
* Time-domain signal comparison plots
* Spectrogram analysis results
* MSE convergence visualizations
* Performance evaluation outputs

## Future Improvements :

* Real-time speech enhancement implementation
* Comparison with RLS and NLMS algorithms
* FPGA or embedded implementation
* Integration with communication and avionics signal processing applications







