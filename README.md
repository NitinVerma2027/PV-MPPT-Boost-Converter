# PV Array Load-Line Characteristics and MPPT using MATLAB/Simulink

A MATLAB/Simulink-based study of photovoltaic (PV) array load-line characteristics and maximum power extraction using a DC-DC boost converter with Maximum Power Point Tracking (MPPT).

## Overview

This project investigates the operating characteristics of a photovoltaic array under different loading conditions and evaluates the role of MPPT in extracting maximum available PV power.

The work is divided into two parts:

- **Part I – PV Load-Line Analysis:** Studies the effect of varying resistive load on PV array voltage, current, and output power.
- **Part II – Boost Converter with MPPT:** Implements a DC-DC boost converter integrated with an MPPT controller to regulate the PV operating point and maintain operation near the maximum power point under changing load conditions.

Both parts are modelled and simulated using MATLAB/Simulink.

## Objectives

- Understand the I-V and P-V characteristics of a photovoltaic array.
- Investigate the effect of load resistance on the PV operating point.
- Analyse load-line intersections and maximum power extraction.
- Study the operation of a DC-DC boost converter.
- Implement and evaluate MPPT-based PV power extraction under varying load conditions.

## System Modelling

### Part I: PV Array Load-Line Characteristics

A PV array is directly connected to a variable resistive load. The load resistance is varied to observe changes in the operating voltage, current, and output power.

The operating point is determined by the intersection of the PV array I-V characteristic and the load line.

**Main components:**
- Photovoltaic (PV) Array
- Variable Resistive Load
- Voltage and Current Measurement Blocks
- Power Calculation and Scope Blocks

### Part II: Boost Converter with MPPT

A DC-DC boost converter is connected between the PV array and the resistive load. An MPPT controller adjusts the converter duty cycle to move the PV operating point towards the maximum power point.

**Main components:**
- Photovoltaic (PV) Array (SunPower SPR)
- DC-DC Boost Converter
- Inductor: 5 mH
- Output Capacitor: 100 μF
- Controlled Switch and Diode
- MPPT Controller
- Resistive Load
- Voltage and Current Measurement Blocks
- Scope Blocks for waveform analysis

## Simulation Results

### Part I: Load-Line Analysis

The following results were obtained for different load resistance values:

| Load Resistance (Ω) | Voltage (V) | Current (A) | Power (W) |
|---:|---:|---:|---:|
| 1.8 | 10.68 | 5.93 | 63.36 |
| 5.0 | 29.43 | 5.89 | 173.18 |
| 9.8 | 54.69 | 5.58 | **305.22** |
| 19.4 | 61.19 | 3.15 | 193.02 |
| 50.0 | 63.15 | 1.26 | 79.77 |

**PV Load-Line Characteristics**

![PV Load-Line Plot](Task_1/report_figures/Task1_LoadLine_Plot.png)

**Observation:** The output power varies with load resistance. Among the tested conditions, maximum power of approximately 305.22 W was obtained at 9.8 Ω.

### Part II: Boost Converter with MPPT

The boost converter and MPPT controller were evaluated under a load change during a 2-second simulation.

**Load variation scenario:**
- Initial load resistance: 50 Ω
- Load change time: 1.5 seconds
- Final equivalent load resistance: 25 Ω
- Initial duty cycle: Approximately 0.57
- Adjusted duty cycle: Approximately 0.38

**MPPT Transient Response and Analysis**

![MPPT Transient Response](Task_2/report_figures/mppt%20trainsient%20response%20%26%20analysis.png)

**Key observations:**
- Before the load change, PV power was approximately 302.72 W.
- The MPPT controller adjusted the converter duty cycle following the load variation.
- The system settled to approximately 304.31 W.
- The controller responded in less than 100 ms.
- The measured MPPT efficiency was approximately 99.71%.

These results demonstrate the ability of MPPT control to adjust the converter operating point and maintain power extraction close to the maximum available power.
## How to Run the Simulations

### Prerequisites
- MATLAB
- Simulink
- Required Simscape Electrical libraries/toolboxes

### Part I: PV Load-Line Analysis

1. Navigate to the `Task_1` directory.
2. Open `RUN_Task1.m`.
3. Ensure the MATLAB working directory is set to `Task_1`.
4. Run the script to execute the simulation.
5. Alternatively, open the Simulink model located in `Task_1/models/`:

   `Task1_PV_LoadLine_Validation.slx`

### Part II: Boost Converter with MPPT

1. Navigate to the `Task_2` directory.
2. Open `RUN_Task2.m`.
3. Ensure the MATLAB working directory is set to `Task_2`.
4. Run the script to execute the simulation.
5. Alternatively, open the Simulink model located in `Task_2/models/`:

   `Task2_PV_MPPT_Boost.slx`

## Repository Structure

```text
DG-Project-1/
│
├── README.md
│
├── Task_1/
│   ├── RUN_Task1.m
│   ├── models/
│   │   └── Task1_PV_LoadLine_Validation.slx
│   └── ...
│
└── Task_2/
    ├── RUN_Task2.m
    ├── models/
    │   └── Task2_PV_MPPT_Boost.slx
    └── ...
```

*The structure above illustrates the expected organisation; additional supporting files may be included as required by the simulations.*

## Conclusion

The project validates the dependence of PV array operating characteristics on load resistance and demonstrates the effectiveness of MPPT-controlled boost conversion for maximum power extraction.

The load-line analysis identified a maximum measured power of 305.22 W among the tested load conditions. The boost converter integrated with MPPT achieved approximately 304.31 W of PV power, corresponding to 99.71% of the reference maximum power.

Overall, the simulations demonstrate the importance of operating-point selection and power electronic control in improving photovoltaic system utilisation.

## Tools & Technologies

- MATLAB
- Simulink
- Simscape Electrical
- Power Electronics
- Solar Photovoltaic Systems
- Maximum Power Point Tracking (MPPT)

## References

1. MathWorks, [Simulink Documentation](https://www.mathworks.com/help/simulink/).
2. MathWorks, [Simscape Electrical Documentation](https://www.mathworks.com/help/sps/).
3. G. M. Masters, *Renewable and Efficient Electric Power Systems*, 2nd Edition, Wiley.

---

**Project:** Term Project – 1  
**Course:** Selected Topics in Distributed Generation (EEL7640)  
**Author:** Nitin Verma
