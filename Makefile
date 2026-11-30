.PHONY: install test lint run-cli benchmark chainlit web

install:
	pip install -r requirements-dev.txt

test:
	pytest -q

lint:
	ruff check .

run-cli:
	python scripts/run_pipeline.py "Business laptops with 16GB RAM" --budget 1150

benchmark:
	python scripts/run_benchmark.py

chainlit:
	chainlit run apps/chainlit_app.py -w

web:
	uvicorn apps.web_app:app --host 127.0.0.1 --port 8000
