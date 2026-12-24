# 🪽 Pegasus OS

## 🇧🇷 Português

<p align="center">
  <a href="https://github.com/GabrielCazar/PegasusOS"><img alt="Estrelas no GitHub" src="https://img.shields.io/github/stars/GabrielCazar/PegasusOS?style=for-the-badge&logo=github&label=estrelas"></a>
  <a href="https://github.com/GabrielCazar/PegasusOS/network/members"><img alt="Bifurcações no GitHub" src="https://img.shields.io/github/forks/GabrielCazar/PegasusOS?style=for-the-badge&logo=github&label=bifurca%C3%A7%C3%B5es"></a>
  <a href="https://github.com/GabrielCazar/PegasusOS/issues"><img alt="Problemas abertos no GitHub" src="https://img.shields.io/github/issues/GabrielCazar/PegasusOS?style=for-the-badge&logo=github&label=problemas%20abertos"></a>
  <a href="LICENSE"><img alt="Licença GNU GPL v3" src="https://img.shields.io/badge/licen%C3%A7a-GPL--3.0-blue.svg?style=for-the-badge"></a>
</p>

<p align="center">
  <img alt="Projeto em desenvolvimento" src="https://img.shields.io/badge/status-em%20desenvolvimento-orange?style=flat-square">
  <img alt="Arquitetura x86-64" src="https://img.shields.io/badge/arquitetura-x86--64-informational?style=flat-square">
  <img alt="Kernel CarlIO OS em Rust" src="https://img.shields.io/badge/kernel-CarlIO%20OS%20%7C%20Rust-orange?style=flat-square&logo=rust">
  <img alt="Ambiente de desktop KDE Plasma" src="https://img.shields.io/badge/ambiente%20gr%C3%A1fico-KDE%20Plasma-1D99F3?style=flat-square&logo=kde">
  <img alt="Base planejada Arch Linux" src="https://img.shields.io/badge/ambiente%20de%20usu%C3%A1rio-alvo%20Arch%20Linux-1793D1?style=flat-square&logo=archlinux">
</p>

**Tópicos:** `PegasusOS` · `sistema operacional` · `CarlIO OS` · `Rust` · `KDE Plasma` · `x86-64` · `Arch Linux`

O Pegasus OS é um sistema operacional de desktop em desenvolvimento, planejado
para executar o KDE Plasma sobre o núcleo x86-64 em Rust do CarlIO OS. O núcleo
é obtido em `dependencies/carlio-os`; este repositório reúne a composição do
produto, o ambiente de usuário, a sessão gráfica, as imagens e o instalador.

### Estado do projeto

O projeto está no início. Ainda não há uma sessão Plasma funcional sobre o
CarlIO OS, uma imagem instalável ou suporte de hardware declarado. As
capacidades serão marcadas como suportadas somente após validação e registro de
evidências.

### 📊 Atividade e métricas

#### Contribuições públicas do perfil

