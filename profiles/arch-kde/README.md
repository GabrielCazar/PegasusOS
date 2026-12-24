# Perfil Arch KDE

Este perfil prepara uma rootfs Arch Linux x86_64 com Plasma, SDDM e a primeira
seleção de componentes de sessão. O manifesto está em `packages.txt`; os
pacotes são obtidos de um snapshot explícito do Arch Linux Archive e validados
pelas assinaturas do repositório oficial.

## Preparar a rootfs

Após obter a dependência com `./scripts/bootstrap-dependencies.sh`, em um host
Arch Linux com `arch-install-scripts` e namespaces de usuário habilitados,
execute como usuário comum:

```sh
./profiles/arch-kde/build-rootfs.sh AAAA/MM/DD
```

Passe uma data disponível no Arch Linux Archive. O resultado fica em
`/tmp/pegasusos-arch-kde-*/rootfs`; também são gravados o snapshot, os pacotes
solicitados e instalados e a revisão/estado local do kernel. Um destino
personalizado só é aceito diretamente sob `/tmp` com o prefixo
`pegasusos-arch-kde-`.

O construtor usa `pacstrap -N -K`, exige assinaturas e não usa AUR, root no host
ou fallback privilegiado. Falhas deixam a saída temporária para inspeção; o
script não apaga diretórios do usuário.

## Limite de execução

Esta etapa prepara pacotes, não uma sessão inicializável. O CarlIO OS ainda não
executa esta rootfs Arch nem fornece toda a ABI e os dispositivos necessários
para SDDM e Plasma. Não há units de boot habilitando o display manager porque
Hermes, D-Bus, logind, PAM, gráficos e sessão ainda precisam de uma integração
validada. Consulte [`docs/kde-runtime-gates.md`](../../docs/kde-runtime-gates.md).

Os nomes dos pacotes são uma seleção inicial, sujeita à disponibilidade no
snapshot escolhido. Consulte o [grupo Plasma no Arch Linux](https://archlinux.org/groups/x86_64/plasma/),
o [pacote Plasma Desktop](https://archlinux.org/packages/extra/x86_64/plasma-desktop/),
o [workspace](https://archlinux.org/packages/extra/x86_64/plasma-workspace/) e
o [SDDM](https://archlinux.org/packages/extra/x86_64/sddm/) antes de atualizar
o manifesto.
