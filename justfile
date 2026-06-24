set shell := ["powershell.exe", "-c"]

# Если вдруг предпочитаешь классическую командную строку (cmd), то:
# set shell := ["cmd.exe", "/c"]

@a_default:
    just --list

@dev:
    uv run fastapi dev src/main.py

@lint:
    uv run ruff check --fix

@format:
    uv run ruff format