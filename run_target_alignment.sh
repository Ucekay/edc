#!/bin/bash

# Target Alignment実行用スクリプト
# README.mdに記載のコマンドを元に作成

# 設定可能な変数
OIE_LLM="${1:-google/gemma-3-4b-it-qat-q4_0-unquantized}"
DATASET="${2:-rebel}"
SC_EMBEDDER="${3:-intfloat/e5-mistral-7b-instruct}"
SR_ADAPTER_PATH="${4:-}"
REFINEMENT_ITERATIONS="${5:-3}"

# 必要に応じて変更するパラメータ
SD_LLM="google/gemma-3-4b-it-qat-q4_0-unquantized"
SC_LLM="google/gemma-3-4b-it-qat-q4_0-unquantized"
EE_LLM="google/gemma-3-4b-it-qat-q4_0-unquantized"

# refinementオプションの構築
REFINEMENT_OPTIONS=""
if [ ! -z "$SR_ADAPTER_PATH" ]; then
    REFINEMENT_OPTIONS="--sr_adapter_path $SR_ADAPTER_PATH"
else
    REFINEMENT_OPTIONS="--sr_embedder intfloat/e5-mistral-7b-instruct"
fi

# コマンド実行
uv run python run.py \
    --oie_llm ${OIE_LLM} \
    --oie_few_shot_example_file_path ./few_shot_examples/${DATASET}/oie_few_shot_examples.txt \
    --sd_llm ${SD_LLM} \
    --sd_few_shot_example_file_path ./few_shot_examples/${DATASET}/sd_few_shot_examples.txt \
    --sc_llm ${SC_LLM} \
    --sc_embedder ${SC_EMBEDDER} \
    --input_text_file_path ./datasets/${DATASET}.txt \
    --target_schema_path ./schemas/${DATASET}_schema.csv \
    --oie_refine_few_shot_example_file_path ./few_shot_examples/${DATASET}/oie_few_shot_refine_examples.txt \
    --ee_llm ${EE_LLM} \
    --ee_few_shot_example_file_path ./few_shot_examples/${DATASET}/ee_few_shot_examples.txt \
    --refinement_iterations ${REFINEMENT_ITERATIONS} \
    ${REFINEMENT_OPTIONS} \
    --output_dir ./output/${DATASET}_target_alignment_with_refinement

echo "Target Alignment with refinement completed for dataset: ${DATASET}"
echo "Refinement iterations: ${REFINEMENT_ITERATIONS}"
echo "Output saved to: ./output/${DATASET}_target_alignment_with_refinement"
