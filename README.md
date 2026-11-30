<div align="center">

# 🛒 Multi-Agent Procurement Assistant using CrewAI

**Four cooperating AI agents that search, extract, compare and rank products - then deliver an executive-ready HTML procurement report.**

![Python](https://img.shields.io/badge/python-3.10%2B-blue)
![CrewAI](https://img.shields.io/badge/CrewAI-multi--agent-orange)
![License](https://img.shields.io/badge/license-MIT-green)
![CI](https://github.com/<your-username>/multi-agent-procurement-assistant/actions/workflows/ci.yml/badge.svg)

</div>

---

## 📌 Overview

Corporate procurement means comparing vendors on price, specifications, warranty and policy compliance. This project automates that workflow with a **sequential multi-agent pipeline built on [CrewAI](https://github.com/crewAIInc/crewAI)**:

1. **Search Specialist** - finds candidates with Tavily web search and an internal vendor catalog.
2. **Data Extractor** - normalises prices, specs, ratings and warranties (BeautifulSoup, ScrapeGraph-style schema extraction).
3. **Procurement Analyst** - scores every product against company policy and budget (Value Score 0-100), picks a winner and runner-up.
4. **Report Designer** - produces a self-contained, styled **HTML procurement report**.

### Why it is lightweight
- ☁️ **Zero GPU / zero downloads** - uses cloud LLMs through LiteLLM (Groq `llama-3.1-8b-instant`, Google `gemini-2.5-flash`).
- 🔌 **Works with no API keys** - an offline deterministic engine takes over automatically, so the whole project can be demoed, tested and run in CI for free.

## 🏗️ Architecture

```mermaid
flowchart LR
    U[Request + budget] --> A1[1. Search<br/>Tavily + catalog] --> A2[2. Extract<br/>BS4 schema] --> A3[3. Analyse<br/>Value Score + policy] --> A4[4. Report<br/>HTML5]
    A4 --> R[procurement_report.html]
```

More detail in [`docs/architecture.md`](docs/architecture.md).

## ✨ Features

- Sequential 4-agent CrewAI workflow with task-to-task context passing
- Switchable LLM backend: Groq, Gemini or offline mode
- Company policy engine (min. warranty, vendor rating, preferred vendors)
- Transparent **Value Score** (rating 40 % · warranty 30 % · price efficiency 30 %)
- Two interfaces: **Chainlit** chat app and **FastAPI** web studio (dataset explorer, one-click test scenarios, live report preview)
- 12-scenario evaluation set and a benchmarking script
- Unit tests + GitHub Actions CI (fully offline)

## 🗂️ Project structure

```
multi-agent-procurement-assistant/
├── src/procurement_assistant/   # core package (config, tools, crew, fallback, pipeline)
├── apps/                        # Chainlit app + FastAPI web studio
├── scripts/                     # CLI, benchmark, public-tunnel helper
├── data/                        # product catalog (CSV) + 12-scenario test set (JSON)
├── notebooks/                   # original Kaggle notebook
├── tests/                       # pytest suite
├── docs/architecture.md
├── outputs/                     # generated reports (git-ignored)
├── .github/                     # CI workflow, issue & PR templates
├── requirements.txt  .env.example  Makefile  LICENSE
└── README.md
```

## 🚀 Quick start

```bash
git clone https://github.com/<your-username>/multi-agent-procurement-assistant.git
cd multi-agent-procurement-assistant

python -m venv .venv && source .venv/bin/activate   # Windows: .venv\Scripts\activate
pip install -r requirements.txt

cp .env.example .env        # optional - add your keys
```

### Configuration

| Variable | Purpose | Required |
|----------|---------|----------|
| `GROQ_API_KEY` | Enables `groq/llama-3.1-8b-instant` and `groq/gemma2-9b-it` | No |
| `GEMINI_API_KEY` | Enables `gemini/gemini-2.5-flash` | No |
| `TAVILY_API_KEY` | Adds live web search to the Search agent | No |
| `CATALOG_PATH` | Use your own catalog CSV (same schema as `data/procurement_catalog.csv`) | No |

Without any key the project runs in **offline mode**.

## 💻 Usage

**Command line**
```bash
python scripts/run_pipeline.py "Business laptops with 16GB RAM" --budget 1150
# -> outputs/procurement_report.html
```

**Chainlit chat app**
```bash
chainlit run apps/chainlit_app.py -w
```
Pick the model and budget from the settings panel, type a request or click a test-scenario button.

**FastAPI web studio**
```bash
uvicorn apps.web_app:app --host 127.0.0.1 --port 8000
# open http://127.0.0.1:8000
```
To share it from Kaggle/Colab: `python scripts/serve_public.py` (requires [`cloudflared`](https://developers.cloudflare.com/cloudflare-one/connections/connect-networks/downloads/)).

**Python API**
```python
from procurement_assistant import run_procurement_pipeline

html, meta = run_procurement_pipeline("4K monitor for design teams", max_budget=550)
```
(Run with `PYTHONPATH=src` or install the package in editable mode.)

## 📊 Dataset

`data/procurement_catalog.csv` is a **curated sample catalog of 15 enterprise IT and office products** (laptops, monitors, ergonomic chairs, routers, conferencing cameras, UPS) with price, specs, warranty, vendor rating and stock status. It follows the structure of the public [Flipkart Products dataset](https://www.kaggle.com/datasets/PromptCloudHQ/flipkart-products) for reference, but the entries, vendors and URLs are **illustrative examples, not live prices**.

## 🧪 Evaluation

`data/procurement_test_set.json` contains **12 procurement scenarios** across 6 categories, including budget edge cases.

```bash
python scripts/run_benchmark.py            # live model on Q01, offline engine on the rest
python scripts/run_benchmark.py --live-all # live model on all 12 (uses API quota)
```

The benchmark reports **HTML validity** and **total evaluation time** per model configuration and saves the winner to `outputs/best_procurement_model.json`, which the Chainlit app loads as its default model.

> ⚠️ HTML validity measures only whether a well-formed report is produced - it is **not** a measure of recommendation quality. See the roadmap for planned quality metrics.

```bash
make test   # 7 offline unit tests
make lint
```

## 🗺️ Roadmap

- [ ] Quality metrics: category match vs. `expected_category`, policy-compliance rate, budget adherence
- [ ] Larger catalog / real vendor connectors
- [ ] Structured (Pydantic) task outputs between agents
- [ ] Docker image and one-click deployment
- [ ] Export reports to PDF

## 🤝 Contributing

Contributions are welcome - see [CONTRIBUTING.md](CONTRIBUTING.md).

## 📄 License

Released under the [MIT License](LICENSE).

## 👤 Author

**<Your Name>** - [LinkedIn](https://linkedin.com/in/<your-handle>) · [GitHub](https://github.com/<your-username>)

