DOCKER_REPO := 175554084336.dkr.ecr.eu-central-1.amazonaws.com
GIT_REV     := ${shell git rev-parse --short HEAD}

sync:
	uv sync

serve:
	uv run zensical serve -a 0.0.0.0:8000

build:
	uv run zensical build

docker-build:
	docker build -t test .

.PHONY: docker-login
docker-login:
	aws ecr get-login-password --region eu-central-1 --profile sf_infra | docker login --username AWS --password-stdin ${DOCKER_REPO}

deploy:
	docker build \
		-t ${DOCKER_REPO}/eve-industry-and-you \
		.
	docker tag ${DOCKER_REPO}/eve-industry-and-you:latest ${DOCKER_REPO}/eve-industry-and-you:${GIT_REV}
	docker push ${DOCKER_REPO}/eve-industry-and-you:latest
	docker push ${DOCKER_REPO}/eve-industry-and-you:${GIT_REV}
