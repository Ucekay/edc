#!/bin/bash

# gpt-4.1-nano評価スクリプト
DATASET="${1:-rebel}"

EDC_OUTPUT="./output/${DATASET}_target_alignment_with_refinement-1_gpt-4.1-nano/iter0/canon_kg.txt"
REFERENCE="./evaluate/references/${DATASET}.txt"

echo "Evaluating gpt-4.1-nano results for ${DATASET}..."
python evaluate/evaluation_script.py --edc_output ${EDC_OUTPUT} --reference ${REFERENCE}
