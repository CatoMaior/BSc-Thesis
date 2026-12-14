# BSc Thesis — Nonlinear MPC for a Boost Converter with a Partially Saturating Inductor

This repository contains the simulation models, fixed-point C/C++ implementation, and presentation materials developed for my Bachelor's thesis in Electronic Engineering at the **University of Genoa (Università di Genova)**.

The project investigates **Nonlinear Model Predictive Control (NMPC)** solved via **Mesh Adaptive Direct Search (MADS)** with progressive barrier constraint handling for a DC–DC boost converter employing a **partially saturating ferrite-core inductor**. The controller is first validated in MATLAB/Simulink and then implemented in fixed-point arithmetic (`ap_fixed`) for FPGA synthesis using **Xilinx Vitis HLS** targeting a Zynq-7000 (`xc7z020-clg484-1`).

> **Notes:**
> - The Vitis HLS implementation in [`VitisHLS/MPCwithMADS_fxd/`](VitisHLS/MPCwithMADS_fxd/) is an **early-stage prototype** intended as a starting point for hardware synthesis rather than a finalized, resource-optimized FPGA design.
> - The thesis defense presentation and formula slides in [`presentation/`](presentation/) are in Italian.

## Repository Structure

```text
.
├── Original_code/              # Initial standalone MATLAB prototype (NMPC + MADS + boost simulation)
├── Simulink/                   # Simulink models and MATLAB scripts
│   ├── Paper/                  # Comparisons & logged data used for the Electronics 2023 paper
│   │   ├── constLMPC/          # Constant-inductance MPC model & logs
│   │   ├── varLMPC/            # Variable (saturating) inductance MPC model & logs
│   │   ├── fastPI/             # Fast PI controller model & logs
│   │   ├── slowPI/             # Slow PI controller model & logs
│   │   └── plotData.m          # Script to reproduce comparison plots from the logged runs
│   ├── boostTest/              # Integration method tests (Euler vs. Runge-Kutta)
│   └── Figure/                 # Scripts and .fig files for thesis/paper figures
├── VitisHLS/
│   └── MPCwithMADS_fxd/        # Fixed-point Vitis HLS C++ implementation & testbenches
│       ├── matlab/             # Reference MATLAB/Simulink files for HLS co-verification
│       └── solution1/          # Tcl scripts (script.tcl, directives.tcl) to recreate the HLS project
└── presentation/               # Thesis defense materials (in Italian)
    ├── presentazione.odp       # Slide deck
    ├── figures/                # Figures used in the presentation
    └── formulas/               # LaTeX source & compiled PDF of presentation formulas
```

## Tools & Requirements

- **MATLAB & Simulink** (R2021b or newer)
- **Xilinx Vitis HLS** (2021.1 / 2022.2 or newer), targeting `xc7z020-clg484-1`

To recreate the Vitis HLS project from the provided Tcl scripts:

```bash
cd VitisHLS
vitis_hls -f MPCwithMADS_fxd/solution1/script.tcl
```

## Related Publication

Part of this work was published in *Electronics* (MDPI):

> **Use of a Partially Saturating Inductor in a Boost Converter with Model Predictive Control**  
> Pietro Firpo, Alessandro Ravera, Alberto Oliveri, Matteo Lodi, and Marco Storace  
> *Electronics* **2023**, 12(14), 3013; DOI: [`10.3390/electronics12143013`](https://www.mdpi.com/2079-9292/12/14/3013)

If you use this code or find this work helpful, please cite:

```bibtex
@article{firpo2023use,
  author         = {Firpo, Pietro and Ravera, Alessandro and Oliveri, Alberto and Lodi, Matteo and Storace, Marco},
  title          = {Use of a Partially Saturating Inductor in a Boost Converter with Model Predictive Control},
  journal        = {Electronics},
  volume         = {12},
  year           = {2023},
  number         = {14},
  article-number = {3013},
  url            = {https://www.mdpi.com/2079-9292/12/14/3013},
  issn           = {2079-9292},
  doi            = {10.3390/electronics12143013}
}
```
