# MatPhaseBench: A Semantics-Guided Benchmark for Materials Phase Diagram Understanding

# Abstract

Scientific publications contain rich multimodal information, yet constructing reliable benchmarks and evaluating the semantic quality of model-generated interpretations remain challenge for complex scientific images. Materials phase diagrams exemplify this challenge, as they encode phase equilibria, transformations, and thermodynamic relationships that require both visual recognition and domain-specific reasoning. However, existing vision-language models (VLMs) benchmarks provide limited evaluation of such scientific representations.

We introduce **MatPhaseBench**, a benchmark for open-ended materials phase diagram understanding. We develop a two-stage image–text matching strategy that integrates explicit figure references and contextually related discussions from scientific literature. Through expert evaluation and expert-calibrated automated quality assessment, we construct MatPhaseBench-200 and subsequently expanding it to MatPhaseBench-1000. To address the limitations of conventional text similarity metrics in assessing scientific corrections and information coverage, we develop a domain expert-calibrated **Semantic Quality Score (SemQS)**, comprising nine evaluation dimensions across three criteria: Semantic Completeness, Information Consistency, and Visual Content Alignment.

Experiments on 13 representative VLMs reveal substantial challenges in complex scientific image understanding. Fine-grained analysis of four representative models consistently reveals a gap between Visual Content Alignment and Semantic Completeness. Even Claude-Opus-4.8, which achieves the highest mean SemQS of 12.996 out of 18 (72.2%) on MatPhaseBench-1000, exhibits limitations in capturing Reasoning Information Completeness emphasized in literature-derived references. The findings demonstrate the importance of domain-aware benchmark construction and fine-grained semantic evaluation, highlighting the challenges of advancing VLMs from visual recognition toward comprehensive scientific interpretation.

```text
MatPhaseBench/
├── README.md
├── BERTScore_model/
│   └── README.md
├── dataset/
│   ├── SemQS_guidelines.md
│   └── MatPhaseBench-SemDesc/
│       ├── fewshot_images/
│       │   ├── few_shot_1.jpg
│       │   ├── few_shot_2.jpg
│       │   └── few_shot_3.jpg
│       └── task_dataset/
│           ├── matphasebench_200.json
│           ├── matphasebench_800.json
│           └── matphasebench_fewshot.json
├── prompts/
│   ├── SemDesc_task_prompt.yaml
│   └── semantic_quality_score.yaml
├── scripts/
│   ├── run_SemDesc_task.sh
│   └── run_SemDesc_task_evaluation.sh
└── src/
    ├── llm_service.py
    ├── model_params.yaml
    ├── phase_diagram_understanding_task/
    │   └── obtain_SemDesc_task_result.py
    ├── task_evaluation/
    │   ├── SemDesc_task_evaluation.py
    │   ├── evaluation_metrics.py
    │   ├── llm_as_judge.py
    │   └── vlm_json_parsing.py
    └── utils.py
```



## Environment

Python ≥ 3.10.

```bash
pip install tqdm pyyaml rouge-score bert-score json-repair scikit-learn
```

The BERTScore backbone is not shipped; see [`BERTScore_model/README.md`](BERTScore_model/README.md) to download `xlnet-large-cased`.

## Data

Due to copyright restrictions, the public data release is limited to the sample metadata and corresponding ground-truth descriptions in the three JSON files below, together with the three phase diagram images used as few-shot examples.

| File | Instances | Referenced Images |
|---|---|---|
| `task_dataset/matphasebench_200.json` | 200 | `phase_0001` – `phase_0200` |
| `task_dataset/matphasebench_800.json` | 800 | `phase_0201` – `phase_1000` |
| `task_dataset/matphasebench_fewshot.json` | 3 | `few_shot_1` – `few_shot_3` |

All three JSON files share the same record fields.

| Field | Meaning |
|---|---|
| `sample_id` | Integer identifier for the sample within its file. |
| `img_path` | Path to the phase diagram image. The evaluation files use filenames under `phase_images/`. The few-shot file uses paths relative to `dataset/MatPhaseBench-SemDesc/`. |
| `literature_doi` | DOI of the publication that contains the phase diagram. |
| `sample_title` | Figure caption from the source publication. |
| `associative_matching_result` | Object whose `two_stage_llm_integration` field contains the literature-derived reference description. |
| `dimension_multi_classification` | Object whose `labels` field lists the semantic dimensions covered by the reference description. |



