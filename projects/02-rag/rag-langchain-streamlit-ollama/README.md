---
tags: ai, rag, langchain, faiss, ollama, streamlit, local
---

# RAG local avec Streamlit + Ollama

Interroge le contenu de pages web avec un LLM local (Ollama), des embeddings `nomic-embed-text` et un index FAISS en mémoire.

## Prérequis

- [uv](https://docs.astral.sh/uv/) (installe Python 3.12 automatiquement)
- Docker (ou Ollama installé nativement)

## 1. Démarrer Ollama et télécharger les modèles

```shell
docker compose up -d
docker exec -it ollama ollama pull mistral
docker exec -it ollama ollama pull nomic-embed-text
```

## 2. Installer l'appli

```shell
uv sync
cp .env.example .env   # ajuster les modèles et les domaines autorisés si besoin
```

## 3. Lancer

```shell
uv run streamlit run src/app.py
```

L'appli est ensuite disponible sur http://localhost:8501.

## Sécurité

- Le serveur ne télécharge que des URL `https` dont le domaine figure dans `ALLOWED_HOSTS` (protection SSRF).
- Le contenu des pages est traité comme une donnée : le prompt demande au modèle d'ignorer les instructions qu'il contient. Ce n'est pas une garantie absolue contre l'injection de prompt.
- Ollama est exposé uniquement sur `127.0.0.1`.

## Optionnel : Open WebUI

```shell
docker run -d -p 127.0.0.1:3000:8080 --add-host=host.docker.internal:host-gateway \
  -v open-webui:/app/backend/data --name open-webui --restart always \
  ghcr.io/open-webui/open-webui:main
```
