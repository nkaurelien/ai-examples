---
tags: ai, rag, llamaindex, openai, gradio, legacy
---

# RAG LlamaIndex + OpenAI + Gradio

Indexe un dossier de documents (`KNOWLEDGE_BASE_PATH`) avec LlamaIndex et l'interroge via une interface Gradio.

> ⚠️ **Legacy** : `llama-index==0.5.6`, `langchain==0.0.148`, `openai<1`, `gradio<4` sont épinglés pour que le code s'importe. **Le lancement reconstruit l'index embeddings à chaque fois (appels payants)** et `iface.launch(share=True)` publie l'interface sur Internet : à corriger avant usage (voir `REVIEW.md`, constat C2).

## Démarrage rapide

```bash
cp .env.example .env     # OPENAI_API_KEY, KNOWLEDGE_BASE_PATH (ex. ./content), INPUT_INDEX
uv sync
uv run python run.py
```

Le notebook `run.ipynb` reprend les mêmes étapes (`uv run --with jupyter jupyter lab`).
