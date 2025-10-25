#!/bin/bash

# OpenAI APIを使用するTarget Alignmentスクリプト

echo "Running Target Alignment with OpenAI API..."

# OpenAI APIキーの確認
if [ -z "$OPENAI_API_KEY" ]; then
    echo "Error: OPENAI_API_KEY is not set!"
    echo "Please run: export OPENAI_API_KEY='your-api-key'"
    exit 1
fi

uv run python run.py \
    --oie_llm gpt-3.5-turbo \
    --oie_few_shot_example_file_path ./few_shot_examples/rebel/oie_few_shot_examples.txt \
    --sd_llm gpt-3.5-turbo \
    --sd_few_shot_example_file_path ./few_shot_examples/rebel/sd_few_shot_examples.txt \
    --sc_llm gpt-3.5-turbo \
    --sc_embedder intfloat/e5-mistral-7b-instruct \
    --input_text_file_path ./datasets/rebel.txt \
    --target_schema_path ./schemas/rebel_schema.csv \
    --oie_refine_few_shot_example_file_path ./few_shot_examples/rebel/oie_few_shot_refine_examples.txt \
    --ee_llm gpt-3.5-turbo \
    --ee_few_shot_example_file_path ./few_shot_examples/rebel/ee_few_shot_examples.txt \
    --refinement_iterations 3 \
    --sr_embedder intfloat/e5-mistral-7b-instruct \
    --output_dir ./output/rebel_target_alignment_openai

echo "OpenAI Target Alignment completed!"
