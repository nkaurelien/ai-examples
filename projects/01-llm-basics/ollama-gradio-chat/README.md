---
tags: ai, llm, ollama, gradio, local
---

# Ollama Gradio Chat

Chat minimal avec un LLM local servi par Ollama, dans une interface Gradio.

## Démarrage rapide

```bash
docker compose up -d                        # Ollama sur 127.0.0.1:11434
docker exec -it ollama ollama pull gemma:7b # modèle utilisé par app.py
uv sync
uv run python app.py                        # http://127.0.0.1:7860
```

Le modèle est défini dans `app.py` (`model = 'gemma:7b'`). Des modèles plus récents comme `gemma3` sont disponibles dans Ollama.
