# __NAME__

```sh
uv sync              # create .venv and install deps (incl. dev group)
uv run __NAME__      # run the CLI
uv run pytest        # tests
uv run ruff check --fix && uv run ruff format
uv add <pkg>         # add a dependency
```
