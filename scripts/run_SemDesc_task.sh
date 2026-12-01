#!/usr/bin/env bash
# Generate phase diagram descriptions for the SemDesc task.
#
# Usage: bash scripts/run_SemDesc_task.sh
set -e

# Optional: name of the conda environment to activate before running.
if [ -n "${CONDA_ENV:-}" ]; then
  eval "$(conda shell.bash hook)"
  conda activate "${CONDA_ENV}"
fi

# Repository root, resolved from the location of this script.
PROJECT_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

# Evaluation splits. Remove either entry to run just one split.
TASK_DATASET_DIR="${PROJECT_ROOT}/dataset/MatPhaseBench-SemDesc/task_dataset"
INPUT_LIST=(
  "${TASK_DATASET_DIR}/matphasebench_200.json"
  "${TASK_DATASET_DIR}/matphasebench_800.json"
)

# Directory where the prediction JSON files are written.
OUTPUT_DIR=""

# Directory holding the phase diagram images referenced by the img_path field.
IMG_BASE_DIR="${PROJECT_ROOT}/dataset/MatPhaseBench-SemDesc/phase_images"

# Model ID listed in src/model_params.yaml. Required.
MODEL_ID=""

# Optional endpoint overrides for the selected backend.
LOCAL_BASE_URL=""
DASHSCOPE_BASE_URL=""
TENCENT_BASE_URL=""

# Number of concurrent requests.
MAX_WORKERS=""

# Re-run samples whose previous output could not be parsed.
REPROCESS_ABNORMAL="false"

# Description mode: specified_dimension | unlimited_description |
# one_shot_description | three_shot_description.
DESCRIPTION_MODE="unlimited_description"

REPROCESS_ABNORMAL_ARGS=()
if [[ "${REPROCESS_ABNORMAL}" == "true" ]]; then
  REPROCESS_ABNORMAL_ARGS=(--reprocess-abnormal)
fi

if [[ -z "${MODEL_ID}" ]]; then
  echo "MODEL_ID must match a model in src/model_params.yaml." >&2
  exit 1
fi

ARGS=(
  --input "${INPUT_LIST[@]}"                  # input task files
  --output-dir "${OUTPUT_DIR}"                # prediction output directory
  --img-base-dir "${IMG_BASE_DIR}"            # image directory
  --model-id "${MODEL_ID}"                    # YAML entry selector
  --local-base-url "${LOCAL_BASE_URL}"
  --dashscope-base-url "${DASHSCOPE_BASE_URL}"
  --tencent-base-url "${TENCENT_BASE_URL}"
  --save-interval 1                           # flush predictions every N samples
  --max-workers "${MAX_WORKERS}"              # concurrent requests
  --description-mode "${DESCRIPTION_MODE}"    # description mode
  "${REPROCESS_ABNORMAL_ARGS[@]}"             # optional reprocess flag
)

python "${PROJECT_ROOT}/src/phase_diagram_understanding_task/obtain_SemDesc_task_result.py" \
  "${ARGS[@]}"
