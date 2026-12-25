#!/usr/bin/env bash
set -euo pipefail
export MODEL="${MODEL:-Qwen/Qwen3-0.6B}"
export GPU_MEM="${GPU_MEM:-0.3}"


python3 -c '
import os 
from vllm import LLM
if __name__ == "__main__":
        llm = LLM(os.environ["MODEL"],
                  gpu_memory_utilization=float(os.environ["GPU_MEM"]),
                  max_model_len=2048)
        print(llm.generate("Hello")[0].outputs[0].text)
'
