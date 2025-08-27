FROM ghcr.io/astral-sh/uv:python3.11-bookworm
EXPOSE 5000
WORKDIR /app
COPY pyproject.toml uv.lock ./
RUN  /bin/sh -c uv export --no-dev > requirements.txt && uv pip install --system -r requirements.txt # buildkit
COPY . .
CMD ["flask", "run", "--host", "0.0.0.0"]