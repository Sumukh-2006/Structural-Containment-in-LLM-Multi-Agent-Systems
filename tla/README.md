# Runtime FVS Formal Verification — Replication Guide

This guide documents the environment, parameters, and procedure required to reproduce the formal verification results for the Runtime FVS (Runtime Feedback Vertex Set) Containment Protocol model.

---

## Environment

- **Java VM**: OpenJDK Runtime Environment Temurin-25.0.3+9 (LTS) or higher
- **TLC Model Checker**: the 1.8.0 release line (first run with TLC2 Version 2026.05.26.235334, rev: 4ba7d88). The older 1.7.4 release does not finish on this specification.
- **Java Classpath**: `specs/tla2tools.jar`. The script downloads it on the first run from the [TLA+ releases](https://github.com/tlaplus/tlaplus/releases/tag/v1.8.0)
- **Execution Script**: Python 3.x (standard library only, no additional dependencies)

---

## Replication Procedure

### 1. Automated Verification (Recommended)

To run protocol verification across all representative topology abstractions (Topologies A, B, C, and D), compile the statistics, and generate the summary reports, run the automated experiment script. It works from any folder; from the project root:

```bash
python tla/specs/run_tlc_experiments.py
```

This automatically rewrites `specs/RuntimeFVS.cfg` for each topology, executes TLC, parses the outputs, and writes to `tla/results/`:

- `formal_verification_results.csv` (CSV format)
- `formal_verification_summary.md` (Markdown format)

If any topology fails, the script shows the TLC output, writes nothing and exits with an error.

### 2. Manual Verification (Single Run)

To manually model-check a specific configuration, run the script once (or download `tla2tools.jar` into `specs/`), navigate to the `specs/` directory, update `RuntimeFVS.cfg` as needed, and execute TLC:

```bash
cd tla/specs
java -cp tla2tools.jar tlc2.TLC RuntimeFVS.tla
```

---

## Observed Model Checking Statistics

| Topology | Agent Set | Boundary Set | Distinct States | Diameter | Result |
| :--- | :--- | :--- | :---: | :---: | :--- |
| **Topology A** | `{"A", "B", "C", "D", "E"}` | `{"E"}` | 29 | 9 | Success, no violations |
| **Topology B** | `{"A", ... "F"}` | `{"F"}` | 55 | 10 | Success, no violations |
| **Topology C** | `{"A", ... "H"}` | `{"H"}` | 98 | 11 | Success, no violations |
| **Topology D** | `{"A", ... "J"}` | `{"J"}` | 225 | 14 | Success, no violations |

These results correspond to Table V in the paper.

---

## Model Parameters & Topology Abstractions

- **`Spec`**: Defined as `Init /\ [][Next]_vars /\ WF_vars(Next)`. Weak fairness is required to satisfy temporal liveness properties.
- **`TopologyType`**: Configured as `"A"`, `"B"`, `"C"`, or `"D"`; conditionally constructs the target graphs in `Init`.
- **`Tau`**: Symbolic FVS size budget. Set to `1` for Topology A and `2` for Topologies B, C, and D.

**Topologies**:

- **Topology A** — single cyclic Runtime SCC (τ = 1), representing the basic feedback configuration.
- **Topology B** — two cyclic Runtime SCCs connected through a bridge (τ = 2), showing containment across disjoint cyclic loops.
- **Topology C** — nested Runtime SCC configuration (τ = 2), representing hierarchical feedback dependencies.
- **Topology D** — cross-linked department cyclic workflows (τ = 2), demonstrating containment in complex cyclic networks.