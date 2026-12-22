# CDISC pilot trial reanalysis: R, SAS and a two-agent data review

**Status: work in progress.** The walkthrough notebook covers the first two steps. The rest of the code and the write-up will follow.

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

## Walkthrough notebook

[`walkthrough.ipynb`](walkthrough.ipynb) goes through the first two steps in order: what the CDISC data files contain (following one patient through them), the rebuild of the analysis data, and the R analyses, each shown next to the value printed in the study report. Python handles the data and the figures, and the statistical models run in R through rpy2.

To run it, from the repository root:

```
bash scripts/download_data.sh                                     # fetch the public data into data/raw
pip install -r requirements.txt                                   # python packages
Rscript -e 'install.packages(c("emmeans", "mmrm", "survival"))'   # r packages
jupyter execute walkthrough.ipynb                                 # or open it in jupyter
```

## Data and attribution

The data is the CDISC SDTM/ADaM Pilot Project dataset, provided by CDISC at https://github.com/cdisc-org/sdtm-adam-pilot-project under the terms in that repository. It is de-identified legacy trial data released for teaching and testing. The data files are not stored in this repository (the download script fetches them) and are never modified. The walkthrough notebook shows a few example rows to explain the data structure. Planted errors go only in derived copies.
