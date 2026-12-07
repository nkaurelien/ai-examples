---
tags: ai, rag, llamaindex, openai, gradio, laborlaw, legacy
---

# Labor Law Chatbot (LlamaIndex)

Chatbot sur le droit du travail : `chatbot_retrain.py` construit l'index, `chatbot.py` l'interroge via Gradio.

> ⚠️ **Legacy** : `llama-index==0.5.6` / `openai<1`. L'index versionné `laborlaw_index.json` n'est **pas lisible** par `llama-index` 0.5.6 (`KeyError: 'docs'`) : il faut le reconstruire (appels payants). Le modèle par défaut de `.env.example` (`text-davinci-003`) est retiré : utiliser un modèle de chat actuel. Projet proche de `../rag-llamaindex-gradio-openai/`.

## Démarrage rapide

```bash
cp .env.example .env              # OPENAI_API_KEY, OPENAI_API_MODEL, KNOWLEDGE_BASE_PATH, INPUT_INDEX
uv sync
uv run python chatbot_retrain.py  # construit l'index (payant)
uv run python chatbot.py          # interface Gradio
```
