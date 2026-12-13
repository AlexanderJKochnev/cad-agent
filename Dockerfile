FROM python:3.11-slim-bookworm

RUN apt-get update && apt-get install -y --no-install-recommends \
    libgl1 \
    libglib2.0-0 \
    libxrender1 \
    libxext6 \
    curl \
    && rm -rf /var/lib/apt/lists/*

COPY --from=ghcr.io/astral-sh/uv:latest /uv /uvx /bin/

WORKDIR /workspace

# Предварительная установка build123d-mcp в системное окружение контейнера
RUN uv tool install build123d-mcp

ENV PATH="/root/.local/bin:${PATH}"

CMD ["sleep", "infinity"]
