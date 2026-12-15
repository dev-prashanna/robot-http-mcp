#!/usr/bin/env bash
set -euo pipefail
project_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
cd "$project_dir"
python_bin="${VBMD_MCP_PYTHON:-$project_dir/.venv/bin/python}"
exec "$python_bin" -m robot_http_mcp
