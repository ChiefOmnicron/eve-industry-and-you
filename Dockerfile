# Build container
FROM ghcr.io/astral-sh/uv:alpine AS builder

WORKDIR     /app

COPY        ./docs ./docs
COPY        pyproject.toml .
COPY        zensical.toml .

RUN         uv sync
RUN         uv run zensical build

# Actual container
FROM        nginx:stable-alpine AS industry-hub-webapp
COPY        --from=builder /app/site/* /usr/share/nginx/html
EXPOSE      80
CMD         ["nginx", "-g", "daemon off;"]
