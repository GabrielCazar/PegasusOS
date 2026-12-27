# Releases do Pegasus OS

Siga a [política quinzenal do Patmos](../../docs/POLITICA-DE-VERSOES-E-RELEASES.md).
Este repositório é público e independente dos quatro submódulos privados.
`develop` integra mudanças, `release/vX.Y.Z` congela funcionalidades e
`stable` identifica a composição aprovada. Tags `vX.Y.Z-rc.N` publicam
pré-releases; tags `vX.Y.Z` publicam releases estáveis.

O workflow [`release.yml`](../.github/workflows/release.yml) publica apenas o
pacote-fonte e seus hashes. Não inclua checkouts locais de dependências na
release. O manifesto lista as revisões fixadas em `dependencies.lock`.
Enquanto PGO-3 a PGO-5 e os gates da imagem não passarem, a versão estável
continua sendo uma release de fontes e não declara uma imagem instalável nem
uma sessão gráfica funcional.

Tags publicadas são imutáveis. Correções recebem novo patch; mudanças
incompatíveis nos contratos da composição recebem nova versão principal.
