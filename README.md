# BUSCO Analysis on Reference

This project provides a reproducible pipeline for running BUSCO (Benchmarking Universal Single-Copy Orthologs) analysis on a reference genome using a SLURM cluster and the [pixi](https://prefix.dev/docs/pixi/) environment manager.

## Overview
- **BUSCO** is used to assess genome assembly and annotation completeness.
- The pipeline is configured for Medicago truncatula (A17v5) using the `fabales_odb10` lineage dataset.
- All dependencies are managed via `pixi` for reproducibility.

## Why did I make this?
The BUSCO scores for Medicago truncatula (A17v5) were calculated with a less precise [BUSCO database](https://busco.ezlab.org/v5/data/lineages/fabales_odb10/), so I created this script to run BUSCO on the reference genome and obtain the scores.

## Prerequisites
- Access to a SLURM-based HPC cluster
- [pixi](https://pixi.sh/latest/installation/) installed and available in your `PATH`
- The input genome FASTA file accessible at the specified path (see below)

## Setup
1. **Clone or copy this repository/directory.**
2. **Install dependencies with pixi:**
   ```bash
   pixi install
   ```
   This will create a reproducible environment with BUSCO and all required tools.

## Configuration
- Edit `run_busco.sh` to adjust:
  - `GENOME_FILE`: Path to your input genome FASTA file
  - `LINEAGE`: BUSCO lineage dataset (default: `fabales_odb10`)
  - `OUTPUT_NAME`: Name for the BUSCO output directory
  - SLURM resource requests (CPUs, memory, partition, etc.)

## Running the Analysis
Submit the job to SLURM:
```bash
pixi run start
```

The script will:
- Check for `pixi` in your environment
- Run BUSCO with the specified parameters
- Output results to the directory named by `OUTPUT_NAME`

## Output
- BUSCO results will be in a directory named after `OUTPUT_NAME` (e.g., `busco_medicago_truncatula_A17v5`)
- Standard output and error logs: `busco_medicago_<jobid>.out` and `busco_medicago_<jobid>.err`

## Troubleshooting
- If you see `pixi could not be found`, ensure pixi is installed and in your `PATH`.
- If the genome file or lineage dataset is missing, check the paths and BUSCO documentation.
- For more BUSCO options, see [BUSCO documentation](https://busco.ezlab.org/).

## References
- [BUSCO](https://busco.ezlab.org/)
- [pixi](https://pixi.sh/latest/)

---

*For questions or issues, contact me at raphael.ribes@gmail.com.*

