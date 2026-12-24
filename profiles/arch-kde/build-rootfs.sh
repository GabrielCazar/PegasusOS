#!/usr/bin/env bash
set -euo pipefail

usage() {
    printf 'Uso: %s AAAA/MM/DD [diretorio-de-saida]\n' "${0##*/}" >&2
    printf 'Prepara uma rootfs Arch KDE x86_64 em /tmp/pegasusos-arch-kde-*.\n' >&2
}

fail() {
    printf 'Erro: %s\n' "$*" >&2
    exit 1
}

if [[ $# -lt 1 || $# -gt 2 ]]; then
    usage
    exit 2
fi

snapshot_date=$1
[[ $snapshot_date =~ ^[0-9]{4}/[0-9]{2}/[0-9]{2}$ ]] || fail 'a data do snapshot deve usar AAAA/MM/DD.'
normalized_date=$(date -d "$snapshot_date" +%F 2>/dev/null) || fail 'data de snapshot inválida.'
[[ $normalized_date == "${snapshot_date//\//-}" ]] || fail 'data de snapshot inválida.'
(( EUID != 0 )) || fail 'execute como usuário comum; pacstrap usará namespaces (-N), sem root no host.'

for command in pacstrap pacman install mkdir mktemp sed date git; do
    command -v "$command" >/dev/null 2>&1 || fail "comando obrigatório ausente: $command"
done

script_dir=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd -P)
project_root=$(cd -- "$script_dir/../.." && pwd -P)
kernel_dir="$project_root/dependencies/carlio-os"
packages_file="$script_dir/packages.txt"
[[ -f $packages_file ]] || fail "manifesto de pacotes ausente: $packages_file"
git -C "$kernel_dir" rev-parse --show-toplevel >/dev/null 2>&1 \
    || fail "checkout Git do kernel não encontrado: $kernel_dir"

if [[ $# -eq 2 ]]; then
    output_dir=$2
    [[ $output_dir =~ ^/tmp/pegasusos-arch-kde-[A-Za-z0-9._-]+$ ]] \
        || fail 'a saída precisa ser diretório direto sob /tmp com prefixo pegasusos-arch-kde-.'
    [[ ! -e $output_dir && ! -L $output_dir ]] || fail 'o diretório de saída já existe.'
    mkdir -m 0755 -- "$output_dir"
else
    output_dir=$(mktemp -d /tmp/pegasusos-arch-kde-XXXXXXXX)
fi

rootfs="$output_dir/rootfs"
mkdir -m 0755 -- "$rootfs"

mapfile -t packages < <(sed -e '/^[[:space:]]*#/d' -e '/^[[:space:]]*$/d' "$packages_file")
((${#packages[@]} > 0)) || fail 'o manifesto de pacotes está vazio.'
for package in "${packages[@]}"; do
    [[ $package =~ ^[[:alnum:]@][[:alnum:]@._+-]*$ ]] || fail "nome de pacote inválido: $package"
done

pacman_conf="$output_dir/pacman.conf"
cat >"$pacman_conf" <<EOF
[options]
Architecture = x86_64
SigLevel = Required DatabaseOptional
LocalFileSigLevel = Required

[core]
Server = https://archive.archlinux.org/repos/$snapshot_date/\$repo/os/\$arch

[extra]
Server = https://archive.archlinux.org/repos/$snapshot_date/\$repo/os/\$arch
EOF

kernel_revision=$(git -C "$kernel_dir" rev-parse --verify HEAD)
if [[ -n $(git -C "$kernel_dir" status --porcelain) ]]; then
    kernel_worktree=dirty
else
    kernel_worktree=clean
fi

printf 'Preparando rootfs Arch KDE x86_64.\n'
printf 'Kernel CarlIO: %s (%s).\n' "$kernel_revision" "$kernel_worktree"
printf 'Snapshot Arch: %s. Destino: %s\n' "$snapshot_date" "$rootfs"
printf 'Pacotes: %s\n' "${packages[*]}"

# Namespaces e keyring do alvo; sem fallback privilegiado ou pacotes AUR.
pacstrap -N -K -C "$pacman_conf" "$rootfs" "${packages[@]}"

# Confirme o banco e cada pacote antes de registrar uma preparação concluída.
package_db="$rootfs/var/lib/pacman"
[[ -d $package_db/local ]] || fail 'banco de pacotes ausente após pacstrap.'
pacman --config "$pacman_conf" --root "$rootfs" --dbpath "$package_db" -Q "${packages[@]}" >/dev/null \
    || fail 'a transação não instalou todos os pacotes do perfil.'
pacman --config "$pacman_conf" --root "$rootfs" --dbpath "$package_db" -Q >"$output_dir/packages.installed.txt"

install -D -m 0644 -- "$pacman_conf" "$rootfs/etc/pacman.conf"
install -D -m 0644 -- "$packages_file" "$output_dir/packages.requested.txt"
cat >"$output_dir/build-info.txt" <<EOF
distribution=Arch Linux
architecture=x86_64
arch_archive_snapshot=$snapshot_date
kernel_repository=$kernel_dir
kernel_revision=$kernel_revision
kernel_worktree=$kernel_worktree
package_profile=profiles/arch-kde/packages.txt
rootfs=$rootfs
runtime_status=not-validated-on-carlioos
EOF

printf 'Rootfs preparada em %s\n' "$rootfs"
printf 'Isto não valida boot, login gráfico nem execução do KDE no CarlIO OS.\n'
