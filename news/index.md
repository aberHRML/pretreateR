# Changelog

## pretreateR (development version)

- Rename the package to `pretreateR` and update package references,
  installation instructions, documentation and repository links.
- Restrict the package to metabolomics data pre-treatment and its
  diagnostics.
- Remove modelling, feature selection and correlation APIs, model
  classes, result slots, parameter sections, dependencies and
  documentation. This is a breaking change; saved objects with removed
  slots must be recreated.
- Retain random forest imputation through missForest, PCA diagnostics,
  data containers, sample metadata utilities and reusable pre-treatment
  routines.
- Reject unsupported analysis sections in YAML parameter files.
