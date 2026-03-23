sync:
	uv sync

serve:
	uv run zensical serve -a 0.0.0.0:8000

build:
	uv run zensical build

docker-build:
	docker build -t test .
