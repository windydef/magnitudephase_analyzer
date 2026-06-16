# Magnitude Phase Analyzer

A Lazarus/Free Pascal GUI application that visualizes the **frequency response** (magnitude and phase) of a two-tap Hanning FIR filter, along with its impulse and step response outputs.

---

## Background

This application computes the closed-form Discrete-Time Fourier Transform (DTFT) of the filter:

```
H(e^jω) = 0.5 + 0.5·e^(-jω)
```

This is equivalent to a **two-tap Hanning window FIR filter** with coefficients `[0.5, 0.5]` — a simple half-sample-delay averaging (lowpass) filter.

The real and imaginary parts of the frequency response are evaluated directly at each frequency bin `n`:

```
Real[n]      = 0.5 + 0.5·cos(2πn / fs)
Imaginary[n] = −0.5·sin(2πn / fs)
Magnitude[n] = 20·log₁₀(√(Real² + Imag²))   [dB]
Phase[n]     = arctan2(Imag, Real)            [degrees]
```

The frequency axis spans `0` to `fs/2` (Nyquist), plotted as normalized angular frequency `ω = 2πn/fs`.

---

## Features

- Input sample rate (`fs`) via text field
- Magnitude response plot (dB) — Chart 1 (B-Spline curve)
- Phase response plot (degrees) — Chart 4 (Line series)
- Impulse input signal visualization — Chart 3 (Bar series)
- Filter output signal visualization — Chart 2 (Bar series)
- Impulse position control via TrackBar
- Magnitude and phase values listed in scrollable ListBoxes
- Clear button to reset all charts and lists

---

## Prerequisites

| Requirement | Notes |
|---|---|
| [Lazarus IDE](https://www.lazarus-ide.org/) | Tested environment is Object Pascal / FPC |
| Free Pascal Compiler (FPC) | `{$mode objfpc}{$H+}` |
| TAChart component package | Required for `TAGraph`, `TASeries`, `TAFuncSeries` |
| `math` unit | For `log10`, `arctan2`, `sqr` |

TAChart ships with Lazarus by default. No external dependencies are required.

---

## Getting Started

### Usage

1. Open project app (project1.exe)
2. Enter a sample rate value (e.g., `100`) in the input field
3. Click **Compute** to plot magnitude and phase responses
4. Adjust the **TrackBar** to shift the impulse position and observe the filter output
5. Click **Clear** to reset all charts

---

## Project Structure

```
.
├── unit1.pas       # Main form logic: frequency response, impulse, output
├── unit1.frm       # Lazarus form definition (linked via {$R *.frm})
├── *.ctpr          # Lazarus project file
├── *.ctps          # Lazarus project file
├── *.ppr           # Lazarus project file
├── project1.exe    # Application
└── README.md
```

---

## Author

**Windy Deftia M**  
Created in: 2018

Biomedical Engineering  
Institut Teknologi Sepuluh Nopember (ITS)
