---
title: "AI Examples — Collection de projets IA"
description: "Collection de projets Python autour des LLM : bases des API, RAG, agents, fine-tuning et préparation de données"
tags: ai, llm, rag, agents, fine-tuning, langchain, llamaindex, ollama, openai, uv
lang: fr
---

# AI Examples

Collection de projets Python autour des LLM, rangés par catégories. Chaque projet est **autonome** : son propre `pyproject.toml`, son `uv.lock`, sa version de Python (`.python-version`), son `.env.example` et son README. Les projets qui ont besoin d'Ollama fournissent un `compose.yml`.

## 🏗️ Structure du dépôt

```text
ai-examples/
├── projects/
│   ├── 01-llm-basics/                    # Premiers pas avec les API LLM
│   │   ├── openai-api-basics/            # Chat, traduction, transcription (SDK openai 0.x)
│   │   └── ollama-gradio-chat/           # Chat local Ollama + Gradio
│   ├── 02-rag/                           # Retrieval-Augmented Generation
│   │   ├── rag-langchain-streamlit-ollama/   # RAG web local : LangChain + FAISS + Ollama + Streamlit
│   │   ├── rag-llamaindex-gradio-openai/     # RAG LlamaIndex 0.5 + OpenAI + Gradio (legacy)
│   │   └── laborlaw-chatbot-llamaindex/      # Chatbot droit du travail, LlamaIndex 0.5 (legacy)
│   ├── 03-agents/                        # Agents et outils
│   │   └── ollama-web-search-agent/      # Agent ReAct + recherche DuckDuckGo + Ollama + Streamlit
│   ├── 04-fine-tuning/                   # Entraînement de modèles
│   │   └── openai-finetuning-laborlaw/   # Fine-tuning OpenAI + Azure Question Answering (legacy)
│   └── 05-data-preparation/              # Préparation de corpus
│       └── document-conversion/          # PDF/HTML → HTML, TXT, Markdown, XML, images
├── datasets/                             # Jeux de données (voir l'avertissement ci-dessous)
└── Makefile                              # Commandes communes (uv)
```

## 📋 Projets

| Catégorie | Projet | Stack | LLM | État |
|---|---|---|---|---|
| 01 | [openai-api-basics](projects/01-llm-basics/openai-api-basics/) | openai 0.28 | OpenAI | ⚠️ legacy : modèles `text-davinci-003` retirés |
| 01 | [ollama-gradio-chat](projects/01-llm-basics/ollama-gradio-chat/) | ollama, Gradio 6 | Ollama (local) | ✅ |
| 02 | [rag-langchain-streamlit-ollama](projects/02-rag/rag-langchain-streamlit-ollama/) | LangChain 0.3, FAISS, Streamlit | Ollama (local) | ✅ |
| 02 | [rag-llamaindex-gradio-openai](projects/02-rag/rag-llamaindex-gradio-openai/) | LlamaIndex 0.5, LangChain 0.0.148, Gradio 3 | OpenAI | ⚠️ legacy, à migrer |
| 02 | [laborlaw-chatbot-llamaindex](projects/02-rag/laborlaw-chatbot-llamaindex/) | LlamaIndex 0.5, Gradio 3 | OpenAI | ⚠️ legacy : index à reconstruire |
| 03 | [ollama-web-search-agent](projects/03-agents/ollama-web-search-agent/) | LangChain 0.3 agents, DuckDuckGo | Ollama (local) | ✅ (API d'agent dépréciée) |
| 04 | [openai-finetuning-laborlaw](projects/04-fine-tuning/openai-finetuning-laborlaw/) | openai 0.28, pandas, Gradio | OpenAI + Azure | ⚠️ legacy |
| 05 | [document-conversion](projects/05-data-preparation/document-conversion/) | PyPDF2, pdfquery, markdownify | — | ✅ (outils système requis) |

« Legacy » : le code utilise des API retirées (SDK `openai<1`, `llama-index` 0.5). Les dépendances sont épinglées sur ces anciennes versions pour que le code s'installe et s'importe, mais certains modèles OpenAI appelés n'existent plus.

## 🚀 Démarrage rapide

### Prérequis
- [uv](https://docs.astral.sh/uv/) ≥ 0.5 (il installe lui-même la bonne version de Python)
- Docker + Docker Compose pour les projets Ollama
- Une clé OpenAI pour les projets OpenAI (**ces projets font des appels payants**)

### Lancer un projet

```bash
cd projects/02-rag/rag-langchain-streamlit-ollama
docker compose up -d                 # si le projet a un compose.yml (Ollama)
cp .env.example .env                 # puis compléter
uv sync                              # crée .venv à partir de uv.lock
uv run streamlit run src/app.py      # commande indiquée dans le README du projet
```

### Commandes communes

```bash
make help        # liste des commandes
make list        # liste des projets
make sync-all    # uv sync dans chaque projet
make lock-all    # uv lock dans chaque projet
make lint        # ruff sur tout le dépôt (via uvx)
```

### Ajouter un projet

```bash
mkdir -p projects/03-agents/mon-agent && cd projects/03-agents/mon-agent
uv init --bare --no-workspace --vcs none --python 3.12
uv add langchain-ollama
```

Puis ajouter un `README.md` (avec le front-matter `tags`), un `.env.example`, un `compose.yml` si un service est nécessaire, et une ligne dans le tableau ci-dessus.

## ⚠️ Données

`datasets/faqs_silae*` contient de la documentation client d'un éditeur tiers, protégée par le droit d'auteur. Ce dossier ne doit pas être publié dans un dépôt public sans autorisation. Voir `REVIEW.md` (constat C1).
