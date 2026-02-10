# Gastric Biopsy CV Research Roadmap

## Target

Deliver one strong SCI paper with robust experiments, clinical relevance,
and reproducibility-oriented engineering.

## Phase 1: Data Governance and Problem Definition (Week 1-2)

- Define task type: detection/segmentation/classification for biopsy tissue.
- Lock annotation schema and class taxonomy with pathology collaborators.
- Split dataset by patient-level isolation to avoid leakage.
- Define ethics/privacy protocol and de-identification checks.

## Phase 2: Baseline Reproduction (Week 2-4)

- Reproduce DEIM baseline with fixed seeds and deterministic settings.
- Report core metrics: mAP, sensitivity, specificity, F1, confidence intervals.
- Build failure-case panel (false positives/false negatives by subtype).

## Phase 3: Method Innovation and Ablation (Week 4-8)

- Introduce at least one pathology-specific module or training strategy.
- Conduct controlled ablations (single variable per run).
- Perform external validation and cross-center robustness checks if possible.

## Phase 4: Manuscript Packaging (Week 8-10)

- Produce publication-grade figures and tables.
- Link every major claim to a dedicated experiment ID.
- Draft limitation section and clinical deployment constraints.
- Prepare supplementary reproducibility package.

## Quality Gates

- No undocumented experiment can be cited in the manuscript.
- No data-leakage risk in train/val/test split.
- Every headline metric has confidence intervals and significance testing.
