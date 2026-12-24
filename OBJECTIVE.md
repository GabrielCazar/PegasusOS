# Objetivo do Pegasus OS

## Produto

Desenvolver um sistema operacional de desktop chamado Pegasus OS, com KDE
Plasma como ambiente gráfico e o kernel x86-64 em Rust do CarlIO OS como base.
O kernel é desenvolvido em `../carlio-os`, componente irmão deste projeto.
Pegasus OS cuidará da composição do sistema de produto e da integração da
userland e do desktop com esse kernel.

## Direção

- Tratar KDE Plasma como ambiente gráfico-alvo do produto.
- Manter o kernel e seus contratos no repositório CarlIO OS; consumir suas
  interfaces versionadas e registrar as revisões integradas.
- Construir a integração em etapas, começando pelas capacidades de userland e
  ABI de que o desktop depende. Não declarar Plasma funcional antes de validar
  processos, sessão, gráficos, entrada, áudio, serviços e encerramento/reinício
  da sessão nos ambientes-alvo.
- Definir base de userland, formato de imagem, instalador, política de
  atualização e alvos de hardware em marcos próprios antes de implementá-los.
- Preservar os gates de boot, memória, armazenamento, segurança e hardware do
  Patmos. Usar imagens e discos descartáveis durante desenvolvimento e teste.

## Limites atuais

Este documento registra a direção inicial do projeto, não suporte existente.
O estado atual de compatibilidade e validação deve ser confirmado nos
relatórios do CarlIO OS e nas evidências específicas deste projeto. O checkout
usa atualmente o nome `../carlio-os`; não há diretório `../carlio_os`.

## Decisões pendentes

- Distribuição/base da userland e estratégia de compatibilidade de pacotes.
- Versões e componentes do Plasma/SDDM a integrar.
- Escopo de gráficos, aceleração, áudio, rede e periféricos por perfil.
- Formato de imagem, instalador, atualização e alvos de hardware.
- Modelo de distribuição e integração das licenças das dependências. Os
  arquivos próprios deste repositório usam GNU GPL versão 3.0; cada componente
  externo mantém a licença aplicável ao seu código.
