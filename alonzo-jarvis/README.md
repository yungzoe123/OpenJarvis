# Alonzo Jarvis — Project Docs
Owner: Alonzo Campbell
Last updated: 2026-11-30

This folder is Alonzo's own layer on top of the OpenJarvis fork:
plans, locked decisions, deploy specs, and the commercial product.
OpenJarvis itself is Apache 2.0 — see the repo LICENSE at root.

## Status (2026-11-30)
- Personal build: Jarvis FULLY on a cloud server (decision locked)
- Server: Hetzner CCX23, Ashburn VA — Tier B Reliable CPU
  ($103.59/mo + backups) — NOT purchased yet, awaiting final go-ahead
- Local PC: gaming PC, 16GB RAM, GPU/VRAM unknown (auto-detect at install)
- Commercial build: OpenJarvis ONLY (isair/jarvis is non-commercial —
  never in a sold product), sold pre-installed on a plug-in SSD

## Files
- PLAN.md — overall hybrid plan + model stack
- BASE-VERSION.md — universal base that runs on any PC (8GB floor,
  no GPU required, yield-while-gaming rule for the gaming PC)
- base-config-16gb.json — locked model config for a 16GB RAM machine
- RUN-24-7.md — 24/7 requirements checklist
- PROXY-SERVER.md — proxy vs fully-cloud clarification (historical)
- CLOUD-SERVER.md — fully-cloud spec + commercial server role:
  the server is the paid commercial layer clients subscribe to
- DEPLOY-SPEC-B.md — exact Hetzner order + deploy sequence
- COMMERCIAL.md — license split (OpenJarvis OK / isair non-commercial)
- COMMERCIAL-DRIVE.md — plug-in SSD product spec (Windows-first)
- PRICING.md — drive price vs profit: $299 / $449 (main) / $649,
  do not sell below $249
- SUBSCRIPTIONS.md — monthly fees: $0 owned Base forever /
  $29 Support+Updates / $49 Plus cloud (main) / $99 Pro / $199 DFY.
  Monthly pays for server access + services, never bricks the drive
- detect-gpu.ps1 — hardware checker (GPU/RAM/CPU/disk)

## Not yet done
- No Hetzner account or purchase
- Nothing installed or running yet — forks + docs only
- Commercial master drive image not built yet
