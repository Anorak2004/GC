# Data and Ethics Protocol (Gastric Biopsy)

## Scope

This project processes gastric biopsy tissue images for computer vision research.
All dataset handling must satisfy institutional ethics and privacy requirements.

## Mandatory Rules

1. Store raw/private data only in local protected storage.
2. Never commit patient-identifiable data to Git.
3. Keep train/val/test split at patient level.
4. Record data provenance for every experiment.

## Recommended Dataset Layout

```text
data/gastric_biopsy/
  train/
    images/
    annotations/instances_train.json
  val/
    images/
    annotations/instances_val.json
  test/
    images/
    annotations/instances_test.json
```

## Label Quality Control

- Perform double annotation for a subset and compute inter-rater agreement.
- Track difficult/ambiguous regions for focused model error analysis.
- Maintain a versioned annotation changelog.
