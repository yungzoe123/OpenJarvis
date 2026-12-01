# Jarvis — Base Version (runs on any PC)
Owner: Alonzo Campbell
Decision: 2026-11-30 — pivot from dedicated always-on box to a universal
base version first. No special hardware required. Better hardware just
makes it faster / smarter, it is never required.

## Goal
One install that works on basically any Windows / Mac / Linux PC from
the last ~8 years, runs 24/7 in the background, and scales up
automatically if a good GPU / more RAM is present.

## Alonzo's PC — confirmed 2026-11-30
- Type: gaming PC (confirmed 2026-11-30) — so a discrete GPU is expected,
  install-time auto-detect will confirm model/VRAM; do not assume a tier in advance
- Gaming rule: Jarvis must yield while Alonzo is gaming — unload / pause
  the main brain when a game is using the GPU, keep only the tiny fast
  model + voice listening, reload after the game closes. Jarvis should
  never cost him FPS or cause stutter.
- 24/7 note for a gaming PC: higher idle power + heat than a mini-PC,
  so low-power overnight mode matters more, not less. Good airflow /
  ventilation required if it runs all night.
- RAM: 16 GB (double the floor — comfortable tier, locked in base-config-16gb.json)
- GPU/VRAM: still unknown; base config works CPU-only and auto-upgrades
  the 8B main brain to GPU at install if 8GB+ VRAM is found
- Locked stack for 16GB: fast 2B-class resident (~2GB) + 8B Q4 main brain
  on demand (~5GB, 8k context) + Whisper small.en (~2GB) + Piper TTS +
  nomic-embed-text, with ~5GB left for Windows/background and headroom

## Minimum target (the "any PC" floor)
- CPU: any modern 4-core (Intel / AMD / Apple Silicon)
- RAM: 8 GB minimum, 16 GB comfortable
- Disk: 20 GB free for app + small models + memory
- GPU: NONE required — CPU-only mode is the default fallback
- Mic: built-in / USB / headset — optional, text chat works without it
- OS: Windows 10/11, macOS, or Linux

## Base model stack — small, fast, always-on
These are chosen to fit the floor, not the ceiling:
- Fast / voice / routing brain (always loaded):
  small model in the 1–4B class — e.g. gemma4:e2b / qwen3.5:0.8b–2b
  class as used by the jarvis base for smaller hardware
- Main chat brain (loaded on demand):
  mid-small model in the 4–8B class, quantized Q4
  Runs acceptably on CPU for short replies, fast on any GPU
- Speech-to-text: Whisper tiny / base (~75–140 MB, ~1 GB RAM)
  Upgrade to small/medium only if hardware allows
- Text-to-speech: Piper (local, tiny, CPU-friendly)
- Memory / embeddings: nomic-embed-text or equivalent small embedder
  Fallback: keyword search if embeddings can't run — memory still works
- Vision, coding, deep reasoning: NOT in the base local stack.
  Those route to cloud on demand, or unlock locally if a GPU is found.

## Auto-scaling rules (detect on first run, re-check on start)
1. Detect CPU cores, RAM, free disk, GPU + VRAM / unified memory
2. Pick the largest model tier that fits comfortably:
   - No GPU + 8 GB RAM  -> tiny fast model only, cloud for hard tasks
   - No GPU + 16 GB RAM -> 4B main brain on CPU, short context
   - GPU 8 GB VRAM      -> 8B main brain (previous 8 GB tier)
   - GPU 12–16 GB VRAM  -> 14B main brain (previous mid tier)
   - GPU 24 GB+ / 32 GB+ unified -> 32B main brain (previous top tier)
3. Never swap / thrash: if a model won't fit with headroom, step down
   a tier automatically and tell the user why in plain language
4. Low-power 24/7 mode is DEFAULT:
   - Only the fast model + Whisper stay resident
   - Big brain wakes on request, unloads after idle
   - No model downloads or updates without approval

## 24/7 behaviour for the base version
- Starts with the PC, restarts itself if it crashes (watchdog)
- Text chat always available; voice listening pauses cleanly if
  no mic is found instead of failing
- Works offline for chat/memory with local models; web tools,
  cloud models, and remote phone access resume when internet returns
- Remote access: Tailscale (optional, off until user turns it on)
- Cloud fallback: optional, off until a key is added — base version
  must be fully useful with NO cloud account and NO API keys

## What base version deliberately leaves out (for later add-ons)
- 32B+ local models, local vision, local code execution agents
- Dedicated-box / DGX-class hardware optimisation
- Always-listening room mode with multiple mics
These become plug-in upgrades, not rewrites, once base is running.

## Install shape
- One installer / setup wizard per OS, hardware check first
- Config file generated from detection — user never edits JSON by hand
- First-run smoke test: say/type a request, hear/see a reply,
  restart the PC, confirm Jarvis came back on its own

## Next steps to build it
1. Lock this base spec (this file) — DONE 2026-11-30
2. Write the auto-detect config generator (tiers above)
3. Assemble base config for both forks:
   - isair/jarvis = local core, small-model + Piper + Whisper base
   - OpenJarvis = chat-simple / scheduled agents on the same models
4. Test path: install on the PC Alonzo already has — no purchase needed
5. Only after base runs 24/7 for a night: decide if any hardware
   upgrade is actually worth it
