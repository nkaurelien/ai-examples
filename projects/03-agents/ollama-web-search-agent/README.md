---
tags: ai, agents, langchain, react, duckduckgo, ollama, streamlit
---

# Ollama Web Search Agent

Agent ReAct LangChain qui peut chercher sur le web (DuckDuckGo) avant de répondre, avec un LLM local Ollama et une interface Streamlit.

## Démarrage rapide

```bash
docker compose up -d
docker exec -it ollama ollama pull llama3.2
cp .env.example .env       # OLLAMA_MODEL
uv sync
uv run streamlit run app.py
```

Cocher « check internet? » active l'agent et l'outil de recherche ; sinon le modèle répond seul.

> Les résultats web sont injectés dans le prompt : un site peut tenter une injection de prompt. `initialize_agent` est déprécié : la suite logique est une migration vers LangGraph (`create_react_agent`).
