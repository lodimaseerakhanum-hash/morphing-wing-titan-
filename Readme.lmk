# Design and CFD-Based Aerodynamic Analysis of a Morphing Wing for Titan’s Dense Atmosphere

## Overview
A 3D compressible RANS CFD investigation comparing a baseline **NACA 0012** wing against gap-free, smooth trailing-edge morphed (TEM) profiles at **4°, 8°, and 12°** downward deflections operating in Titan's dense nitrogen-methane atmosphere at **100 km altitude**.

This work is carried out as a B.Tech Major Project (2026–2027) at the **Visvesvaraya Institute of Advanced Technology (VIAT), Visvesvaraya Technological University (VTU)**, Muddenahalli.

## Wing Geometry & Test Matrix
* **Airfoil:** NACA 0012 (baseline and smooth trailing-edge morphed)
* **Chord ($c$):** `1 m`
* **Span ($b$):** `6 m`
* **Reynolds Number ($Re$):** `2.4 × 10⁵`
* **Morphing Deflections:** `0°` (baseline), `4°`, `8°`, and `12°` downward
* **Simulations Completed:** 24 3D compressible RANS runs across multiple angles of attack

## Atmospheric & Flow Conditions (Titan, 100 km Altitude)
* **Freestream Velocity ($V$):** `100 m/s`
* **Density ($\rho$):** `0.0225 kg/m³`
* **Temperature ($T$):** `145.2 K`
* **Dynamic Viscosity ($\mu$):** `9.415 × 10⁻⁶ kg/(m·s)`
* **Specific Heat Ratio ($\gamma$):** `1.4`
* **Specific Heat ($c_p$):** `1040 J/(kg·K)`

## Tools & Numerical Methodology
* **Coordinate Generation:** Custom **MATLAB** scripts for smooth trailing-edge morphed airfoil coordinates (`4°`, `8°`, and `12°`)
* **3D CAD Modeling:** **Solid Edge 2026**
* **CFD Solver:** **ANSYS Fluent** (Pressure-based steady **SST $k$-$\omega$** turbulence model, Coupled pressure-velocity scheme, Energy equation enabled)
* **Boundary Conditions:**
  * Inlet: `1054 Pa` total pressure, `936 Pa` initial gauge pressure, `145.2 K`
  * Outlet: `936 Pa` static pressure, `145.2 K`
* **Mesh Parameters:**
  * Total Elements: `3,114,643`
  * Global Element Size: `1000 mm` | Wing Surface Size: `30 mm`
  * Inflation Layers: `2 mm` first layer height, `6` max prism layers
  * Mesh Quality: Max skewness `0.8421`, Min orthogonal quality `0.1542`

## Key Results
* **Peak $L/D$ Improvement:** The **4° morphed wing** achieved a **+6.2%** gain in peak lift-to-drag ratio over the baseline NACA 0012 wing.
* **Maximum Lift Coefficient:** The **8° morphed wing** achieved approximately **2× higher $C_{L,\max}$** compared to the baseline.
* **Model Validation:** Solver setup and meshing methodology validated in ANSYS Fluent against published research literature for a 14° downward-morphed NACA 0012 airfoil.

## Repository Structure
* **[`matlab/`](matlab/)** – Custom airfoil coordinate generation scripts:
  * [`naca0012_tem4.m`](matlab/naca0012_tem4.m) (4° trailing-edge morphing)
  * [`naca0012_tem8.m`](matlab/naca0012_tem8.m) (8° trailing-edge morphing)
  * [`naca0012_tem12.m`](matlab/naca0012_tem12.m) (12° trailing-edge morphing)
* **[`results/contours/`](results/contours/)** – Pressure, velocity, streamline contours, mesh, and geometry views
* **[`results/plots/`](results/plots/)** – $C_L$, $C_D$, and $L/D$ comparison graphs
* **[`README.md`](README.md)** – Project overview, methodology, and key findings


