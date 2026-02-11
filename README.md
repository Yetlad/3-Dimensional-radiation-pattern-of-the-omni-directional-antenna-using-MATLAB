##  3D Radiation Pattern Visualization

This script generates a 3D visualization of an antenna radiation pattern based on user-defined field equations and angular bounds.

### Theta Range: 0 to 360

### Phi Range: 0 to 360

### E(THETA,PHI): 1

### P(THETA,PHI): 1
### Technical Concept
The script uses `meshgrid` to create a grid of angular coordinates and `sph2cart` to transform spherical radiation data into Cartesian $(X, Y, Z)$ space for 3D plotting.

* **Theta ($\theta$):** Elevation angle.
* **Phi ($\phi$):** Azimuth angle.
* **$E(\theta, \phi)$:** Field magnitude (Radius).
