# 🪽 Pegasus OS

<p align="center">
  <a href="https://github.com/GabrielCazar/PegasusOS"><img alt="GitHub stars" src="https://img.shields.io/github/stars/GabrielCazar/PegasusOS?style=for-the-badge&logo=github"></a>
  <a href="https://github.com/GabrielCazar/PegasusOS/network/members"><img alt="GitHub forks" src="https://img.shields.io/github/forks/GabrielCazar/PegasusOS?style=for-the-badge&logo=github"></a>
  <a href="https://github.com/GabrielCazar/PegasusOS/issues"><img alt="GitHub issues abertas" src="https://img.shields.io/github/issues/GabrielCazar/PegasusOS?style=for-the-badge&logo=github"></a>
  <a href="LICENSE"><img alt="Licença GNU GPL v3" src="https://img.shields.io/badge/licen%C3%A7a-GPL--3.0-blue.svg?style=for-the-badge"></a>
</p>

<p align="center">
  <img alt="Projeto em desenvolvimento" src="https://img.shields.io/badge/status-em%20desenvolvimento-orange?style=flat-square">
  <img alt="Arquitetura x86-64" src="https://img.shields.io/badge/arquitetura-x86--64-informational?style=flat-square">
  <img alt="Kernel CarlIO OS em Rust" src="https://img.shields.io/badge/kernel-CarlIO%20OS%20%7C%20Rust-orange?style=flat-square&logo=rust">
  <img alt="Desktop KDE Plasma" src="https://img.shields.io/badge/desktop-KDE%20Plasma-1D99F3?style=flat-square&logo=kde">
  <img alt="Base planejada Arch Linux" src="https://img.shields.io/badge/userland-alvo%20Arch%20Linux-1793D1?style=flat-square&logo=archlinux">
</p>

**Tags:** `PegasusOS` · `sistema operacional` · `CarlIO OS` · `Rust` · `KDE Plasma` · `x86-64` · `Arch Linux`

O Pegasus OS é um sistema operacional de desktop em desenvolvimento, planejado
para executar o KDE Plasma sobre o kernel x86-64 em Rust do CarlIO OS. O kernel
é obtido em `dependencies/carlio-os`; este repositório reúne a
composição do produto, a userland, a sessão gráfica, as imagens e o instalador.

## Estado do projeto

O projeto está no início. Ainda não há uma sessão Plasma funcional sobre o
CarlIO OS, uma imagem instalável ou suporte de hardware declarado. As
capacidades serão marcadas como suportadas somente após validação e registro de
evidências.

## 📊 Atividade e métricas

### Contribuições públicas do perfil

O gráfico mostra a atividade pública recente de `GabrielCazar` no GitHub. Para
ver commits e contribuidores deste repositório, consulte [o histórico de
commits](https://github.com/GabrielCazar/PegasusOS/commits/main) e a [lista de
contribuidores](https://github.com/GabrielCazar/PegasusOS/graphs/contributors).

<p align="center">
  <a href="https://github.com/rodriaum/github-readme-activity-graph">
    <img alt="Gráfico de atividade pública recente de GabrielCazar no GitHub" src="https://github-act-graph.rodriaum.com/graph?username=GabrielCazar&theme=github&days=31&hide_border=true" width="100%">
  </a>
</p>

### Linguagens

Os badges mostram a linguagem principal e a quantidade detectada neste
repositório. A [aba Languages do GitHub](https://github.com/GabrielCazar/PegasusOS/languages)
apresenta a distribuição percentual por linguagem; o cartão abaixo resume os
repositórios públicos de `GabrielCazar` como um todo.

<p align="center">
  <a href="https://github.com/GabrielCazar/PegasusOS/languages"><img alt="Linguagem principal detectada no Pegasus OS" src="https://img.shields.io/github/languages/top/GabrielCazar/PegasusOS?style=for-the-badge"></a>
  <a href="https://github.com/GabrielCazar/PegasusOS/languages"><img alt="Quantidade de linguagens detectadas no Pegasus OS" src="https://img.shields.io/github/languages/count/GabrielCazar/PegasusOS?style=for-the-badge"></a>
</p>

<p align="center">
  <img alt="Gráfico de linguagens nos repositórios públicos de GabrielCazar" src="https://github-readme-stats.vercel.app/api/top-langs/?username=GabrielCazar&layout=compact&langs_count=8&theme=github_dark&hide_border=true">
</p>

### Acessos a esta página

O contador registra acessos ao endereço público do repositório usando o
serviço externo [Hits](https://hits.sh). Ele não representa as estatísticas
privadas de tráfego do GitHub. [Abrir o painel de acessos](https://hits.sh/github.com/GabrielCazar/PegasusOS/).

<p align="center">
  <a href="https://hits.sh/github.com/GabrielCazar/PegasusOS/">
    <img alt="Acessos de hoje e total ao repositório Pegasus OS" src="https://hits.sh/github.com/GabrielCazar/PegasusOS.svg?view=today-total">
  </a>
</p>

## Estrutura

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

## Direção técnica

A meta inicial é aproveitar uma userland compatível com Arch Linux, conforme a
direção documentada no CarlIO OS, e integrar KDE Plasma/SDDM progressivamente.
Essa escolha precisa ser confirmada como decisão de produto antes de uma
imagem de distribuição. O perfil Arch KDE é uma fixture de integração e não
indica que os pacotes já executam no CarlIO OS. Plasma depende de ABI,
processos, gráficos, entrada, áudio, rede e serviços que ainda precisam ser
validados no kernel-alvo.

O kernel e seus contratos permanecem no repositório CarlIO OS. Consulte os
documentos deste projeto e os contratos atuais do Patmos antes de implementar
integrações. Não use discos com dados reais durante testes de instalação ou
armazenamento.

## Dependência Git

Após clonar este repositório, execute `./scripts/bootstrap-dependencies.sh`
para obter a revisão do CarlIO OS registrada em `dependencies.lock`. O
submódulo Git convencional não é compatível porque este repositório usa objetos
SHA-256 e o CarlIO OS usa SHA-1; o checkout pinado mantém a revisão reproduzível.
Veja [`docs/dependencies.md`](docs/dependencies.md) para detalhes.

## Segurança e participação

Leia a [política de segurança](SECURITY.md), o [código de
conduta](CODE_OF_CONDUCT.md) e as [orientações para contribuição](CONTRIBUTING.md).

## Licença

Este projeto é distribuído sob a GNU General Public License versão 3.0. Veja
[LICENSE](LICENSE). As licenças de componentes externos continuam sendo
aplicáveis aos respectivos componentes.
