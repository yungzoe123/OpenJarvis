# Jarvis — Hybrid Local + Cloud Personal AI
Owner: Alonzo Campbell (GitHub: yungzoe123)
Started: 2026-11-30

## Vision
A do-it-all personal Jarvis: voice-first, long-term memory, tool-using agent.
Hybrid by design — local first for privacy/speed, cloud for hardest tasks and remote access.
Requirement (2026-11-30): Jarvis must run 24/7 — see RUN-24-7.md for the checklist and the A/B/C hosting options. Nothing is installed/running yet as of 2026-11-30; forks only.
Decision (2026-11-30, supersedes the C dedicated-box pick made minutes earlier): Build a universal BASE VERSION first that runs on any PC — no dedicated box / purchase required. See BASE-VERSION.md for the floor spec (8GB RAM, no GPU required, small models, auto-scaling tiers, low-power 24/7 default).
Note: "max control" means self-hosted, user-owned data, user-granted tool permissions.
It does not mean removing safety safeguards from models.

## Bases (both, chosen 2026-11-30)
- Local core: isair/jarvis — private/local desktop assistant, voice, MCP tools, self-learning memory
  Upstream: https://github.com/isair/jarvis
- Cloud/device layer: open-jarvis/OpenJarvis — Personal AI on personal devices
  Upstream: https://github.com/open-jarvis/OpenJarvis
- Fork status (2026-11-30): DONE. GitHub API fork failed 403 (app integration limit),
  so both were forked via github.com in the browser after secure sign-in + email verification.
  Verified via GitHub API (README readable under his account):
  - https://github.com/yungzoe123/OpenJarvis (forked from open-jarvis/OpenJarvis, 1,406 commits)
  - https://github.com/yungzoe123/jarvis (forked from isair/jarvis, 870 commits)

## Local home (chosen 2026-11-30)
- Windows PC with NVIDIA GPU
- Runtime: Ollama (Windows native, NVIDIA CUDA) — fallback: LM Studio / llama.cpp
- VRAM tier: TBD — ask Alonzo for GPU model / VRAM before final model sizes

## Model stack — NVIDIA / Ollama defaults
### If 24 GB+ VRAM (RTX 4090/5090 class)
- Main brain: qwen3:32b (or qwen2.5:32b) Q4/Q5
- Coder: qwen2.5-coder:32b
- Reasoning: deepseek-r1:32b
- Fast/voice: llama3.1:8b
- Vision: qwen2.5vl:32b (or 7b for speed)
### If 12–16 GB VRAM (RTX 3060 12GB / 4070 / 4080 class)
- Main brain: qwen3:14b (or qwen2.5:14b)
- Coder: qwen2.5-coder:14b
- Reasoning: deepseek-r1:14b
- Fast/voice: llama3.1:8b
- Vision: qwen2.5vl:7b
### If 8 GB VRAM (RTX 4060 / 3070 class)
- Main brain: qwen3:8b (or llama3.1:8b)
- Coder: qwen2.5-coder:7b
- Reasoning: deepseek-r1:8b
- Vision: qwen2.5vl:7b (tight) — cloud vision fallback
### All tiers
- Embeddings/memory: bge-m3 (preferred) or nomic-embed-text
- Speech-to-text: Whisper (faster-whisper, large-v3-turbo if VRAM allows)
- Text-to-speech: Kokoro (fast, local) or Piper

## Cloud layer
- Router: LiteLLM or OpenRouter — one API key surface, switchable providers
- Frontier model for: hard reasoning, long documents, fallback when local is off/away
- Policy: local first; cloud only on (a) task difficulty, (b) local offline, (c) user asks
- Remote access to local core: Tailscale (private mesh, no public port exposure)

## Architecture sketch
Phone / voice satellite -> Cloud router (OpenJarvis layer)
                        -> Tailscale -> Windows PC (isair/jarvis core)
                        -> Ollama models + MCP tools + local memory (vector DB)
                        -> LiteLLM/OpenRouter -> frontier cloud models (fallback)

## Next steps
1. Complete GitHub sign-in card -> confirm both forks exist under yungzoe123
2. Get GPU model / VRAM from Alonzo -> lock model list + quant sizes
3. Clone forks, add this plan + models config as first commit (needs his go-ahead)
4. Install Ollama on the Windows PC, pull Tier models, smoke-test voice loop
5. Wire cloud router + Tailscale, test remote access from phone
