# Tianji Academy · 天纪研习院

[简体中文](README.md) | **English**

**An interactive study platform for Chinese classical learning, I Ching, Zi Wei Dou Shu, BaZi and Feng Shui.**

[![GitHub Stars](https://img.shields.io/github/stars/HenryLau0812/tianji-study?style=flat&logo=github)](https://github.com/HenryLau0812/tianji-study/stargazers)
[![Version](https://img.shields.io/badge/version-V5.4.1-28634c)](README.md)
[![Build](https://github.com/HenryLau0812/tianji-study/actions/workflows/pages.yml/badge.svg)](https://github.com/HenryLau0812/tianji-study/actions/workflows/pages.yml)

**[Try the learning site](https://tianji-study.pages.dev/) · [GitHub Pages mirror](https://henrylau0812.github.io/tianji-study/) · [Give feedback](https://github.com/HenryLau0812/tianji-study/issues/new/choose)**

## Why this project?

Tianji Academy is an independent, Chinese-language cultural study project inspired by the Tianji learning materials associated with Ni Haixia (倪海厦). It explores how static reference materials can become structured lessons, interactive exercises, and contextual AI tutoring. It is not an official or accredited program.

## Features

| Learning area | Current capabilities |
| --- | --- |
| I Ching | Hexagram structure, changing lines, traditional symbolism and source reading |
| Zi Wei Dou Shu | Fourteen main stars, palace relationships, table lookup and timing exercises |
| BaZi / Four Pillars | Ten Gods, stem relations, hour pillar calculation and conditional analysis |
| Feng Shui | Twenty-four mountains, dwelling orientation, residential and commercial case exercises |
| Study system | 167 topics and lessons, 1,198 indexed source pages, randomized cases and local progress tracking |
| AI tutoring | Cloudflare Workers AI interface and manual ChatGPT project handoff |

The site interface and lessons are currently primarily in Chinese. The source index is not equivalent to a fully proofread transcription: 394 scanned pages remain pending review. AI-generated explanations require independent verification.

## Quick start

Open the online site and choose a lesson, practice a case, then review mistakes. Cloudflare AI requires an administrator-configured binding, access passphrase and available model quota. The ChatGPT workflow is manual copy-and-paste; it does not connect directly to private conversations or require an extra OpenAI API purchase.

For local development, use Git, Bash, unzip, GNU coreutils and Python 3:

```bash
git clone https://github.com/HenryLau0812/tianji-study.git
cd tianji-study
bash scripts/build-pages.sh
python3 -m http.server 8080 --directory site
```

Open http://localhost:8080. The local server runs only static features. See the [Chinese deployment guide](README.md) for Cloudflare settings and AI configuration.

## Technology

- HTML, CSS and JavaScript; static lessons and localStorage-based progress
- Shared verified ZIP-resource build
- GitHub Actions and Cloudflare Pages deployment
- Pages Functions endpoint for optional Workers AI inference
- Manual transfer of learning context to ChatGPT

## Status and roadmap

V5.4.1 is the latest application code version documented here. Live AI inference still requires verification. Local AI via WebGPU or Ollama, richer source retrieval, and cross-device progress are planned, not currently implemented. Free model weights do not imply unlimited free cloud compute.

## Contribute and support

If this project helps your study or inspires an educational tool, a genuine GitHub Star is welcome. No Star is required to use the learning site.

See [contribution guidelines](CONTRIBUTING.md) for how to report teaching errors, OCR issues, bugs and feature suggestions.

**Rights and limitations:** Public availability does not grant an open-source license or rights to redistribute third-party materials. Verify rights before copying or republishing. Traditional divination is not scientifically validated prediction, and the project does not replace professional medical, legal, financial or engineering advice. Use fictional or anonymized examples.

[Back to Chinese documentation](README.md)
