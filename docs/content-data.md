# OpenAI Dots — Security Teardown Ground Truth

## Executive Summary
- **Product:** OpenAI Dots (launched September 29, 2026)
- **Runtime:** Always-on agent on a dedicated per-dot cloud VM running GPT-6 Astra / GPT-6.1 Terra
- **Strengths:** Out-of-band login credential injection, out-of-model Auto-review gate, clean human-in-the-loop takeover
- **Top Audit Gaps:** Shared user-scoped plugin OAuth across Dots/Work/Codex, unverified L7 egress filtering against covert exfiltration, no published platform chargeback guarantee for agent-initiated purchases

## 1. Security, Isolation & Blast Radius
- **Credential Trust Boundary:** For supported sign-in flows, Dots pauses and surfaces a secure login form that injects credentials directly into the browser environment out-of-band without exposing raw passwords to the model. Once signed in, the dot operates inside that authenticated session. Passwords pasted directly into chat, documents, or plugins bypass this boundary.
- **Multi-Bot VM Isolation:** Each dot runs on its own separate cloud computer rather than sharing a single persistent VM across all user bots. Plugin permissions are shared across Dots, ChatGPT, ChatGPT Work, and Codex, shifting cross-bot blast radius from the filesystem to shared OAuth/API scopes.
- **Egress Filtering & Covert Exfiltration:** OpenAI does not publish fine-grained L7 egress-filtering specs (e.g., blocking bodiless GET/HEAD/OPTIONS requests, DNS tunneling, or query-param leakage to allowlisted domains). Mitigations rely on read-only proactive-research tool restrictions, Auto-review, and safety monitoring. External HTTP egress proxy / MCP gateway recommended for internal APIs.
- **CAPTCHA, MFA & Payment Walls:** Supports clean human-in-the-loop takeover handoffs. Password changes and transfers between financial accounts must be handed back to the user. Saved-card purchases require explicit confirmation.

## 2. Autonomy, Memory & Failure Modes
- **Memory & Skill Auditing/Rollback:** Memory is shared bi-directionally between ChatGPT and the dot (can be disabled in ChatGPT Memory settings). Live work is inspectable on the dot's computer; past/background actions appear in Activity View; Custom Rules are editable in settings. No Git-style version control, diffing, or one-click rollback documented for learned routines.
- **3:00 AM Compounding Loops:** Proactive research runs read-only and cannot mutate external state or drive the browser. Activity View lets users pause/redirect work and safety monitoring can halt suspicious loops. OpenAI has not published deterministic per-task circuit breakers. Delegated Work/Codex threads continue running and billing separately even if the parent dot is paused.
- **Drafting vs. Committing (Approval Gates):** Enforced outside the model via built-in hard blocks (read-only proactive research, forced handoff for password changes and financial transfers) plus Custom Rules and an Auto-review safety check that the dot cannot disable.
- **Multi-Party State & Indirect Prompt Injection:** Mitigated via GPT-6 Astra / 6.1 Terra model safeguards, out-of-model Auto-review, and monitoring rather than a formally guaranteed data/instruction separation boundary. OpenAI warns dots can still make mistakes on consequential tasks.

## 3. Platform Friction & Unit Economics
- **Surviving Merchant & Platform Pushback:** Pairs cloud browser automation with 4,000+ plugin integrations (API-first where connected). Uses saved merchant cards behind mandatory approval gates rather than a documented proprietary single-use virtual card rail.
- **Transaction Liability:** No documented platform purchase protection or chargeback guarantee. Users must review consequential work and confirm purchases before execution; financial liability remains under standard card-network/user terms.
- **Compute Economics & Margin Levers:** No free tier. Costs absorbed via high subscription floors, model routing (GPT-6 Astra + cheaper GPT-6.1 Terra), and unbundled billing for spawned Work/Codex threads.
- **Context Portability:** No documented open-format export for learned routines, Custom Rules, or shared memory graph.

### Pricing Table
| Plan | Monthly Price | Notes |
| --- | --- | --- |
| Free / Go / Plus | Not eligible | Usage credits do not unlock Dots |
| Pro 100 | $100/mo | Entry tier for first Dot |
| Pro 200 | $200/mo | Higher included usage allowance |
| Pro 500 | $500/mo | Highest allowance + Astra Ultra |
| Business Premium | $125/mo ($100 annual) | Min 2 paid seats |
| Enterprise | Contract | Free through Jan 13, 2027; billing starts Jan 14, 2027 |

## 4. Multi-Agent & Team Dynamics
- **Handoff Synchronization:** Delegates subtasks to ChatGPT Work and Codex and aggregates results back. Separate cloud VMs prevent local filesystem collisions, though stopping a dot does not stop already-delegated Work or Codex threads. No distributed locks documented for concurrent CRM/API writes.
- **Workspace Identity & OAuth Scoping:** Defaults to owner's shared plugin permissions across connected apps. Organizations and users can provision separate Slack/email identities for specialist dots. OpenAI is partnering with Microsoft for Agent 365. Enterprise admins can pause or disable any dot centrally via Admin Console -> Dots.

## Evaluator Audit Checklist
1. Verify no raw passwords or API keys are pasted into chat, docs, or plugin prompts.
2. Audit shared plugin OAuth scopes across Dots, ChatGPT, ChatGPT Work, and Codex.
3. Place an external HTTP egress proxy or MCP gateway in front of sensitive internal APIs.
4. Confirm delegated Work/Codex threads are explicitly checked when pausing a parent dot.
5. Configure Custom Rules for any external write, send, or checkout action.
6. Provision dedicated Slack/email service identities for team-facing specialist dots.
7. Verify Enterprise Admin Console -> Dots kill-switch access before rollout.
8. Confirm billing/liability policy for saved-card purchases prior to team adoption.
