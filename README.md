# WGSimulator

WGSimulator is an educational MATLAB-based program designed to aid in the visualization and analysis of electromagnetic wave propagation inside a rectangular waveguide. The program allows users to explore the behavior of electric and magnetic fields under varying waveguide dimensions, material properties, mode types, and operating frequencies.

This project is intended strictly for educational and academic use. It is not developed for commercialization or monetization.

---

## Overview

WGSimulator provides an interactive environment for visualizing Transverse Electric (TE) and Transverse Magnetic (TM) modes in a rectangular waveguide. By accepting numerical input parameters, the program computes fundamental waveguide quantities and renders both 2D field slices and 3D electromagnetic field plots for deeper conceptual understanding.

The source code is open-source and available on GitHub for inspection, modification, and academic learning.

---

## Features

- Numerical computation of essential rectangular waveguide parameters  
- Support for TE and TM modes only  
- Interactive 3D electromagnetic field visualization  
- Multiple 2D field slice views (X–Y, Y–Z, X–Z)  
- Tabulated calculated results  
- Field merge and separation controls  

---

## Program Inputs

### Waveguide Dimensions
- `a` – Width of the waveguide (mm)  
- `b` – Height of the waveguide (mm)  
- `z` – Length of the waveguide (mm)  

### Relative Filling Material
- Relative permittivity (εᵣ)  
- Relative permeability (μᵣ)  

### Mode Type
- Transverse Electric (TE)  
- Transverse Magnetic (TM)  

### Mode Numbers
- `m` – Mode index along the x-axis  
- `n` – Mode index along the y-axis  

### Operational Frequency
- Operating frequency in GHz  

### Plot Control
- The **Plot** button processes all inputs and generates outputs  

---

## Outputs

### Tabulated Results
The program computes and displays the following parameters in a table:

- Cut-off wavenumber  
- Cut-off frequency  
- Wavenumber  
- Propagation constant  
- Guide wavelength  
- Phase velocity  
- Wave impedance  

### Graphical Outputs

#### 3D Plot
- Full 3D vector visualization of electric and magnetic fields  
- Supports zooming, panning, and rotation  

#### 2D Field Slices
- X–Y plane  
- Y–Z plane  
- X–Z plane  

Each slice uses vector (quiver) plots to represent field distribution.

#### Field Control
- Fields may be merged or separated using hyperlink controls  

---

## Technical Overview

WGSimulator follows classical rectangular waveguide theory to compute electromagnetic parameters. Electric and magnetic field components are calculated analytically for TE and TM modes, evaluated over a 3D mesh grid, and sliced for 2D visualization.

Complex-valued field expressions are used internally, with real components extracted for plotting.

---

## Computational Notes

- Higher mesh density improves accuracy but increases computational cost  
- Performance depends on system hardware specifications  
- Designed primarily for educational visualization rather than real-time simulation  

---

## Limitations

- Computationally intensive for high-resolution grids  
- Limited to rectangular waveguides only  
- TEM modes are not supported  
- Requires relatively high hardware resources for smooth interaction  

---

## References

- Katie Brinker (2026). Rectangular Waveguide Simulator. MATLAB Central File Exchange  
- MATLAB Electromagnetic Visualization Documentation  
- Limuel-John-Aboga/WGSimulator GitHub Repository  

---

## License and Usage

WGSimulator is released as an open-source educational tool.  
Use is permitted for academic learning, research, and demonstrations.  
Commercial use or monetization is not allowed without explicit permission.
