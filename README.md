# Fatigue and cognitive symptoms after repeated Omicron infections in vaccinated adults: analysis code

[![DOI](https://zenodo.org/badge/1479098903.svg)](https://zenodo.org/badge/latestdoi/1479098903)

Gunhild Alvik Nyborg, Richard Aubrey White, Anders B. Nygaard, Lina S. H. El Rasheed and Arne Søraas. Oslo University Hospital and the Norwegian Institute of Public Health.

## The study

The study estimates how repeated SARS-CoV-2 infections in the Omicron era affect persistent fatigue, memory problems and concentration problems. It is a prospective, population-based cohort study in the Norwegian Corona Cohort.

- **Participants:** 68,867 non-hospitalized adults with two or more vaccine doses, who answered the fifth (F5, 2022–2023) and the sixth (F6, from 2024) questionnaire.
- **Exposure:** the number of self-reported SARS-CoV-2 infections at F5 and at F6. The two counts give each participant an infection trajectory.
- **Outcomes:** fatigue, memory problems and concentration problems in the past 3 weeks, reported at F6, and the 13 items of the Everyday Memory Questionnaire-Revised (EMQ-R).
- **Effect per infection:** linear probability models give the difference in symptom prevalence for each additional infection, adjusted for symptoms at F5.
- **Negative control:** the same model applied to symptoms at F5, before the new infections, estimates the bias of the main estimate.
- **Attributable fraction:** the share of symptom prevalence attributable to infection, age- and sex-standardized to the Norwegian adult population.
- **Missing data:** multiple imputation by chained equations, with 20 imputed data sets.

## The code

`Run.R` is the complete analysis in one file. It reads the data, builds the cohorts, fits the models and writes the numbers, tables and figures of the manuscript. It uses the R package pbn for the structure of the analysis.

## Running the code

1. In `Run.R`, replace `path/to/project` with the folder for the results.
2. Replace `path/to/data` with the folder that holds the data file.
3. Start R with the packages below installed, and run `Run.R` from the top to the end.

## Data availability

Individual-level data from the Norwegian Corona Cohort cannot be shared publicly, because they contain sensitive health information and are protected by the General Data Protection Regulation and the conditions of the ethics approval. Researchers can apply for access to de-identified data by contacting the corresponding author, Gunhild Alvik Nyborg. Access requires approval from the Regional Committees for Medical and Health Research Ethics and a data processing agreement with Oslo University Hospital. Analyses must be run in TSD (Services for Sensitive Data, University of Oslo). Linked data from MSIS and SYSVAK are held by the Norwegian Institute of Public Health and require separate approval. Population data are publicly available from Statistics Norway (table 07459).

## Licence

The code is released under the MIT License. See `LICENSE`.

## Software environment

The environment on TSD, as the run of 6 December 2026 recorded it. The packages are the 76 that the run loaded.

| Component | Version |
|---|---|
| R | 4.4.1 (2024-06-14 ucrt) |
| Platform | x86_64-w64-mingw32/x64 |
| Operating system | Windows Server 2019 x64 (build 17763) |
| backports | 1.5.0 |
| boot | 1.3-30 |
| broom | 1.0.6 |
| checkmate | 2.3.1 |
| cli | 3.6.3 |
| codetools | 0.2-20 |
| cohort | 2026.11.18 |
| colorspace | 2.1-0 |
| crayon | 1.5.3 |
| data.table | 1.18.2.1 |
| digest | 0.6.36 |
| dplyr | 1.1.4 |
| fansi | 1.0.6 |
| forcats | 1.0.0 |
| foreach | 1.5.2 |
| generics | 0.1.3 |
| ggplot2 | 3.5.1 |
| glmnet | 4.1-8 |
| glue | 1.7.0 |
| gtable | 0.3.5 |
| haven | 2.5.4 |
| hms | 1.1.3 |
| insight | 1.5.1 |
| iterators | 1.0.14 |
| janitor | 2.2.1 |
| jomo | 2.7-6 |
| lattice | 0.22-6 |
| lifecycle | 1.0.4 |
| lme4 | 1.1-35.5 |
| lubridate | 1.9.3 |
| magrittr | 2.0.3 |
| marginaleffects | 0.32.0 |
| MASS | 7.3-61 |
| Matrix | 1.7-0 |
| mgcv | 1.9-1 |
| mice | 3.16.0 |
| minqa | 1.2.7 |
| mitml | 0.4-5 |
| munsell | 0.5.1 |
| nlme | 3.1-164 |
| nloptr | 2.1.1 |
| nnet | 7.3-19 |
| org | 2026.12.01 |
| pan | 1.9 |
| pbmcapply | 1.5.1 |
| pbn | 2026.12.20 |
| pillar | 1.9.0 |
| pkgconfig | 2.0.3 |
| plnr | 2026.11.19 |
| prettyunits | 1.2.0 |
| progress | 1.2.3 |
| progressr | 0.14.0 |
| purrr | 1.0.2 |
| qs | 0.26.3 |
| qs2 | 0.2.0 |
| R6 | 2.5.1 |
| RApiSerialize | 0.1.3 |
| Rcpp | 1.0.12 |
| RcppParallel | 5.1.11-2 |
| rlang | 1.1.4 |
| rpart | 4.1.23 |
| rstudioapi | 0.16.0 |
| scales | 1.3.0 |
| shape | 1.4.6.1 |
| snakecase | 0.11.1 |
| stringfish | 0.19.0 |
| stringi | 1.8.4 |
| stringr | 1.5.1 |
| survival | 3.7-0 |
| tibble | 3.2.1 |
| tidyr | 1.3.1 |
| tidyselect | 1.2.1 |
| timechange | 0.3.0 |
| utf8 | 1.2.4 |
| vctrs | 0.6.5 |
| withr | 3.0.0 |
