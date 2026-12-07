---
tags: ai, fine-tuning, openai, azure, laborlaw, legacy
---

# OpenAI Fine-tuning — Droit du travail

Fine-tuning d'un modèle OpenAI sur 31 questions/réponses de droit du travail, puis chatbot qui interroge d'abord Azure Question Answering avant OpenAI.

> ⚠️ **Legacy** : SDK `openai` 0.x (`openai.FineTuningJob`, `openai.File`). Le modèle de base `gpt-3.5-turbo-0613` et le modèle fine-tuné qui en dérive sont retirés. **`train.py`, `query.py`, `getinfos.py` et l'interface font des appels payants.**

## Démarrage rapide

Les scripts lisent et écrivent dans `data/` : lancez-les depuis ce dossier.

```bash
cp src/.env.example .env       # OPENAI_API_KEY, clés Azure
uv sync
uv run python src/prepare_training_data.py   # CSV → data/law_data_dialogs.jsonl (local, gratuit)
uv run python src/train.py                   # envoie le fichier et lance le fine-tuning
uv run python src/getinfos.py                # état des jobs → data/infos.json
uv run python src/query.py                   # interroge le modèle fine-tuné
uv run python src/ask_with_azure_qna.py      # interface Gradio Azure QnA + OpenAI
```
