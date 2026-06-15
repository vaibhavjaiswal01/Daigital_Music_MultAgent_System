"""Local Hugging Face chat model loader.

This module loads a small open-source instruct model and wraps it with
LangChain's HuggingFace chat adapter. It prefers Apple Silicon MPS acceleration
when available, falling back to CPU otherwise.
"""

from __future__ import annotations

import torch
from langchain_huggingface import ChatHuggingFace, HuggingFacePipeline
from transformers import AutoModelForCausalLM, AutoTokenizer, pipeline

from config.settings import Settings


# Load tokenizer/model/pipeline and expose a LangChain chat model.
# The returned object is what agents use for reasoning and tool selection.
def load_chat_model(settings: Settings):
    """Load a small local Hugging Face chat model for LangChain/LangGraph."""
    use_mps = torch.backends.mps.is_available()
    dtype = torch.float16 if use_mps else torch.float32
    print(f"Loading {settings.model_id} on {'MPS' if use_mps else 'CPU'}...")

    tokenizer = AutoTokenizer.from_pretrained(settings.model_id, token=settings.hf_token)
    model = AutoModelForCausalLM.from_pretrained(
        settings.model_id,
        token=settings.hf_token,
        dtype=dtype,
        low_cpu_mem_usage=True,
    )

    if use_mps:
        model = model.to("mps")

    text_generation_pipeline = pipeline(
        "text-generation",
        model=model,
        tokenizer=tokenizer,
        device="mps" if use_mps else -1,
        max_new_tokens=settings.max_new_tokens,
        do_sample=False,
        return_full_text=False,
    )

    hf_llm = HuggingFacePipeline(pipeline=text_generation_pipeline)
    llm = ChatHuggingFace(llm=hf_llm, tokenizer=tokenizer)
    print("Model loaded.")
    return llm
