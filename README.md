# GC Biopsy Vision Research Workspace

This repository is initialized for computer vision research on gastric cancer biopsy tissue,
with the explicit goal of producing high-impact SCI publications.

## Current Baseline Assets (Imported)

- `DEIM_2280056729/`: DETR/DEIM-based detection framework (training/inference/config system).
- `pycocoeval-2280056729/`: COCO-style evaluation package used by detection workflows.
- `DEIM.7z`, `pycocoeval.7z`: original compressed snapshots kept for archival reference.

## Workspace Layout

- `DEIM_2280056729/`: baseline model code and configs.
- `pycocoeval-2280056729/`: evaluation package.
- `docs/`: project docs, roadmap, protocol, and experiment templates.
- `data/`: local dataset staging area (not tracked by Git).
- `scripts/`: setup and utility scripts.

## Quick Start

1. Create environment and install dependencies (via `uv`):

   ```bash
   ./scripts/setup_uv_env.sh
   ```

2. Prepare dataset in COCO format under:

   ```text
   data/gastric_biopsy/
     train/images
     train/annotations/instances_train.json
     val/images
     val/annotations/instances_val.json
   ```

3. Run baseline training:

   ```bash
   cd DEIM_2280056729
   source ../.venv/bin/activate
   CUDA_VISIBLE_DEVICES=0 python train.py -c configs/deim/deim_hgnetv2_n_gastric.yml --seed 42
   ```

## Research Documentation

- Initialization record: `docs/PROJECT_INIT.md`
- Publication roadmap: `docs/RESEARCH_ROADMAP.md`
- Data/ethics protocol: `docs/DATA_PROTOCOL.md`
- Experiment tracking template: `docs/EXPERIMENT_LOG_TEMPLATE.md`

## Notes

- Sensitive biomedical data should never be committed to Git.
- Keep model checkpoints, logs, and intermediate outputs outside version control.
- Start each experiment from a documented config + random seed for reproducibility.
