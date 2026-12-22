#!/usr/bin/env bash
# Download the CDISC pilot study (CDISCPILOT01) files into data/raw/.
# Source: CDISC, https://github.com/cdisc-org/sdtm-adam-pilot-project
# The data is provided by CDISC under the terms in that repository's README.
# Files are never committed to this repository and must not be modified.
#
# Usage: bash scripts/download_data.sh          (core files, about 50 MB)
#        bash scripts/download_data.sh --all    (everything, about 250 MB)
set -euo pipefail

BASE="https://raw.githubusercontent.com/cdisc-org/sdtm-adam-pilot-project/master"
PKG="$BASE/updated-pilot-submission-package/900172/m5"
DS="$PKG/datasets/cdiscpilot01"
OUT="data/raw"

mkdir -p "$OUT/adam" "$OUT/sdtm" "$OUT/docs"

ADAM_CORE="adsl adqsadas adtte adae"
SDTM_CORE="dm qs ds ae ex sv"
ADAM_EXTRA="adqscibc adqsnpix adlbc adlbh adlbhy advs"
SDTM_EXTRA="cm lb mh relrec sc se suppae suppdm suppds supplb ta te ti ts tv vs"

fetch() {  # url, destination
  if [ -s "$2" ]; then
    echo "have   $2"
  else
    echo "fetch  $2"
    curl -fsSL --retry 3 -o "$2" "$1"
  fi
}

for f in $ADAM_CORE; do fetch "$DS/analysis/adam/datasets/$f.xpt" "$OUT/adam/$f.xpt"; done
for f in $SDTM_CORE; do fetch "$DS/tabulations/sdtm/$f.xpt" "$OUT/sdtm/$f.xpt"; done

if [ "${1:-}" = "--all" ]; then
  for f in $ADAM_EXTRA; do fetch "$DS/analysis/adam/datasets/$f.xpt" "$OUT/adam/$f.xpt"; done
  for f in $SDTM_EXTRA; do fetch "$DS/tabulations/sdtm/$f.xpt" "$OUT/sdtm/$f.xpt"; done
fi

# Documents: study report (includes the statistical analysis plan as Appendix 9),
# the analysis data guide and the two data definition files.
fetch "$PKG/53-clin-stud-rep/535-rep-effic-safety-stud/5351-stud-rep-contr/cdiscpilot01/cdiscpilot01.pdf" "$OUT/docs/study_report.pdf"
fetch "$DS/analysis/adam/datasets/dataguide.pdf" "$OUT/docs/adam_dataguide.pdf"
fetch "$DS/analysis/adam/datasets/define.xml" "$OUT/docs/adam_define.xml"
fetch "$DS/tabulations/sdtm/define.xml" "$OUT/docs/sdtm_define.xml"
fetch "$BASE/README.md" "$OUT/docs/CDISC_README_terms_of_use.md"

# Make the raw files read-only so nothing edits them by accident.
chmod -R a-w "$OUT/adam" "$OUT/sdtm" "$OUT/docs" 2>/dev/null || true

echo "Done. Files are in $OUT (gitignored, read-only)."
