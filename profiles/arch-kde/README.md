# Perfil Arch KDE

## 🇧🇷 Português

Este perfil prepara um sistema de arquivos raiz Arch Linux x86_64 com Plasma,
SDDM e uma seleção inicial de componentes da sessão. O manifesto está em
`packages.txt`. Os pacotes são obtidos de um instantâneo explícito do Arch
Linux Archive e validados pelas assinaturas do repositório oficial.

### Preparar a rootfs

Primeiro, na raiz do repositório, obtenha a dependência com
`./scripts/bootstrap-dependencies.sh`. Em um computador com Arch Linux,
`arch-install-scripts` e namespaces de usuário habilitados, execute como
usuário comum:

```sh
./profiles/arch-kde/build-rootfs.sh AAAA/MM/DD
```

Informe uma data disponível no Arch Linux Archive. O sistema de arquivos fica
em `/tmp/pegasusos-arch-kde-*/rootfs`. O processo também registra o
instantâneo, os pacotes solicitados e instalados e a revisão e o estado local
do núcleo. Um destino personalizado só é aceito diretamente sob `/tmp` com o
prefixo `pegasusos-arch-kde-`.

O construtor usa `pacstrap -N -K`, exige assinaturas e não usa AUR, privilégios
de administrador no sistema anfitrião ou um mecanismo alternativo privilegiado.
Falhas deixam a saída temporária para inspeção; o script não apaga diretórios
do usuário.

### Limite de execução

Esta etapa prepara pacotes, não uma sessão inicializável. O CarlIO OS ainda não
executa este sistema de arquivos Arch nem fornece toda a ABI e os dispositivos
necessários para SDDM e Plasma. Não há unidades de inicialização habilitando o
gerenciador de exibição porque Hermes, D-Bus, logind, PAM, gráficos e sessão
ainda precisam de uma integração validada. Consulte
[`docs/kde-runtime-gates.md`](../../docs/kde-runtime-gates.md).

Os nomes dos pacotes são uma seleção inicial, sujeita à disponibilidade no
instantâneo escolhido. Consulte o [grupo Plasma no Arch Linux](https://archlinux.org/groups/x86_64/plasma/),
o [pacote Plasma Desktop](https://archlinux.org/packages/extra/x86_64/plasma-desktop/),
o [pacote plasma-workspace](https://archlinux.org/packages/extra/x86_64/plasma-workspace/) e
o [SDDM](https://archlinux.org/packages/extra/x86_64/sddm/) antes de atualizar
o manifesto.

## 🇺🇸 English

This profile prepares an Arch Linux x86_64 root filesystem with Plasma, SDDM,
and an initial selection of session components. The package manifest is
`packages.txt`. Packages come from an explicit Arch Linux Archive snapshot and
are verified with the official repository signatures.

### Prepare the root filesystem

First, from the repository root, retrieve the dependency by running
`./scripts/bootstrap-dependencies.sh`. On an Arch Linux host with
`arch-install-scripts` and user namespaces enabled, run this as a regular user:

```sh
./profiles/arch-kde/build-rootfs.sh YYYY/MM/DD
```

Pass a date available in the Arch Linux Archive. The result is written to
`/tmp/pegasusos-arch-kde-*/rootfs`. The process also records the snapshot, the
requested and installed packages, and the kernel revision and local state. A
custom destination is accepted only directly under `/tmp` with the
`pegasusos-arch-kde-` prefix.

The builder uses `pacstrap -N -K`, requires package signatures, and does not
use the AUR, root on the host, or a privileged fallback. Failed builds leave
their temporary output available for inspection; the script does not delete
user directories.

### Runtime limitations

This step prepares packages; it does not produce a bootable desktop session.
CarlIO OS cannot yet run this Arch root filesystem or provide the full ABI and
devices required by SDDM and Plasma. No boot units enable the display manager
because Hermes, D-Bus, logind, PAM, graphics, and the session still need a
validated integration. See [`docs/kde-runtime-gates.md`](../../docs/kde-runtime-gates.md).

The package names are an initial selection and may not be available in every
snapshot. Check the [Plasma group on Arch Linux](https://archlinux.org/groups/x86_64/plasma/),
the [Plasma Desktop package](https://archlinux.org/packages/extra/x86_64/plasma-desktop/),
the [workspace package](https://archlinux.org/packages/extra/x86_64/plasma-workspace/),
and [SDDM](https://archlinux.org/packages/extra/x86_64/sddm/) before updating
the manifest.
