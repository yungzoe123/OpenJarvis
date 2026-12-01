# Jarvis — Proxy Server Setup
Owner: Alonzo Campbell
Added: 2026-11-30 — Alonzo: "I want it ran on a proxy server"

## Important clarification (so we build the right thing)
A proxy server by itself does NOT run AI models. A proxy is a middleman:
it receives a request and forwards it to the machine that does the work.
So "Jarvis on a proxy" can mean two different builds:

### Meaning 1 — Proxy IN FRONT of the gaming PC (recommended)
Phone / you anywhere
  -> Proxy (always-on, public-facing, hides your home IP, no open ports at home)
  -> Gaming PC at home (16GB RAM, gaming GPU) — Jarvis + models actually run here
  -> If PC is offline: proxy routes that one request to a cloud model

- Proxy options: Tailscale (free, private, easiest), Cloudflare Tunnel
  (free, gives a public https address safely), or a small VPS running a
  reverse proxy (about $5-6/mo class, you control it)
- Pros: cheap/free, private data + memory stay on your PC, PC does the
  heavy GPU work, you can reach Jarvis 24/7 from your phone
- Con: if the PC is off / internet at home is down, local Jarvis is
  unreachable — cloud fallback covers answering, not local files/voice at home

### Meaning 2 — Jarvis actually RUNS on a cloud server
Phone -> Server (VPS) — Jarvis + models run on the server itself, PC not involved
- A plain cheap VPS has no GPU and little RAM: it can only run the
  Base Version small models, slowly, on CPU — same floor as BASE-VERSION.md
- A GPU cloud server can run the 14B/32B tiers, but GPU servers are
  expensive to leave on 24/7 (typically hundreds per month, not $5-6)
- Pros: truly independent of your home PC / power / internet
- Cons: cost for GPU, your memory/files live on someone else's server
  unless encrypted / carefully set up

## Recommended build for Alonzo (combines both, matches his hybrid plan)
1. Base Version Jarvis runs on the gaming PC (already spec'd, 16GB config)
2. Proxy layer is always-on and is the ONLY public door:
   - First choice: Tailscale — private, free, no public exposure at all
   - Add Cloudflare Tunnel only if he wants a public web address for Jarvis
   - VPS reverse proxy only if he wants his own fixed public server/IP
3. Router in the proxy layer (LiteLLM/OpenRouter style):
   - PC online -> route local (private, free, fast on GPU)
   - PC offline -> route cloud (Jarvis still answers from phone, 24/7)
4. Security rules for the proxy (non-negotiable):
   - No direct port-forwarding from home router to the PC
   - Login required before any Jarvis endpoint answers
   - Proxy logs connections, never the content of private memory files
   - API keys live on the PC / in secure storage, not in plain text on a VPS

## What is NOT decided yet
- Which proxy he means: (1) proxy in front of PC, or (2) Jarvis hosted
  entirely on a server, or (3) VPS reverse proxy specifically
- Ask once, then lock it. Default if he doesn't care: Meaning 1 with
  Tailscale — free, private, and it preserves everything already built.
