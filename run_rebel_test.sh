#!/bin/bash

# Target Alignment with Refinement for REBEL dataset (test with 100 samples)
# This script runs EDC with target alignment and refinement on the rebel_test_100 dataset

# Set your OpenAI API key
# export OPENAI_KEY="your-openai-api-key-here"

uv run --env-file .env python run.py \
    --oie_llm gpt-4.1-nano \
    --oie_few_shot_example_file_path ./few_shot_examples/rebel/oie_few_shot_examples.txt \
    --sd_llm gpt-4.1-nano \
    --sd_few_shot_example_file_path ./few_shot_examples/rebel/sd_few_shot_examples.txt \
    --sc_llm gpt-4.1-nano \
    --sc_embedder intfloat/e5-mistral-7b-instruct \
    --input_text_file_path ./datasets/rebel_test_100.txt \
    --target_schema_path ./schemas/rebel_schema.csv \
    --sr_embedder intfloat/e5-mistral-7b-instruct \
    --oie_refine_few_shot_example_file_path ./few_shot_examples/rebel/oie_few_shot_refine_examples.txt \
    --ee_llm gpt-4.1-nano \
    --ee_few_shot_example_file_path ./few_shot_examples/rebel/ee_few_shot_examples.txt \
    --refinement_iterations 1 \
    --output_dir ./output/rebel_test_100_target_alignment_with_refinement
