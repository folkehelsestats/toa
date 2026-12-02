# Analysis for 2025 Data

This folder contains all analyses and reporting code for **Rusundersøkelsen 2025**.

## Prerequisites

- R (latest supported version)
- Quarto
- Required R packages (see project dependencies)

Verify your installation:

```bash
quarto check
```

## Setup

Shared datasets, functions, and configuration should be defined in:

```text
report/setup.R
```

Since each `.qmd` file runs in its own R session, any shared objects must be loaded by sourcing `setup.R` within the document.

## Build

Render the report from this directory:

```bash
quarto render
```

The working directory during rendering is the location of:

```text
report/index.qmd
```

## Project Structure

- `report/` – Quarto documents and report content.
- `report/setup.R` – Shared data loading and helper functions.
- `scripts/panel/` – Analyses of longitudinal (panel) data.
- `scripts/vintage/` – Analyses of the current year's dataset.

## Output

Rendering is controlled by `_quarto.yml`. The generated website is written to the directory specified by:

```yaml
project:
  type: website
  output-dir: ../../../docs/reports/2026
```
