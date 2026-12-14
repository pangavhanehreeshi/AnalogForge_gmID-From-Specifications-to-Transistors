# AnalogForge
### From Specifications to Transistors — Beyond Manual Analog IC Sizing.

![Python](https://img.shields.io/badge/Python-3776AB?logo=python&logoColor=white)
![Jupyter](https://img.shields.io/badge/Jupyter-F37626?logo=jupyter&logoColor=white)
![Methodology](https://img.shields.io/badge/Methodology-gm%2FId-blue)
![PDK](https://img.shields.io/badge/Validated%20PDK-IHP%20SG13G2-orange)
![Simulation](https://img.shields.io/badge/Simulation-Ngspice-green)
![Version](https://img.shields.io/badge/Sizing%20Engine-v1.4-blue)
![License](https://img.shields.io/badge/License-Apache%202.0-green)

**Automate the mathematics. Preserve the engineering judgment.**

AnalogForge is an open-source, physics-informed, engineer-in-the-loop analog IC sizing framework that translates circuit specifications and foundry characterization data into transistor dimensions through the gm/Id methodology, multidimensional interpolation, feasibility analysis and systematic design-space exploration.

Rather than returning a single transistor sizing solution, AnalogForge exposes a structured space of design candidates, allowing engineers to investigate performance trade-offs and make informed decisions based on gain, bandwidth, CMRR, power, area and operating-point constraints.

The framework is developed and validated using a five-transistor OTA in the open-source IHP SG13G2 130 nm SiGe BiCMOS technology.

The OTA is the validation vehicle. The broader objective is a reusable computational methodology for analog IC design.

---

## At a Glance

| Metric | Result |
|---|---:|
| Core bias-point combinations explored | **1,800,473** |
| Tail transistor combinations evaluated | **393,816** |
| Retained design candidates | **1,182** |
| Candidates satisfying analytical specification screens | **1,015** |
| Nominal DC gain prediction error | **0.17%** |
| Nominal unity-gain frequency prediction error | **0.18%** |
| Nominal power prediction error | **0.41%** |

These results correspond to the IHP SG13G2 five-transistor OTA benchmark. Gain prediction error is calculated in the linear domain.

The current implementation is deterministic and LUT-based. It does not depend on a trained machine-learning model, black-box optimization or an empirical correction factor fitted to the validation circuit.

---

## 1. Motivation

Analog IC design remains a highly knowledge-intensive engineering discipline.

Even for a relatively simple topology, transistor sizing involves navigating strongly coupled relationships between:

- Transconductance efficiency
- Intrinsic gain
- Current density
- Output resistance
- Device capacitances
- Inversion level
- Voltage headroom
- Common-mode operating point
- Power consumption
- Device geometry and matching

The gm/Id methodology provides a systematic foundation for navigating these relationships. However, manually exploring the multidimensional design space becomes increasingly difficult when multiple circuit-level requirements must be satisfied simultaneously.

Conventional sizing approaches may provide one feasible solution without revealing how many alternatives exist, how close the solution is to a specification boundary, or what engineering trade-offs were made.

AnalogForge addresses this problem by separating computationally intensive sizing calculations from engineering decisions.

The objective is not to replace the analog IC designer.

The objective is to give the designer a significantly more informative starting point.

## 2. What AnalogForge Does

AnalogForge accepts circuit-level specifications and compatible transistor characterization datasets as inputs.

The engine performs:

- First-order specification translation into device-level requirements.
- Multidimensional transistor LUT interpolation.
- Operating-point-consistent bias exploration.
- Gain and CMRR feasibility screening.
- Current and geometry estimation.
- Systematic design-space exploration.
- Multi-constraint candidate filtering.
- Engineering-oriented candidate ranking.
- Transistor sizing and bias-current extraction.
- Reproducible result generation and design provenance.

The final output includes transistor widths, lengths, suggested finger counts, reference current, estimated operating points and a structured database of alternative design candidates.

The resulting dimensions are subsequently verified through transistor-level circuit simulation.

## 3. Design Philosophy

AnalogForge deliberately separates three responsibilities:

| Sizing Engine | Analog IC Engineer | Verification Environment |
|---|---|---|
| Technology data interpretation | Topology selection | SPICE simulation |
| Numerical interpolation | Specification decisions | Nominal characterization |
| Design-space exploration | Candidate selection | Process corners |
| Feasibility analysis | Failure investigation | Voltage and temperature variation |
| Transistor dimension calculation | Performance trade-offs | Monte Carlo mismatch |
| Candidate ranking | Physical implementation | Post-layout verification |

The engine does not silently relax specifications, automatically redesign the circuit after a failed simulation, or claim that an analytical estimate constitutes circuit sign-off.

Engineering decisions remain explicit and traceable.

### Overall Design Flow

```mermaid
flowchart TD
    A[Circuit Specifications] --> C[AnalogForge Sizing Engine]
    B[Foundry Characterization LUTs] --> C
    C --> D[Technology Exploration]
    D --> E[Feasibility Analysis]
    E --> F[Design-Space Exploration]
    F --> G[Candidate Database]
    G --> H[Engineer-Driven Candidate Selection]
    H --> I[Transistor Dimensions and Bias Currents]
    I --> J[Xschem and Ngspice Verification]
    J --> K[CACE PVT and Monte Carlo]
    K --> L{Specifications Satisfied?}
    L -->|No| M[Engineering Investigation]
    M --> G
    L -->|Yes| N[Physical Implementation]
    N --> O[DRC, LVS and PEX]
    O --> P[Post-Layout Verification]
    P --> Q[GDSII]
```

The sizing engine terminates at transistor dimensions and engineering handoff. Circuit verification and physical implementation remain independent stages.

## 4. Mathematical and Computational Foundation

### 4.1 Specification-Driven Sizing

The initial design requirements are translated into first-order electrical constraints.

For a load-dominated OTA:

$$
g_m \approx 2\pi f_u C_L
$$

The required output resistance for a specified low-frequency voltage gain is:

$$
R_{out} \approx \frac{10^{A_{v,dB}/20}}{g_m}
$$

The ideal minimum current required to satisfy the slew-rate constraint is:

$$
I_{tail,min} \approx SR \cdot C_L
$$

The available supply-current budget is:

$$
I_{supply,max}=\frac{P_{max}}{V_{DD}}
$$

These expressions establish initial design bounds rather than final performance guarantees. The engine subsequently evaluates device characteristics and operating-point constraints using the technology LUTs.

### 4.2 Multidimensional Technology Characterization

A transistor is not represented by a single gm/Id curve.

AnalogForge operates on multidimensional characterization data indexed by:

$$
(L,V_{GS},V_{DS},V_{SB})
$$

For each valid operating point, the engine accesses:

| Device Parameter | Significance |
|---|---|
| $I_D$ | Drain current |
| $g_m$ | Transconductance |
| $g_{ds}$ | Output conductance |
| $g_{mb}$ | Body transconductance |
| $C_{gg}$ | Gate capacitance |
| $C_{dd}$ | Drain capacitance |
| $W_{ref}$ | Characterization reference width |

Derived quantities include:

$$
\frac{g_m}{I_D}, \quad \frac{I_D}{W}, \quad \frac{g_m}{g_{ds}}, \quad \frac{g_{ds}}{I_D}, \quad f_T
$$

Multidimensional interpolation enables the engine to evaluate operating points between characterized grid coordinates without requiring a new SPICE simulation for every candidate.

Extrapolation beyond the characterized technology space is not permitted.

The framework supports explicit data adapters for field names, axis ordering, units and device sign conventions, allowing compatible datasets from other technologies to be introduced.

Technology portability is a design objective; IHP SG13G2 is the currently validated reference technology.

### 4.3 Physically Consistent Operating-Point Exploration

One of the important aspects of AnalogForge is that transistor operating points are not treated as independent variables.

For the balanced five-transistor OTA:

$$
V_X=V_{out}=V_{DD}-V_{SG3}
$$

$$
V_{tail}=V_{CM}-V_{GS1}
$$

Consequently:

$$
V_{DS1,2}=V_X-V_{tail}
$$

$$
V_{SB1,2}=V_{tail}
$$

$$
V_{SD3,4}=V_{SG3}
$$

$$
V_{DS5}=V_{tail}
$$

These relationships couple the NMOS input pair, PMOS active load and NMOS tail current source.

The engine explores physically consistent bias trajectories rather than independently assigning arbitrary drain-source and body-bias voltages to each transistor.

This preserves the relationship between device-level characterization and circuit-level operating conditions.

### 4.4 Transistor Dimension Extraction

Once a feasible operating point and branch current are identified, transistor width is calculated using the interpolated current density:

$$
W=\frac{I_D}{I_D/W}
$$

The resulting device dimensions are accompanied by electrical operating-point estimates, inversion levels and suggested finger counts.

Finger recommendations are preliminary geometry suggestions. Final layout dimensions must comply with the applicable PDK design rules.

### 4.5 Circuit-Level Small-Signal Modeling

AnalogForge includes a topology-specific small-signal model incorporating device transconductances, output conductances and relevant body-effect contributions.

The model is used to estimate differential voltage gain, common-mode voltage gain, common-mode rejection ratio, required tail transistor output resistance and sensitivity of CMRR to tail current-source behavior.

$$
CMRR_{dB}=20\log_{10}\left|\frac{A_d}{A_{cm}}\right|
$$

An independent numerical small-signal matrix check is included in the notebook to validate the analytical model.

## 5. Design-Space Exploration

A central feature of AnalogForge is its ability to expose multiple feasible designs rather than treating analog sizing as a single-answer problem.

The engine explores combinations of input-pair, active-load and tail transistor channel lengths, inversion levels, gate-source voltages, common-mode voltage, headroom, branch current and current density.

The resulting candidates are screened against the configured electrical constraints and retained for engineering analysis.

### Three Operating Modes

| Mode | Description |
|---|---|
| Automatic | Explores the configured design space and generates eligible candidates. |
| Semi-automatic | Allows the engineer to constrain selected device lengths, bias voltages or inversion ranges. |
| Manual | Calculates transistor dimensions from explicitly specified engineering design parameters using interpolation and numerical root finding. |

These modes support both exploratory research and conventional analog design workflows.

### Engineering-Oriented Candidate Ranking

Version 1.4 introduces candidate selection based on multiple engineering priorities:

| Ranking Strategy | Objective |
|---|---|
| Minimum area | Reduce total estimated transistor gate area |
| Minimum power | Reduce estimated supply power |
| Maximum gain | Prioritize DC gain |
| Maximum CMRR | Improve common-mode rejection |
| Maximum tail resistance | Improve current-source output resistance |
| Maximum tail voltage | Investigate additional tail voltage headroom |
| Input-pair area | Investigate matching-oriented device geometries |
| Balanced | Combine multiple normalized ranking preferences |

These are candidate-selection strategies, not guarantees of global optimality or manufacturing yield.

## 6. Feasibility Before Sizing

A sizing engine should be capable of identifying when its explored design space cannot satisfy a requested specification.

AnalogForge includes explicit gain and CMRR feasibility diagnostics.

The original validation exercise investigated DC gain of 45 dB and CMRR of 80 dB. The configured technology space and five-transistor topology did not produce a solution satisfying those requirements.

Instead of silently reducing the specifications, the engine reported the limitations of the explored design space and required an explicit engineering decision. The benchmark was subsequently revised to 30 dB gain and 60 dB CMRR.

An unsuccessful finite-grid search is not mathematical proof that a topology cannot achieve a particular specification. It establishes that no qualifying solution was identified within the evaluated constraints and modeling assumptions.

## 7. Validation Platform — IHP SG13G2

The framework was evaluated using the open-source IHP SG13G2 PDK and a conventional NMOS-input five-transistor OTA.

### Circuit Architecture

| Device | Function |
|---|---|
| M1, M2 | NMOS differential input pair |
| M3, M4 | PMOS active-load current mirror |
| M5 | NMOS tail current source |
| M6 | Diode-connected NMOS bias reference |

M6 provides the reference bias for the five-transistor OTA core.

### Design Specifications

| Specification | Target |
|---|---:|
| Supply voltage | 1.2 V |
| Load capacitance | 2 pF |
| DC gain | ≥30 dB |
| Unity-gain frequency | Approximately 25 MHz |
| CMRR | ≥60 dB |
| Phase margin | ≥60° |
| Slew rate | ≥5 V/µs |
| Total power consumption | ≤100 µW |
| Process corner | TT |
| Temperature | 27°C |

### Selected Transistor Dimensions

The minimum-area candidate was initially selected as the baseline for circuit-level validation.

| Devices | Width (µm) | Length (µm) | Suggested Fingers |
|---|---:|---:|---:|
| M1, M2 | 60.449 | 1.0 | 13 |
| M3, M4 | 105.128 | 0.5 | 22 |
| M5 | 17.867 | 1.0 | 4 |
| M6 | 17.867 | 1.0 | 4 |

Widths represent total electrical device widths.

### Estimated Bias Conditions

| Parameter | Value |
|---|---:|
| Input common-mode voltage | 375 mV |
| Balanced output voltage | 850 mV |
| Tail node voltage | 155 mV |
| Bias gate voltage | 320 mV |
| Input branch current | 13.288 µA |
| Tail current | 26.576 µA |
| Reference current | 29.934 µA |
| Total estimated power | 67.81 µW |

The diode-connected reference current is estimated at the required bias voltage rather than assumed to be identical to the tail current.

## 8. Analytical Predictions vs. Transistor-Level Simulation

The generated transistor dimensions were implemented in Xschem and independently evaluated using Ngspice.

No empirical correction factors derived from the validation circuit were applied to the sizing equations.

### Nominal Validation Results

| Parameter | AnalogForge | Ngspice |
|---|---:|---:|
| DC voltage gain | 30.134 dB | 30.120 dB |
| Unity-gain frequency | 25.000 MHz | 24.955 MHz |
| CMRR | 60.078 dB | 59.555 dB |
| Total power | 67.81 µW | 67.53 µW |
| Balanced output voltage | 850.000 mV | 850.438 mV |
| Positive peak slew rate | 12.43 V/µs | 13.41 V/µs |
| Negative peak slew rate | 12.43 V/µs | 11.29 V/µs |
| Phase margin | Not modeled | 84.24° |

The close agreement in nominal DC gain, unity-gain frequency, output bias and power provides encouraging evidence for the proposed sizing methodology on the evaluated benchmark.

The CMRR result narrowly misses the 60 dB specification. This failure is retained and documented rather than excluded from the validation results.

Gain, CMRR and unity-gain frequency were measured at the balanced open-loop operating point. Phase margin and slew rate were evaluated using the corresponding closed-loop test configurations.

### Extended Circuit Characterization

| Measurement | Nominal Simulation |
|---|---:|
| Open-loop DC gain | 30.12 dB |
| Open-loop unity-gain frequency | 24.96 MHz |
| Closed-loop bandwidth | 29.00 MHz |
| Closed-loop small-signal gain | 0.9754 V/V |
| Tian loop-gain phase margin | 84.24° |
| Tian gain margin | 34.29 dB |
| Positive peak slew rate | 13.41 V/µs |
| Negative peak slew rate | 11.29 V/µs |
| Rising 1% settling time | 28.04 ns |
| Falling 1% settling time | 27.97 ns |
| Input-referred PSRR+ at 10 Hz | 30.13 dB |
| Input-referred PSRR− at 10 Hz | 91.46 dB |
| Approximate input white-noise floor | 8 nV/√Hz |
| Integrated input-referred noise, 10 Hz–100 MHz | 83.83 µV RMS |
| Combined DC headroom/current-limited ICMR | 0.368–0.521 V |
| M2/M4-limited forced-output range | 0.253–1.088 V |
| Revised forced-output range including M5 | 0.395–1.088 V |

The ICMR result combines device headroom with a ±10% tail-current criterion. The forced-output range is a DC saturation-headroom assessment, not a verified distortion-free signal swing. M1 and M3 headroom still require confirmation for an all-device saturation range.

## 9. Engineering Insights from Circuit Verification

The objective of circuit-level verification is not merely to demonstrate agreement with analytical predictions. It is also to expose the limitations of the selected design.

### The Tail Current Source Bottleneck

The minimum-area baseline demonstrated:

- A nominal M5 saturation margin of approximately 5.96 mV.
- A CMRR result 0.44 dB below the target.
- Limited lower-side input common-mode headroom.
- A reduction of approximately 17% in the estimated output range when M5 saturation is included.

These observations illustrate why a candidate satisfying nominal analytical constraints is not necessarily the most robust engineering choice.

The result motivated improvements to the candidate exploration and selection interface rather than the introduction of arbitrary correction factors.

### Minimum Area Is Not Always the Best Design

The following alternatives were generated by the sizing engine using the same benchmark specifications:

| Selection Priority | Gain (dB) | CMRR (dB) | Power (µW) | Core Gate Area (µm²) |
|---|---:|---:|---:|---:|
| Minimum area | 30.13 | 60.08 | 67.81 | 243.89 |
| Minimum power | 30.03 | 60.21 | 56.67 | 18,908.45 |
| Maximum gain | 30.99 | 66.54 | 70.71 | 3,809.59 |
| Maximum CMRR | 30.32 | 70.77 | 69.58 | 1,282.29 |
| Maximum tail resistance | 30.25 | 70.05 | 67.18 | 1,202.38 |
| Balanced heuristic | 30.53 | 69.34 | 61.56 | 1,129.22 |

These are nominal analytical predictions. The alternative candidates have not yet been independently verified through circuit simulation.

The substantial differences in predicted area, power and CMRR demonstrate the value of exposing a design space instead of returning a single nominally optimal solution.

## 10. Engineer-in-the-Loop Design Refinement

When circuit verification identifies a failure, the engineer can return to the existing candidate database and revise the selection preferences without repeating the complete sizing process.

For example, the following configuration investigates additional CMRR margin and tail voltage headroom:

```python
RANK_BY = 'area'

PREFER = dict(
    gain_extra_db=0,
    cmrr_extra_db=1,
    min_tail_vds_mv=180,
    min_tail_ro_kohm=None,
    min_pair_area_um2=None,
    min_load_area_um2=None,
    max_area_um2=None,
    max_power_uw=None,
    vcm_min=None,
    vcm_max=None,
    vout_min=None,
    vout_max=None
)
```

Applying these preferences to the benchmark retains 313 eligible candidates.

The resulting minimum-area alternative demonstrates the following predicted trade-offs:

| Parameter | Baseline | Alternative |
|---|---:|---:|
| CMRR | 60.08 dB | 61.73 dB |
| M5 output resistance | 39.29 kΩ | 46.89 kΩ |
| M5 drain-source voltage | 155 mV | 180 mV |
| Power | 67.81 µW | 67.59 µW |
| Core gate area | 243.89 µm² | 270.30 µm² |

The alternative provides approximately 1.65 dB of additional predicted CMRR for a 10.8% increase in estimated gate area.

It also changes the input common-mode voltage from 375 mV to 400 mV, which must be evaluated against the intended application.

This is not automatic circuit optimization. It is computationally assisted engineering decision-making.

The alternative remains subject to nominal and statistical verification.

## 11. Relevance to AI and Semiconductor Design Automation

While AnalogForge is currently a deterministic sizing framework, its architecture establishes a foundation for investigating emerging approaches to analog design automation and AI-assisted semiconductor development.

The generated candidate database provides structured relationships between technology characteristics, transistor geometry, device operating points, circuit topology constraints, predicted electrical performance, design feasibility and engineering trade-offs.

| Research Direction | Potential Application |
|---|---|
| Physics-informed machine learning | Learning circuit-performance relationships under electrical constraints |
| Surrogate modeling | Accelerating expensive transistor-level evaluations |
| Bayesian optimization | Sample-efficient candidate exploration |
| Multi-objective optimization | Exploring power, performance and area trade-offs |
| Explainable AI | Understanding the reasons behind design recommendations |
| Active learning | Selecting informative candidates for SPICE evaluation |
| Transfer learning | Investigating portability across semiconductor technologies |
| Statistical design optimization | Incorporating measured PVT and mismatch behavior |

A particularly interesting direction is combining analytical physics-based sizing with simulation-generated datasets, rather than relying exclusively on unconstrained black-box predictions.

AnalogForge provides a deterministic reference baseline against which future intelligent sizing and optimization methodologies can be evaluated.

These AI-oriented capabilities are research opportunities, not features claimed by the current release.

## 12. Automated Characterization with CACE

Circuit Automatic Characterization Engine (CACE), available within IIC-OSIC-TOOLS, provides the independent environment for extended circuit characterization.

The planned characterization flow includes process-corner analysis, supply-voltage variation, temperature variation, Monte Carlo device mismatch, statistical performance distributions and specification compliance and yield assessment.

The sizing engine remains independent of CACE.

When statistical characterization reveals a failure, the engineer investigates the underlying circuit behavior and may select an alternative candidate from AnalogForge or revise the design constraints.

This separation preserves the interpretability of the sizing process while allowing sophisticated verification workflows.

## 13. Repository Structure

```text
AnalogForge-gmID/
│
├── sizing/
│   ├── 5T_OTA_Sizing_Engine_v1_4.ipynb
│   ├── sg13_lv_nmos.mat
│   └── sg13_lv_pmos.mat
│
├── 1_Schematics/
│   ├── 5tota.sch
│   ├── 5tota.sym
│   ├── 5tota_tb_ac.save
│   ├── 5tota_tb_ac.sch
│   ├── 5tota_tb_olac.sch
│   ├── 5tota_tb_cmrr.sch
│   ├── 5tota_tb_loopgain.sch
│   ├── 5tota_tb_tran.sch
│   ├── 5tota_tb_noise.sch
│   ├── 5tota_tb_icmr.sch
│   ├── 5tota_tb_psrr.sch
│   ├── 5tota_tb_psrr_neg.sch
│   ├── 5tota_tb_output_swing.sch
│   └── xschemrc
│
├── 2_Layout/
│
├── README.md
└── LICENSE
```

The repository will be extended with CACE characterization and physical implementation artifacts as those stages are completed.

## 14. Getting Started

### Software Requirements

The sizing engine runs independently of the EDA environment.

Required Python packages:

```bash
pip install numpy scipy pandas matplotlib jupyter nbformat ipywidgets
```

The interactive technology explorer uses `ipywidgets`, which is optional for the core sizing calculations.

### Running the Sizing Engine

1. Navigate to the `sizing` directory.
2. Place the compatible NMOS and PMOS characterization files alongside the notebook, or configure their paths explicitly.
3. Launch Jupyter:

   ```bash
   jupyter notebook
   ```

4. Open `5T_OTA_Sizing_Engine_v1_4.ipynb`.
5. Configure the circuit specifications.
6. Select the automatic, semi-automatic or manual sizing mode.
7. Execute the technology exploration and feasibility analysis.
8. Review the retained candidate database.
9. Apply engineering preferences and select a candidate.
10. Export the transistor dimensions and bias-current information.

### Circuit Verification

The schematic-level verification environment uses IIC-OSIC-TOOLS, IHP SG13G2 OpenPDK, Xschem and Ngspice.

The verified schematic testbenches are located in `1_Schematics/`.

For circuit simulation, load the appropriate PDK environment and ensure the schematic library paths, model libraries and external save-file references resolve correctly.

The sizing notebook itself does not require Xschem or Ngspice to perform its calculations.

## 15. Generated Engineering Artifacts

Each successful sizing export generates a separate timestamped results directory.

```text
results_v1_4/
└── run_<timestamp>/
    ├── candidates.csv
    ├── ranked_candidates.csv
    ├── candidate_shortlist.csv
    ├── transistor_dimensions.csv
    ├── bias_mirror_handoff.csv
    ├── specification_screen.csv
    ├── decision_and_provenance.json
    └── historical_sg13g2_benchmark.csv
```

These artifacts support reproducible sizing decisions, candidate comparison and analysis, external visualization, engineering handoff, independent verification and future dataset generation for analog design automation research.

The provenance record preserves the selected candidate, configuration and relevant technology-data information.

The historical benchmark is provided for comparison and is not used to modify subsequent sizing predictions.

## 16. Scope and Current Limitations

Scientific transparency is an important part of the project.

The current release:

- Supports a conventional five-transistor OTA with an NMOS input pair and PMOS active load.
- Evaluates a nominal, matched and balanced operating point.
- Uses finite-grid design-space exploration rather than claiming a global optimum.
- Uses first-order bandwidth and slew-rate estimates.
- Requires compatible technology LUTs.
- Does not analytically guarantee phase margin.
- Does not predict manufacturing yield.
- Does not automatically perform transistor-level verification or generate layout.
- Has been benchmarked using IHP SG13G2, rather than independently validated across multiple foundries.

The supplied technology LUTs do not contain the model-reported saturation voltage parameter, VDSS.

Consequently, available drain-source voltage is reported as a headroom indicator and must not be interpreted as actual saturation margin.

Optional VDSS-based screening is supported when compatible technology data are available.

All candidate designs require independent transistor-level and statistical verification before physical implementation or manufacturing.

## 17. Development Roadmap

### Phase I — Computational Analog Sizing

- [x] Multidimensional gm/Id technology LUT integration
- [x] Technology characterization explorer
- [x] Automatic sizing
- [x] Semi-automatic sizing
- [x] Manual sizing
- [x] Gain feasibility analysis
- [x] CMRR feasibility analysis
- [x] Physically consistent operating-point exploration
- [x] Candidate generation and ranking
- [x] Transistor dimension extraction
- [x] Engineering preference filters
- [x] Reproducible result exports
- [x] Version 1.4 nominal sizing engine

### Phase II — Schematic-Level Verification

- [x] DC operating-point characterization
- [x] Open-loop AC analysis
- [x] Closed-loop AC analysis
- [x] Middlebrook and Tian stability analysis
- [x] Transient response
- [x] Slew-rate characterization
- [x] Settling-time analysis
- [x] Noise characterization
- [x] CMRR
- [x] Positive and negative PSRR
- [x] DC input common-mode range investigation
- [x] Forced-output voltage range investigation

### Phase III — Statistical Characterization

- [ ] CACE characterization templates
- [ ] PVT analysis
- [ ] Monte Carlo mismatch
- [ ] Statistical yield assessment
- [ ] Engineering-driven design refinement

### Phase IV — Physical Implementation

- [ ] Matching-aware transistor placement
- [ ] Analog layout implementation
- [ ] Design Rule Check (DRC)
- [ ] Layout Versus Schematic (LVS)
- [ ] Parasitic extraction (PEX)
- [ ] Post-layout characterization
- [ ] GDSII generation

### Potential Future Research

- [ ] Extension to additional OTA architectures
- [ ] Validation across additional semiconductor technologies
- [ ] Simulation-assisted candidate ranking
- [ ] Physics-informed surrogate models
- [ ] Explainable AI-assisted analog sizing

## 18. Open-Source Ecosystem

AnalogForge builds upon the open-source semiconductor design ecosystem.

| Project | Role |
|---|---|
| [IHP OpenPDK](https://github.com/IHP-GmbH/IHP-Open-PDK) | Semiconductor technology platform |
| [IIC-OSIC-TOOLS](https://github.com/iic-jku/IIC-OSIC-TOOLS) | Open-source IC design environment |
| [Xschem](https://github.com/StefanSchippers/xschem) | Schematic design |
| [Ngspice](https://ngspice.sourceforge.io/) | Transistor-level circuit simulation |
| [CACE](https://github.com/efabless/cace) | Automated circuit characterization |
| [KLayout](https://www.klayout.de/) | Physical implementation |
| [Python](https://www.python.org/) | Computational framework |
| [SciPy](https://scipy.org/) | Numerical interpolation and computation |
| [Jupyter](https://jupyter.org/) | Interactive engineering environment |

## 19. References and Acknowledgments

This work is inspired by the systematic gm/Id design methodology, open-source semiconductor technology development and the broader research community working towards accessible analog IC design.

Particular acknowledgment is given to:

- Boris Murmann and the gm/Id lookup-table-based analog design methodology.
- Harald Pretl and the Institute for Integrated Circuits at Johannes Kepler University Linz for their contributions to open-source IC design, educational circuit implementations and characterization workflows.
- IHP and the contributors to the SG13G2 OpenPDK.
- The developers and contributors of the open-source EDA ecosystem.

### Recommended Reading

- F. Silveira, D. Flandre and P. G. A. Jespers, *A gm/ID Based Methodology for the Design of CMOS Analog Circuits and Its Application to the Synthesis of a Silicon-on-Insulator Micropower OTA*, IEEE Journal of Solid-State Circuits, 1996.
- P. G. A. Jespers and B. Murmann, *Systematic Design of Analog CMOS Circuits: Using Pre-Computed Lookup Tables*, Cambridge University Press, 2017.

Third-party material remains subject to its respective copyright and licensing terms.

## 20. Contributions and Research Collaboration

AnalogForge is intended to serve as an open engineering and research platform for investigating systematic analog circuit design methodologies.

Contributions and technical discussions are welcome in areas including analog and mixed-signal IC design, gm/Id-based transistor sizing, computational analog design methodologies, semiconductor device modeling, open-source EDA, physics-informed machine learning, analog circuit optimization, statistical verification and technology-portable design frameworks.

Alternative implementations, mathematical improvements, independent validation results and constructive technical criticism are encouraged.

## License

The original contributions to AnalogForge are intended to be released under the Apache License 2.0.

Refer to the `LICENSE` file and individual third-party copyright notices for the applicable licensing terms.

---

## Closing Perspective

Analog IC design is not simply a problem of finding transistor widths and lengths.

It is a problem of understanding physical constraints, navigating competing specifications and making informed engineering decisions within a multidimensional design space.

AnalogForge represents an effort to make that process computationally accessible, interpretable, reproducible and extensible.

**From specifications to transistors. From individual solutions to engineering design spaces.**

**Automate the mathematics. Preserve the engineering judgment.**
