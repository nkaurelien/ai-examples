---
tags: ai, data, pdf, html, markdown, abiword, libreoffice
---

# Document Conversion

Scripts de conversion pour préparer des corpus : PDF → HTML/TXT/DOCX (AbiWord, LibreOffice, Aspose), PDF → images, PDF → XML, HTML → Markdown.

## Prérequis système

- `poppler` pour `pdf2image` (`brew install poppler` ou `sudo apt install poppler-utils`)
- AbiWord ou LibreOffice selon le script (voir [`src/pdfConvert/README.md`](src/pdfConvert/README.md))
- Java pour `tabula-py`

## Démarrage rapide

Les scripts lisent `storage/pdf` et écrivent dans `storage/<format>` : lancez-les depuis ce dossier.

```bash
uv sync                          # uv sync --extra aspose pour Aspose.Words (licence commerciale)
uv run python src/pdfConvert/toImages.py
uv run python src/pdfConvert/toXml.py
uv run python src/pdfConvert/useAbiword.py
uv run python src/htmlConvert/html2markdown.py
```

> `useAbiword.py` et `html2markdown.py` contiennent des chemins d'entrée absolus en dur (`/home/smartdatapay/...`) : adaptez-les avant de les lancer.
