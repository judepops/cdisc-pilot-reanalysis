# CDISC pilot trial reanalysis: R, SAS and a two-agent data review

**Status: work in progress. Code and write-up will follow.**

## What this is

A reanalysis of a public phase 2 clinical trial (the CDISC pilot study, CDISCPILOT01: xanomeline skin patches against placebo in 254 patients with mild to moderate Alzheimer's disease). The trial's answers are already published, so the aim is to show the work can be reproduced, understood and checked, not to find anything new about the drug.

## Plan

![Project plan: rebuild, analyse in R, repeat in SAS, two-agent data review, write up](figures/project_schematic.png)

Top: statistical analysis (steps 1 to 3). Bottom: data review (step 4). Right: write-up (step 5).

<sub>Vector version: [PDF](figures/project_schematic.pdf) · [SVG](figures/project_schematic.svg)</sub>

1. **Rebuild** the analysis-ready datasets from the raw data and check them against the official ones.
2. **Analyse in R**: ANCOVA, a mixed model for repeated measures (MMRM), Kaplan-Meier and a Cox model, compared with the published study report.
3. **Repeat in SAS**: run the same analyses in SAS and compare R, SAS and the published values, explaining where the two languages differ by default.
4. **Test a two-agent data review**: a reviewer and an independent verifier look for errors deliberately planted in copies of the derived data. They are scored against ordinary scripted checks on errors caught, false alarms on clean data and cost.
5. **Write up**: one concordance table, one evaluation table and a short summary, with every number traceable to a script.

## Data and attribution

The data is the CDISC SDTM/ADaM Pilot Project dataset, provided by CDISC at https://github.com/cdisc-org/sdtm-adam-pilot-project under the terms in that repository. It is de-identified legacy trial data released for teaching and testing. No data is stored here, and the source files are not modified. Planted errors go only in derived copies.

## Limits

This is a learning project on a widely used teaching dataset. It makes no new claim about the drug and is not clinical trial work experience.
