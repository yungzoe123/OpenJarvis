# Jarvis — Fully on a Cloud Server
Owner: Alonzo Campbell
Decision: 2026-11-30 — Alonzo confirmed: Jarvis fully on a cloud server.
This supersedes gaming-PC hosting as the primary home. The gaming PC
becomes a client / optional voice satellite only.

## Commercial role (confirmed 2026-11-30)
The cloud server is ALSO the commercial engine:
- Personal use: Alonzo's own Jarvis lives/runs there
- Commercial use: client drives (OpenJarvis-only edition) connect to
  this server ONLY when the client pays the monthly Cloud/Plus fee
- The monthly fee is literally selling access to what this server provides:
  cloud brain fallback, remote/phone access, update delivery, feature
  packs, subscription-key checks, and (Pro) business services
- No fee = no server access = their drive still works locally at Base.
  Fee paid = server unlocks the commercial-level features.
- IMPORTANT separation: Alonzo's personal data/memory and each client's
  data must be isolated (separate accounts/keys/containers, no shared
  memory). Clients never get Alonzo's Hetzner login — they get a
  subscription key for the Jarvis service running on it.
- Economics: one CCX23 (~$124/mo all-in with backups) is a fixed cost.
  Every $49 Plus client spreads it thinner: 3 clients cover the server,
  10 clients = $490 in vs ~$124 server + capped API usage, rest is margin
  before taxes/time. Heavy cloud use is controlled by the allowance caps
  in SUBSCRIPTIONS.md; if clients outgrow CCX23, upgrade is paid for by
  the Pro ($99) tier, not by Alonzo absorbing unlimited cost.

## What changes with fully-cloud
- Home: a Linux cloud server (VPS), on 24/7 in a data centre
- Brain: OpenJarvis becomes the primary runtime (Linux-native, agents,
  scheduled + continuous modes). The isair/jarvis desktop core does not
  run headless on a server the same way — its local voice/memory ideas
  carry over, but in-room voice needs a satellite (phone or PC mic)
  that talks to the server.
- Access: phone / browser -> https / Tailscale -> cloud Jarvis, from anywhere
- Memory/files: live ON the server. Backups + encryption at rest matter.
  Weekly snapshot / backup is required, not optional.
- Cost: monthly, forever, even when idle. Idle GPU is billed everywhere.

## Server spec for the Base Version (locked)
- Minimum: 4 vCPU, 16 GB RAM, 150 GB SSD/NVMe, Linux
- Recommended starting point: 6-8 vCPU, 16-24 GB RAM, 200-300 GB SSD
  (headroom for the 8B main brain + Whisper + memory DB + logs)
- Models: same as base-config-16gb.json — fast 2B resident, 8B Q4 main
  on demand (CPU), Whisper small, Piper TTS, nomic-embed-text
- No GPU by default. GPU is an upgrade tier, not the starting point.

## Checked price options (checked 2026-11-30, sources in chat)
### A. Budget CPU — Contabo Cloud VPS 8 class
- 8 vCPU / 24 GB RAM / 300 GB SSD — about €14/mo headline (first-term
  promotional pricing; US region and renewal can cost more)
- Caveat: shared/overprovisioned CPU, so Ollama inference speed can
  vary with neighbours. Cheapest way to prove 24/7 cloud Jarvis.

### B. Reliable CPU — DigitalOcean / Hetzner class (recommended for real 24/7)
- DigitalOcean Basic: 16 GiB / 8 vCPU / 320 GiB — $96/mo (official pricing)
- Vultr Regular: 16 GB / 6 vCPU — about $80/mo class
- Hetzner CCX23 (dedicated vCPU, US): 4 vCPU / 16 GB — $102.99/mo
  (Hetzner US prices rose sharply in June 2026; old $39.99 lists are stale)
- Pros: consistent CPU, predictable billing. Cons: 6-7x Contabo's price.

### C. GPU cloud — RunPod / Vast.ai RTX 4090 class
- RunPod Community RTX 4090 (24 GB VRAM): $0.34/hr = ~$248/mo at 24/7
- Vast.ai RTX 4090: ~$0.27/hr = ~$197/mo at 24/7, marketplace reliability varies
- Unlocks: 14B-32B local models, fast vision/coding, no CPU slowness
- Cons: 10-20x the budget CPU cost, billed even while you sleep

## Deployment checklist (once a provider is picked)
1. Create account + server (Linux, US region closest to DC: Ashburn / Virginia / NYC class)
2. Harden: key-only login, firewall (only https/ssh via Tailscale), auto security updates
3. Install Jarvis Base (OpenJarvis runtime + Ollama + base models)
4. Run as an auto-restarting system service, health check + log rotation
5. Backups: automatic snapshots, memory DB backed up separately
6. Connect phone access (Tailscale first; public https only with login)
7. Overnight test: server stays up, phone can reach it, costs as expected
8. Optional later: add GPU, or add gaming PC as a voice satellite at home

## Recommendation
Start with B if 24/7 reliability is the priority, or A if lowest cost
to test is the priority. Do NOT start with GPU — prove the Base Version
on CPU first, upgrade only if replies feel too slow in real use.
