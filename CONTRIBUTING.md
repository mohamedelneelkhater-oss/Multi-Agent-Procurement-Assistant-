# Contributing

Thanks for your interest in improving the Multi-Agent Procurement Assistant!

## Setup
```bash
git clone https://github.com/<your-username>/multi-agent-procurement-assistant.git
cd multi-agent-procurement-assistant
python -m venv .venv && source .venv/bin/activate
make install
cp .env.example .env   # optional: add API keys
```

## Workflow
1. Create a branch: `git checkout -b feat/my-change`
2. Make your change and add tests under `tests/`
3. Run `make lint` and `make test` (tests run fully offline, no API keys needed)
4. Open a pull request using the template

## Guidelines
- Never commit API keys or `.env` files.
- Keep the offline engine deterministic so tests stay reproducible.
- Follow the existing structure: reusable logic goes in `src/procurement_assistant/`, UI code in `apps/`, runnable helpers in `scripts/`.
