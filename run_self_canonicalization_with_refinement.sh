#!/bin/bash

# Self Canonicalization with Iterative Refinement for EDC
# This script runs EDC with self canonicalization and iterative refinement enabled

# Use uv run (no need to activate environment manually)

# Model configurations
OIE_LLM=mistralai/Mistral-7B-Instruct-v0.2
SD_LLM=mistralai/Mistral-7B-Instruct-v0.2
SC_LLM=mistralai/Mistral-7B-Instruct-v0.2
EE_LLM=mistralai/Mistral-7B-Instruct-v0.2
SC_EMBEDDER=intfloat/e5-mistral-7b-instruct

# Dataset configuration
DATASET=example

# Refinement settings
REFINEMENT_ITERATIONS=3  # Number of refinement iterations
SR_EMBEDDER=intfloat/e5-mistral-7b-instruct  # Schema retriever embedder
# Uncomment and set the path if you have a trained schema retriever adapter
# SR_ADAPTER_PATH=/path/to/your/trained/adapter

echo "Running EDC with Self Canonicalization and Iterative Refinement"
echo "Dataset: $DATASET"
echo "Refinement iterations: $REFINEMENT_ITERATIONS"
echo "Models: $OIE_LLM"
echo ""

uv run python run.py \
    --oie_llm $OIE_LLM \
    --oie_few_shot_example_file_path "./few_shot_examples/${DATASET}/oie_few_shot_examples.txt" \
    --sd_llm $SD_LLM \
    --sd_few_shot_example_file_path "./few_shot_examples/${DATASET}/sd_few_shot_examples.txt" \
    --sc_llm $SC_LLM \
    --sc_embedder $SC_EMBEDDER \
    --ee_llm $EE_LLM \
    --ee_few_shot_example_file_path "./few_shot_examples/${DATASET}/ee_few_shot_examples.txt" \
    --oie_refine_few_shot_example_file_path "./few_shot_examples/${DATASET}/oie_few_shot_refine_examples.txt" \
    --sr_embedder $SR_EMBEDDER \
    # --sr_adapter_path $SR_ADAPTER_PATH \
    --input_text_file_path "./datasets/${DATASET}.txt" \
    --enrich_schema \
    --refinement_iterations $REFINEMENT_ITERATIONS \
    --output_dir "./output/${DATASET}_self_canonicalization_with_refinement" \
    --logging_verbose

echo ""
echo "EDC Self Canonicalization with Iterative Refinement completed!"
echo "Output saved to: ./output/${DATASET}_self_canonicalization_with_refinement"
