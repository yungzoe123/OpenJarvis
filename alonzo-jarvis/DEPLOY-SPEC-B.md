# Jarvis — Deploy Spec: Tier B Reliable CPU Server
Owner: Alonzo Campbell, Washington, DC
Decision: 2026-11-30 — Tier B chosen ($80-103/mo range). Provider pick below.

## Ranked providers in Tier B (checked 2026-11-30)
### 1. RECOMMENDED — Hetzner CCX23, Ashburn, Virginia
- Dedicated vCPU (not shared) — most consistent CPU speed for Ollama
  inference, which is exactly Jarvis's workload
- 4 dedicated vCPU / 16 GB RAM / 160 GB NVMe
- $102.99/mo + $0.60/mo IPv4 = $103.59/mo before tax
- Location: Ashburn, VA — closest data centre to Washington, DC,
  lowest latency for Alonzo
- Watch-outs: Hetzner sometimes asks for ID verification on new
  accounts; US traffic included is lower than rivals (fine for
  personal Jarvis use); price rose in June 2026, this is the new price

### 2. Easiest signup — DigitalOcean Basic Droplet, NYC / US East
- 8 vCPU (shared) / 16 GiB RAM / 320 GiB SSD — $96/mo official
- Simplest account creation and panel of the three
- Shared CPU, so inference speed can dip vs Hetzner's dedicated cores

### 3. Best value in tier — Vultr High Performance
- Do NOT pick Vultr Regular ($80): previous-gen Intel + regular SSD, shared
- Pick High Performance instead: 8 vCPU / 16 GB / 350 GB NVMe — $96/mo
- Newer AMD EPYC / Xeon CPUs + NVMe, good middle ground on price/speed

## Exact order to place (once provider is picked)
- Plan: as above for the chosen provider, NO smaller plan
- Region: closest US East (Ashburn VA / NYC / New Jersey class)
- OS: Ubuntu LTS (latest stable), x86-64
- Backups: ENABLE automatic backups/snapshots at signup
  (typically +20% of plan price — budget for it: ~$117-124/mo all-in
  on Hetzner/DigitalOcean class with backups)
- Billing: monthly, no long-term prepay until Jarvis is proven
- Name/tag: jarvis-1

## After the server exists (deploy sequence)
1. Key-only SSH login, disable password login, firewall on
2. Auto security updates on
3. Install Ollama + base models (base-config-16gb.json stack)
4. Install OpenJarvis runtime, run as auto-restarting service
5. Health check + log rotation + backup verification
6. Tailscale for private admin/access; public https only behind login
7. Smoke test from phone, then overnight 24/7 test
8. Report: server IP/hostname (private to Alonzo), monthly total, test result

## What Alonzo must do himself
- Create the provider account in his own name and add payment method
  (Muse does not take card details in chat — use Wallet / provider page)
- Approve the actual purchase on the provider's checkout
Everything after the empty server exists can be done for him.
