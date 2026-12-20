#!/usr/bin/env bash
set -euo pipefail

root="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
packages=(sd-models sd-core sd-instruments sd-router)

if ! command -v uv >/dev/null 2>&1; then
    printf 'uv is required to build the packages\n' >&2
    exit 1
fi

for package in "${packages[@]}"; do
    source_dir="$root/$package"
    if [[ ! -f "$source_dir/pyproject.toml" ]]; then
        printf 'Missing package manifest: %s/pyproject.toml\n' "$source_dir" >&2
        exit 1
    fi

    uv build --out-dir "$root/dist/$package" "$source_dir"
done
