# Jarvis — Commercial Use / Selling to Clients
Question asked: 2026-11-30 — can Alonzo sell this commercially to clients?
Answer checked from the actual LICENSE files in his forks on 2026-11-30.

## The split (this is the whole answer)
### OpenJarvis — YES, commercially usable
- License: Apache License 2.0 (LICENSE file in yungzoe123/OpenJarvis)
- Apache 2.0 allows: use, copy, modify, distribute, sublicense, and sell,
  including in commercial products/services
- Conditions: keep copyright/license notices, include the Apache license,
  state significant changes, no use of their trademarks to endorse your
  product, no warranty from them
- This is the ONLY safe foundation for a client product as-is

### isair/jarvis — NO, not without a paid/separate license
- License: "Jarvis AI Assistant License", Copyright (c) 2025 Baris Sencan
  (LICENSE file in yungzoe123/jarvis)
- Grants use/copy/modify/publish/distribute for NON-COMMERCIAL purposes only
- Explicitly prohibits: selling, renting, leasing, or otherwise
  commercialising the Software; using it in a commercial product/service;
  using it to provide paid services; distributing it as part of a
  commercial offering; any revenue-generating activity
- Derivative works must stay under the same non-commercial terms —
  Alonzo cannot relicense it commercially himself
- Commercial license: contact the author, baris@writeme.com

## What this means for Alonzo's build
- His current PERSONAL Jarvis (both bases, on Hetzner) = fine, personal use
- SELLING that same combined build to clients = NOT allowed, because it
  contains isair/jarvis code
- Two legal paths to a sellable product:
  Path 1 (no permission needed): Rebuild the commercial version on
    OpenJarvis ONLY (Apache 2.0) + permissively-licensed models/tools.
    Drop isair/jarvis code entirely from the client product.
  Path 2 (permission needed): Email Baris Sencan for a commercial
    license for isair/jarvis, agree price/terms in writing, THEN sell
    the combined build.

## Other commercial checks before selling (not legal advice)
- Model licenses differ by model: check each model actually shipped
  (e.g. Llama community license, Gemma terms, Qwen/Apache models each
  have their own terms — some restrict certain uses/scales)
- Tools: Ollama, Whisper, Piper etc. each carry their own licenses
- Client data: selling a hosted Jarvis means handling clients' private
  data/memory on your server — needs a privacy policy, terms of service,
  data-deletion/backup practices, and security per client (separate
  instances/data, never shared memory between clients)
- Hetzner / hosting terms, taxes, business registration, support duties
- This file is a license summary, not legal advice. Before charging
  clients, a short review by a real attorney is strongly recommended.

## Recommended next step
Decide Path 1 vs Path 2 before any client work is built.
Personal build continues unchanged either way.