## Run

Both scripts are configured through the variables at the top of each file. Fill in the required blank settings before running.

[Model settings](src/model_params.yaml) define the model ID, backend, thinking mode, temperature, and top-p for both inference and LLM-as-Judge. Select an entry by its exact `model` value using `--model-id` for inference or `--llm-model-id` for judging. Edit the YAML to change these settings and start a new process to load them.

### 1. Inference — `scripts/run_SemDesc_task.sh`

| Variable | Meaning |
|---|---|
| `INPUT_LIST` | defaults to both evaluation splits. Keep one entry to run a single split |
| `OUTPUT_DIR` | directory for the prediction JSON |
| `MODEL_ID` | exact model ID from `src/model_params.yaml`, e.g. `claude-opus-4-8` |
| `<BACKEND>_BASE_URL` | optional endpoint override for `local`, `dashscope`, or `tencent` |
| `MAX_WORKERS` | number of concurrent requests |

API keys come from the environment and are never written into the script: `LOCAL_API_KEY`, `DASHSCOPE_API_KEY`, `JIEKOU_API_KEY`, `ZHIPU_API_KEY`, `TENCENT_API_KEY`.

```bash
export JIEKOU_API_KEY="<your-key>"
# Set MODEL_ID="claude-opus-4-8" and fill OUTPUT_DIR and MAX_WORKERS.
bash scripts/run_SemDesc_task.sh
```

`DESCRIPTION_MODE` selects the prompting strategy: `specified_dimension` | `unlimited_description` (default) | `one_shot_description` | `three_shot_description`.

One-shot mode uses the first example image in `matphasebench_fewshot.json`. Three-shot mode uses all three. The evaluator reads the reference descriptions from the prediction JSON generated by the inference script.

### 2. Evaluation — `scripts/run_SemDesc_task_evaluation.sh`

| Variable | Meaning |
|---|---|
| `TEST_MODEL` | name of the model that produced the predictions, checked for a non-empty value at startup |
| `PREDICTION_FILES` | array of paths to the prediction JSON files to score |
| `OUTPUT` | metrics output file |
| `METRIC_MODE` | `traditional` / `llm_as_judge` (default) / `numerical_prediction_error` / `multi_label_recall_error` |
| `LLM_MODEL_ID` | judge model ID from `src/model_params.yaml`, required when `METRIC_MODE=llm_as_judge` |

Optional environment variables: `CONDA_ENV` (conda env to activate), `CUDA_VISIBLE_DEVICES` (default `0`), `BERTSCORE_DEVICE` (default `cuda:0`), `LLM_API_KEY` (judge key).

```bash
export LLM_API_KEY="<your-key>"
# Fill TEST_MODEL, PREDICTION_FILES, OUTPUT, and LLM_MODEL_ID.
bash scripts/run_SemDesc_task_evaluation.sh
```

`traditional` reports Recall and F1 for ROUGE-1, ROUGE-L, and XLNet BERTScore.

For `sample_details`, call the Python evaluator directly and pass the sample IDs to score.

```bash
python src/task_evaluation/SemDesc_task_evaluation.py \
  --metric-mode sample_details \
  --prediction "/path/to/predictions.json" \
  --sample-ids 1 2 \
  --output "/path/to/sample_details.json"
```

Domain experts used the [Semantic Quality Score (SemQS) annotation guidelines](dataset/SemQS_guidelines.md) to score model-generated phase diagram descriptions during manual annotation. The guidelines describe the nine scoring dimensions, the 0-to-2 scoring scale, and examples of when to deduct points.

For automated evaluation, `llm_as_judge` applies the nine SemQS scoring dimensions in `prompts/semantic_quality_score.yaml` across Semantic Completeness, Information Consistency, and Visual Content Alignment. The five entries in `DIMENSION_LABELS` are dataset semantic labels used for dimension-level aggregation.

To resume an interrupted judge run, rerun with the same prediction files and output path so the evaluator can read the existing `.partial.json` checkpoint. To score failed or skipped samples again after a run has produced a metrics file, set `LLM_REPROCESS_FAILED=true` and point `LLM_REPROCESS_FAILED_FROM` at that file. Keep the previous detailed `.prompt_records.json` file at the configured judge detail output path.

## BERTScore backbone

`BERTScore_model/xlnet-large-cased` is not included. See [`BERTScore_model/README.md`](BERTScore_model/README.md) for the official download path.