O gráfico mostra a atividade pública recente de `GabrielCazar` no GitHub. Para
ver as contribuições neste repositório, consulte o [histórico de
commits](https://github.com/GabrielCazar/PegasusOS/commits/develop) e a [lista
de contribuidores](https://github.com/GabrielCazar/PegasusOS/graphs/contributors).

<p align="center">
  <a href="https://github.com/rodriaum/github-readme-activity-graph">
    <img alt="Atividade pública recente de GabrielCazar no GitHub" src="https://github-act-graph.rodriaum.com/graph?username=GabrielCazar&theme=github&days=31&custom_title=Atividade%20p%C3%BAblica%20-%2031%20dias&hide_border=true" width="100%">
  </a>
</p>

#### Linguagens

Os indicadores mostram a linguagem principal e a quantidade detectada neste
repositório. A [aba de linguagens do GitHub](https://github.com/GabrielCazar/PegasusOS/languages)
apresenta a distribuição percentual; o cartão abaixo resume os repositórios
públicos de `GabrielCazar` como um todo.

<p align="center">
  <a href="https://github.com/GabrielCazar/PegasusOS/languages"><img alt="Linguagem principal detectada no Pegasus OS" src="https://img.shields.io/github/languages/top/GabrielCazar/PegasusOS?style=for-the-badge&label=linguagem%20principal"></a>
  <a href="https://github.com/GabrielCazar/PegasusOS/languages"><img alt="Quantidade de linguagens detectadas no Pegasus OS" src="https://img.shields.io/github/languages/count/GabrielCazar/PegasusOS?style=for-the-badge&label=linguagens"></a>
</p>

<p align="center">
  <img alt="Linguagens mais usadas nos repositórios públicos de GabrielCazar" src="https://github-readme-stats.vercel.app/api/top-langs/?username=GabrielCazar&layout=compact&langs_count=8&theme=github_dark&hide_border=true&custom_title=Linguagens%20mais%20usadas">
</p>

#### Acessos a esta página

O contador registra acessos ao endereço público do repositório pelo serviço
externo [Hits](https://hits.sh). Ele não representa as estatísticas privadas
de tráfego do GitHub. [Abrir o painel de acessos](https://hits.sh/github.com/GabrielCazar/PegasusOS/).

<p align="center">
  <a href="https://hits.sh/github.com/GabrielCazar/PegasusOS/">
    <img alt="Acessos de hoje e total ao repositório Pegasus OS" src="https://hits.sh/github.com/GabrielCazar/PegasusOS.svg?view=today-total">
  </a>
</p>

### Estrutura

- `OBJECTIVE.md`: objetivo, limites e decisões pendentes.
- `ROADMAP.md`: marcos para userland, integração gráfica e distribuição.
- `LICENSE`: licença GNU GPL versão 3.0 do projeto.
- `SECURITY.md`: política de reporte de vulnerabilidades.
- `CODE_OF_CONDUCT.md`: regras de convivência da comunidade.
- `CONTRIBUTING.md`: orientações para contribuições.
- `dependencies.lock` e `docs/dependencies.md`: revisão Git pinada do CarlIO OS e instruções para obtê-la.
- `scripts/bootstrap-dependencies.sh`: prepara o checkout local da dependência Git.
- `profiles/arch-kde/`: manifesto e preparação inicial de uma rootfs Arch com KDE.
- `docs/kde-runtime-gates.md`: interfaces necessárias e bloqueios conhecidos no CarlIO OS.

### Direção técnica

A meta inicial é aproveitar um ambiente de usuário compatível com Arch Linux,
conforme a direção documentada no CarlIO OS, e integrar KDE Plasma/SDDM
progressivamente.
Essa escolha precisa ser confirmada como decisão de produto antes de uma
imagem de distribuição. O perfil Arch KDE é um ambiente de integração e não
indica que os pacotes já executam no CarlIO OS. Plasma depende de ABI,
processos, gráficos, entrada, áudio, rede e serviços que ainda precisam ser
validados no kernel-alvo.

O kernel e seus contratos permanecem no repositório CarlIO OS. Consulte os
documentos deste projeto e os contratos atuais do Patmos antes de implementar
integrações. Não use discos com dados reais durante testes de instalação ou
armazenamento.

### Dependência Git

Após clonar este repositório, execute `./scripts/bootstrap-dependencies.sh`
para obter a revisão do CarlIO OS registrada em `dependencies.lock`. Um
submódulo Git convencional não é compatível porque este repositório usa objetos
SHA-256 e o CarlIO OS usa SHA-1; a cópia fixada mantém a revisão reproduzível.
Veja [`docs/dependencies.md`](docs/dependencies.md) para detalhes.

### Segurança e participação

Leia a [política de segurança](SECURITY.md), o [código de conduta](CODE_OF_CONDUCT.md)
e as [orientações para contribuição](CONTRIBUTING.md).

### Licença

Este projeto é distribuído sob a GNU General Public License versão 3.0. Veja
[LICENSE](LICENSE). As licenças de componentes externos continuam sendo
aplicáveis aos respectivos componentes.

## 🇺🇸 English

<p align="center">
  <a href="https://github.com/GabrielCazar/PegasusOS"><img alt="GitHub stars" src="https://img.shields.io/github/stars/GabrielCazar/PegasusOS?style=for-the-badge&logo=github&label=stars"></a>
  <a href="https://github.com/GabrielCazar/PegasusOS/network/members"><img alt="GitHub forks" src="https://img.shields.io/github/forks/GabrielCazar/PegasusOS?style=for-the-badge&logo=github&label=forks"></a>
  <a href="https://github.com/GabrielCazar/PegasusOS/issues"><img alt="Open GitHub issues" src="https://img.shields.io/github/issues/GabrielCazar/PegasusOS?style=for-the-badge&logo=github&label=open%20issues"></a>
  <a href="LICENSE"><img alt="GNU GPL v3 license" src="https://img.shields.io/badge/license-GPL--3.0-blue.svg?style=for-the-badge"></a>
</p>

<p align="center">
  <img alt="Project in development" src="https://img.shields.io/badge/status-in%20development-orange?style=flat-square">
  <img alt="x86-64 architecture" src="https://img.shields.io/badge/architecture-x86--64-informational?style=flat-square">
  <img alt="CarlIO OS kernel written in Rust" src="https://img.shields.io/badge/kernel-CarlIO%20OS%20%7C%20Rust-orange?style=flat-square&logo=rust">
  <img alt="KDE Plasma desktop" src="https://img.shields.io/badge/desktop-KDE%20Plasma-1D99F3?style=flat-square&logo=kde">
  <img alt="Planned Arch Linux userland" src="https://img.shields.io/badge/userland-target%20Arch%20Linux-1793D1?style=flat-square&logo=archlinux">
</p>

**Tags:** `PegasusOS` · `operating system` · `CarlIO OS` · `Rust` · `KDE Plasma` · `x86-64` · `Arch Linux`

Pegasus OS is an operating system for desktop computers under development. It
is planned to run KDE Plasma on the CarlIO OS x86-64 kernel written in Rust.
The kernel is checked out at `dependencies/carlio-os`; this repository contains
the product composition, userland, graphical session, images, and installer.

### Project status

The project is at an early stage. There is no working Plasma session on CarlIO
OS, installable image, or declared hardware support yet. Capabilities will be
marked as supported only after validation and evidence have been recorded.

### 📊 Activity and metrics

#### Public profile contributions

This graph shows recent public activity by `GabrielCazar` on GitHub. To view
contributions to this repository, see the [commit
history](https://github.com/GabrielCazar/PegasusOS/commits/develop) and the
[list of contributors](https://github.com/GabrielCazar/PegasusOS/graphs/contributors).

<p align="center">
  <a href="https://github.com/rodriaum/github-readme-activity-graph">
    <img alt="Recent public GitHub activity by GabrielCazar" src="https://github-act-graph.rodriaum.com/graph?username=GabrielCazar&theme=github&days=31&custom_title=Public%20activity%20-%2031%20days&hide_border=true" width="100%">
  </a>
</p>

#### Languages

The badges show the primary language and the number of languages detected in
this repository. The [GitHub Languages
tab](https://github.com/GabrielCazar/PegasusOS/languages) shows the percentage
breakdown; the card below summarizes all public repositories owned by
`GabrielCazar`.

<p align="center">
  <a href="https://github.com/GabrielCazar/PegasusOS/languages"><img alt="Primary language detected in Pegasus OS" src="https://img.shields.io/github/languages/top/GabrielCazar/PegasusOS?style=for-the-badge&label=primary%20language"></a>
  <a href="https://github.com/GabrielCazar/PegasusOS/languages"><img alt="Number of languages detected in Pegasus OS" src="https://img.shields.io/github/languages/count/GabrielCazar/PegasusOS?style=for-the-badge&label=languages"></a>
</p>

<p align="center">
  <img alt="Most used languages across GabrielCazar's public repositories" src="https://github-readme-stats.vercel.app/api/top-langs/?username=GabrielCazar&layout=compact&langs_count=8&theme=github_dark&hide_border=true&custom_title=Top%20Languages">
</p>

#### Page views

The counter in the Portuguese section tracks views of the public repository
address through the external [Hits](https://hits.sh) service. It does not
represent GitHub's private traffic analytics. Open the [page view
dashboard](https://hits.sh/github.com/GabrielCazar/PegasusOS/).

### Repository structure

- `OBJECTIVE.md`: project goals, boundaries, and pending decisions.
- `ROADMAP.md`: milestones for the userland, desktop integration, and distribution.
- `LICENSE`: the project's GNU GPL version 3.0 license.
- `SECURITY.md`: vulnerability reporting policy.
- `CODE_OF_CONDUCT.md`: community participation guidelines.
- `CONTRIBUTING.md`: contribution guidelines.
- `dependencies.lock` and `docs/dependencies.md`: pinned CarlIO OS Git revision and setup instructions.
- `scripts/bootstrap-dependencies.sh`: prepares the local Git dependency checkout.
- `profiles/arch-kde/`: manifest and initial preparation of an Arch KDE root filesystem.
- `docs/kde-runtime-gates.md`: required interfaces and known CarlIO OS blockers.

### Technical direction

The initial goal is to use an Arch Linux compatible userland, following the
direction documented in CarlIO OS, and progressively integrate KDE
Plasma/SDDM. This must be confirmed as a product decision before building a
distribution image. The Arch KDE profile is an integration fixture and does
not mean its packages already run on CarlIO OS. Plasma depends on ABI support,
processes, graphics, input, audio, networking, and services that still need to
be validated on the target kernel.

The kernel and its contracts remain in the CarlIO OS repository. Check this
project's documentation and the current Patmos contracts before implementing
integrations. Do not use disks containing real data for installation or
storage tests.

### Git dependency

After cloning this repository, run `./scripts/bootstrap-dependencies.sh` to
retrieve the CarlIO OS revision recorded in `dependencies.lock`. A conventional
Git submodule cannot be used because this repository uses SHA-256 objects while
CarlIO OS uses SHA-1. The pinned checkout keeps the dependency revision
reproducible. See [`docs/dependencies.md`](docs/dependencies.md) for details.

### Security and participation

Read the [security policy](SECURITY.md), [code of conduct](CODE_OF_CONDUCT.md),
and [contribution guidelines](CONTRIBUTING.md).

### License

This project is distributed under the GNU General Public License version 3.0.
See [LICENSE](LICENSE). External components remain subject to their respective
licenses.
