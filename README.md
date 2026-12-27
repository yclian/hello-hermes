# hello-hermes

> **Historical signpost.** This repository is the July 27, 2026 starting point - the initial Terraform and config sketch from day one of running [Hermes Agent](https://github.com/NousResearch/hermes-agent).

Live machine configurations, home-lab deployment, and personal runtime state have since moved to a private fleet repository. What is kept here is the original artifact.

## Where things live now

### Reusable Agent Skills & Runbooks
Published at **[github.com/yclian/skills](https://github.com/yclian/skills)** and documented at **[yclian.com/skills](https://yclian.com/skills/)**:

- **[hermes-bot](https://yclian.com/skills/hermes-bot/)** - building, hardening, and operating multi-profile Hermes gateways, Telegram bots, Turn-1 fast paths, and deterministic crons
- **[local-llm-ops](https://yclian.com/skills/local-llm-ops/)** - benchmarking and operating local `llama.cpp` + `llama-swap` inference stacks
- **[fleet-restic-backup](https://yclian.com/skills/fleet-restic-backup/)** - multi-node encrypted backups across mixed-OS machines
- **[laya-system-one](https://yclian.com/skills/laya-system-one/)** - fast local System 1 decision engine for routing and triage
- **[dossier](https://yclian.com/skills/dossier/)** & **[engineering](https://yclian.com/skills/engineering/)** - workflow contracts, verification, and architecture standards

```bash
npx skills add https://github.com/yclian/skills.git --skill hermes-bot
```

### Principles & Writing
- **[yclian.com/systems](https://yclian.com/systems/)** - principles on epistemology, system dynamics, and operational judgment
- **[yclian.com/maxims](https://yclian.com/maxims/)** - how I work with people inside these systems
- **[yclian.com](https://yclian.com/)** - home
