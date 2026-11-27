# Real-Time Audio Visualization in MATLAB (3D FFT & RMS) 🎙️

A **real-time microphone audio capture, FFT low-pass filtering, RMS silence suppression, and 3D rolling surface visualization** system built in **MATLAB** for Signals & Systems at **COMSATS University Islamabad**.

## ✨ Key Features

- **Live Audio Capture:** Streams `0.1 s` mono frames at `44.1 kHz` (16-bit) via `audiorecorder`.
- **FFT Low-Pass Filtering:** Transforms each frame to frequency domain, zeros out components above `2 kHz`, and reconstructs via `ifft`.
- **RMS Silence Suppression:** Suppresses background noise frames below `volumeThreshold = 0.02` and normalizes active speech frames.
- **3D Rolling Surface Plot:** Updates a `50`-frame 3D `surf` plot (`Sample Index × Frame Index × Amplitude`) in real time.

## 🚀 Run in MATLAB

- **Environment:** **MATLAB** (uses `audiorecorder`, `fft`, `ifft`, `rms`, `surf`)

```matlab
run('Audio_Visualizer.m')
```

## 📂 Repository Contents

- `Audio_Visualizer.m` - Real-time MATLAB visualization script
- `docs/Project Report.pdf` - Full Signals & Systems report
- `docs/Project Proposal.pdf` - Project proposal
- `docs/Real-Time Audio Visualization Presentation.pptx` - Presentation slides

## 👥 Authors

- **Muhammad Abdul Hadi** (`FA23-BCE-056`) - [Portfolio](https://abdulhadi-portfolio.web.app/) · [GitHub](https://github.com/imcalledhadi) · [LinkedIn](https://www.linkedin.com/in/imcalledhadi/)
- **Muhammad Affan** (`FA23-BCE-057`)
