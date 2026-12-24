# Roteiro inicial do Pegasus OS

Este roteiro organiza a direção inicial do produto. Um marco só deve ser
marcado como concluído quando houver artefatos e gates registrados para a
revisão exata dos componentes envolvidos.

| Marco | Entrega | Estado |
| --- | --- | --- |
| PGO-0 | Objetivo, fronteiras e dependência do kernel CarlIO documentados | Inicializado |
| PGO-1 | Escolher userland-base, alvo inicial e política de distribuição | Pendente; perfil Arch KDE de referência criado, escolha de produto ainda não formalizada |
| PGO-2 | Inventariar e validar contratos CarlIO necessários à userland e à sessão gráfica | Em andamento; bloqueios registrados em `docs/kde-runtime-gates.md` |
| PGO-3 | Inicializar userland mínima, login gráfico e sessão KDE Plasma em VM descartável | Pendente; depende de PGO-2 |
| PGO-4 | Validar gráficos, entrada, áudio, rede e ciclo de vida da sessão por perfil | Pendente; depende de PGO-3 |
| PGO-5 | Preparar imagem e instalação com proteção contra seleção/acesso acidental a discos de dados | Pendente; depende dos gates de produto e armazenamento |
| PGO-6 | Validar atualização, recuperação e hardware-alvo antes de declarar beta instalável | Pendente; depende dos marcos anteriores |

## Evidências

Registre comandos, revisão dos componentes, ambiente, resultados e limites em
`reports/` quando os ensaios começarem. Use QEMU e imagens descartáveis primeiro;
gates de hardware/NAS aplicáveis seguem as regras do Patmos. Nenhuma função
planejada neste roteiro constitui suporte validado.
