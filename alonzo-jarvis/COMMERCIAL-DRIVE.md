# Jarvis — Commercial Product: Plug-In Drive Edition
Owner: Alonzo Campbell
Decision: 2026-11-30 — Path 1 (OpenJarvis only) AND delivery format:
install Jarvis on an external hard drive / SSD that connects to a
computer. That drive is the product Alonzo sells to clients.
Personal Hetzner build is separate and unchanged.

## The product in one sentence
Client buys a drive, plugs it into their own computer (USB-C),
runs Start-Jarvis, and gets a private local Jarvis — their data and
memory live on that drive, and leave with it when they unplug.

## Why this format works commercially
- No isair/jarvis code anywhere on the drive — OpenJarvis (Apache 2.0) only
- No client data on Alonzo's server — privacy is the selling point,
  and Alonzo avoids hosting / liability for client memories
- No monthly server cost per client — Alonzo's cost is the drive + build time
- Works with the Base Version spec: any PC, 8GB RAM floor, 16GB comfortable,
  no GPU required, auto-scales if their PC has one

## Drive hardware spec (per unit)
- Type: external NVMe SSD, USB-C, 10 Gbps class or better
  (spinning hard drives are TOO SLOW for loading models — SSD only)
- Size: 512 GB recommended, 256 GB minimum
  (app + models ~30-50 GB, rest is client memory/files headroom)
- Examples of the class: Samsung T7/T9, SanDisk Extreme Portable SSD,
  or a quality NVMe enclosure + NVMe stick
- Format / OS for v1: Windows-first edition (matches Alonzo's world).
  Mac edition is a separate drive image — do not promise one drive
  does both perfectly.

## What's on the drive
/Jarvis/
  Start-Jarvis (launcher — checks PC, starts everything, opens chat)
  app/          OpenJarvis runtime + Alonzo's config/customisations
  models/       Pre-downloaded models (see clean-license stack below)
  ollama/       Portable model runner + models store pointed at the drive
  memory/       THAT client's memory/data — starts empty, encrypted,
                never mixed with another client's
  LICENSES/     Apache 2.0 license, OpenJarvis notices, model licenses,
                statement of changes (REQUIRED for Apache compliance)
  README-FIRST  Plain-English setup + support info

## Clean-license model stack (commercial drives ONLY)
Use Apache 2.0 / MIT models so no model adds sale restrictions:
- Main + fast brains: Qwen family models published under Apache 2.0
  (8B Q4 main, 2B-class fast — same sizes as base-config-16gb)
- Speech-to-text: Whisper (MIT)
- Text-to-speech: Piper / Kokoro-class permissively licensed voices
  (verify the exact voice's license before shipping a unit)
- Embeddings/memory: nomic-embed-text / bge class (verify exact license)
- AVOID on commercial drives unless separately cleared:
  Llama (own community license + conditions), Gemma (own restrictive
  terms), and ANY isair/jarvis code, voices, or assets

## Honest limits to tell clients
- Not magic plug-and-play on literally any PC: first run is a
  10-15 minute setup (permissions, possible antivirus prompt,
  mic access). After that, plug-and-run.
- Speed depends on THEIR computer — base PC = base speed.
- Drive must stay plugged in while Jarvis runs; unplugging mid-task stops it.
- Lost drive = lost Jarvis memory unless they keep the backup we set up.

## How Alonzo makes money on it
- Sale price = drive cost + build/setup fee (his margin)
- Optional: paid setup call / training, and a support/update subscription
  (model updates + fixes pushed as update packs, applied to the drive)
- Each client = one drive = one isolated instance. Never sell a copy
  of a drive that contains another client's (or Alonzo's) memory.

## Build order
1. Build + test the master image on Alonzo's gaming PC first
2. License audit of every file/model on the master (checklist in LICENSES/)
3. Clone master -> blank client drive, verify first-run setup on a
   second, ordinary PC (not the gaming PC)
4. Only then price it and sell unit #1
Personal Hetzner Jarvis: still pending Alonzo's spec confirmation,
unaffected by this commercial track.
