#!/bin/bash

# Target Alignment実行用スクリプト (gpt-4.1-nano版)
# README.mdに記載のコマンドを元に作成

# .envファイルがあれば読み込む
if [ -f .env ]; then
    echo "Loading environment variables from .env file..."
    export $(cat .env | grep -v '^#' | grep -v '^$' | xargs)
fi

# OpenAI APIキーの確認
if [ -z "$OPENAI_KEY" ]; then
    echo "Error: OPENAI_KEY environment variable is not set."
    echo ""
    echo "Please set your OpenAI API key using one of these methods:"
    echo ""
    echo "1. Create a .env file in this directory:"
    echo "   cp .env.example .env"
    echo "   # Then edit .env and add: OPENAI_KEY=sk-your-api-key-here"
    echo ""
    echo "2. Set as environment variable (Windows PowerShell):"
    echo "   [System.Environment]::SetEnvironmentVariable('OPENAI_KEY', 'sk-your-api-key-here', 'User')"
    echo ""
    echo "3. Or run this script with:"
    echo "   OPENAI_KEY='your-api-key-here' bash $0"
    echo ""
    echo "See SETUP_ENVIRONMENT.md for detailed instructions."
    exit 1
fi

# 設定可能な変数
OIE_LLM="${1:-gpt-4.1-nano}"
DATASET="${2:-rebel}"
SC_EMBEDDER="${3:-intfloat/e5-mistral-7b-instruct}"
SR_ADAPTER_PATH="${4:-}"

# gpt-4.1-nano用の設定
SD_LLM="gpt-4.1-nano"
SC_LLM="gpt-4.1-nano"
EE_LLM="gpt-4.1-nano"

REFINEMENT_ITERATIONS="${5:-1}"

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
    ${REFINEMENT_OPTIONS} \
    --refinement_iterations ${REFINEMENT_ITERATIONS} \
    --output_dir ./output/${DATASET}_target_alignment_with_refinement-1_gpt-4.1-nano

echo "Target Alignment with refinement completed for dataset: ${DATASET}"
echo "Using model: gpt-4.1-naro for all LLM components"
echo "Refinement iterations: ${REFINEMENT_ITERATIONS}"
echo "Output saved to: ./output/${DATASET}_target_alignment_with_refinement-1_gpt-4.1-nano"
