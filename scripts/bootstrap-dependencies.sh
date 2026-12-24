#!/usr/bin/env bash
set -euo pipefail

script_dir=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd -P)
project_root=$(cd -- "$script_dir/.." && pwd -P)
manifest="$project_root/dependencies.lock"
[[ -f $manifest ]] || { printf 'Erro: manifesto ausente: %s\n' "$manifest" >&2; exit 1; }

while IFS='|' read -r dependency_name repository_url revision; do
    [[ -n $dependency_name && $dependency_name != \#* ]] || continue
    [[ $dependency_name =~ ^[a-z0-9][a-z0-9-]*$ ]] \
        || { printf 'Erro: nome inválido no manifesto: %s\n' "$dependency_name" >&2; exit 1; }
    [[ $repository_url == https://github.com/*/*.git ]] \
        || { printf 'Erro: URL GitHub inválida para %s.\n' "$dependency_name" >&2; exit 1; }
    [[ $revision =~ ^[0-9a-f]{40}$ ]] \
        || { printf 'Erro: informe o SHA-1 completo de %s em dependencies.lock.\n' "$dependency_name" >&2; exit 1; }

    destination="$project_root/dependencies/$dependency_name"
    mkdir -p -- "${destination%/*}"

    if [[ -e $destination ]]; then
        git -C "$destination" rev-parse --is-inside-work-tree >/dev/null 2>&1 \
            || { printf 'Erro: destino existe e não é checkout Git: %s\n' "$destination" >&2; exit 1; }
        checkout_root=$(git -C "$destination" rev-parse --show-toplevel)
        [[ $checkout_root == "$destination" ]] \
            || { printf 'Erro: checkout Git inesperado em %s\n' "$destination" >&2; exit 1; }
        actual_url=$(git -C "$destination" remote get-url origin)
        [[ $actual_url == "$repository_url" ]] \
            || { printf 'Erro: origem de %s difere de dependencies.lock.\n' "$dependency_name" >&2; exit 1; }
        [[ -z $(git -C "$destination" status --porcelain) ]] \
            || { printf 'Erro: %s tem alterações locais; preserve-as antes de atualizar.\n' "$destination" >&2; exit 1; }
        current_revision=$(git -C "$destination" rev-parse HEAD)
        if [[ $current_revision != "$revision" ]]; then
            git -C "$destination" fetch --no-tags --depth=1 origin "$revision"
            git -C "$destination" checkout --detach "$revision"
        fi
    else
        git init --quiet --object-format=sha1 "$destination"
        git -C "$destination" remote add origin "$repository_url"
        git -C "$destination" fetch --no-tags --depth=1 origin "$revision"
        git -C "$destination" checkout --quiet --detach "$revision"
    fi

    resolved_revision=$(git -C "$destination" rev-parse HEAD)
    [[ $resolved_revision == "$revision" ]] \
        || { printf 'Erro: revisão obtida de %s não corresponde ao manifesto.\n' "$dependency_name" >&2; exit 1; }
    printf '%s: %s\n' "$dependency_name" "$resolved_revision"
done < "$manifest"
