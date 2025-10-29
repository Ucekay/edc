#!/bin/bash

# OpenAI APIでexampleデータセットを実行するシンプルなスクリプト

echo "Running Example Dataset with OpenAI API..."

# OpenAI APIキーの確認
if [ -z "$OPENAI_KEY" ]; then
    echo "Error: OPENAI_KEY is not set!"
    echo "Please run: export OPENAI_KEY='your-api-key'"
    exit 1
fi

uv run python run.py \
    --oie_llm gpt-4.1-nano \
    --sd_llm gpt-4.1-nano \
    --sc_llm gpt-4.1-nano \
    --ee_llm gpt-4.1-nano \
    --sc_embedder intfloat/e5-mistral-7b-instruct \
    --output_dir ./output/example_target_alignment_gpt4_1_nano \

echo "Example dataset execution completed!"
