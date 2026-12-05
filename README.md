# PanGuard: your eyes in the wild

Modular, mesh-networked monitoring stations for proactive wildfire prevention. This repository contains the MATLAB simulation developed for the **WFEO WED Hackathon 2026 (Challenge 3)**. It turns readings from a network of stations into a fire-risk map.

<img width="1483" height="975" alt="image" src="https://github.com/user-attachments/assets/c7bd27d1-25dd-46e8-ac1c-2215589a199a" />

## The idea

Most wildfire systems detect a fire once it has started. PanGuard detects the *conditions* that come before one. Autonomous stations (solar-powered, linked by a mesh radio network, with swappable sensors) measure six variables: temperature, relative humidity, wind speed, precipitation, soil moisture and CO concentration. A central model turns those readings into a risk map so that firefighters can act early.

## How the simulation works

1. **Mesh:** station positions are connected with a Delaunay triangulation. Each triangle is a local region of terrain.
2. **Interpolation:** every variable is estimated at the centroid of each triangle from its three stations.
3. **Variable levels:** each variable is classified as *no risk*, *caution* or *danger* (thresholds in `src/defaultConfig.m`).
4. **Risk category:** each triangle gets a risk level from transparent rules, with no black-box probability:

| Risk | Rule |
|---|---|
| High | CO at danger level, or 3+ variables at danger level (includes the temperature-humidity-wind "30-30-30" combination) |
| Medium | Exactly 2 variables at danger level |
| Low | Otherwise |

The output is one map per variable, the overall risk map, and a summary of the area at each risk level.

<img width="1317" height="739" alt="image" src="https://github.com/user-attachments/assets/cee4a7b5-acf4-4cb4-9385-8625d1964c1f" />

## Results (synthetic data)

Example run with 100 randomly placed stations over roughly 80 km² (seed 42):

| Risk level | Share of monitored area |
|---|---|
| Low | 81.7% |
| Medium | 12.4% |
| High | 5.9% |

The script also lists the high-risk zones that would need immediate intervention.

## Run it

Requires MATLAB R2020a or later (no extra toolboxes).

```matlab
% From the repository root
run('tests/runTests.m')     % basic tests
run('run_simulation.m')     % full simulation, figures saved to docs/img/
```

## Limitations

- The demo uses **synthetic random data**. The model has not been validated with real field measurements.
- Interpolating at a triangle's centroid is equivalent to averaging its three stations' readings.
- Precipitation is an instantaneous reading, not accumulated rainfall.
- Thresholds are illustrative and have not been calibrated with real fire data or expert input.

## Structure

```
run_simulation.m     Main script
src/                 Mesh, interpolation, classification, risk rules and plots
tests/runTests.m     Basic tests
docs/img/            Generated figures
```

## Team

Team APU: Marc Bengoechea, Roger Baiges, Mario Vaquero, Jan Segura and Pau Roque.

The original hackathon code was later refactored by Marc Bengoechea: English naming, central configuration, metric coordinates, area summary and tests.

## License

MIT
