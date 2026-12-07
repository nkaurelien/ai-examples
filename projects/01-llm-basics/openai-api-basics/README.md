---
tags: ai, llm, openai, chat, whisper, legacy
---

# OpenAI API Basics

Scripts de découverte de l'API OpenAI : chat completion, traduction, transcription audio.

> ⚠️ **Legacy** : le code utilise le SDK `openai` 0.x (`openai.ChatCompletion`, `openai.Completion`, `openai.Audio`), épinglé sur `openai>=0.28,<1`. Les modèles `text-davinci-003` appelés par `text_translator.py` et `chat_with_attachment.py` sont retirés : ces deux scripts échoueront à l'exécution. **Chaque script fait un appel payant.**

## Démarrage rapide

```bash
cp .env.example .env          # renseigner OPENAI_API_KEY et OPENAI_API_MODEL
uv sync
uv run python chat_completion.py
uv run python speech_to_text.py   # nécessite datasets/audio.mp3 dans ce dossier
```

| Script | Rôle |
|---|---|
| `chat_completion.py` | Conversation multi-tours (`OPENAI_API_MODEL`) |
| `text_translator.py` | Traduction via l'ancienne API Completion |
| `chat_with_attachment.py` | Essai d'envoi de fichier (non fonctionnel) |
| `speech_to_text.py` | Transcription Whisper (`whisper-1`) |

## À faire
Migrer vers `openai>=1` (`client.chat.completions.create`, `client.audio.transcriptions.create`) et des modèles actuels.
