# Como contribuir

## Antes de abrir uma mudança

1. Leia [OBJECTIVE.md](OBJECTIVE.md), [ROADMAP.md](ROADMAP.md),
   [SECURITY.md](SECURITY.md) e [CODE_OF_CONDUCT.md](CODE_OF_CONDUCT.md).
2. Execute `./scripts/bootstrap-dependencies.sh`. Para mudanças que cruzem o
   kernel, confira o contrato e a revisão pinada em `dependencies/carlio-os` e
   registre a interface consumida.
3. Descreva o problema, o comportamento esperado e os limites da mudança.
4. Não inclua segredos, dados pessoais, imagens de discos reais ou artefatos
   gerados sem necessidade.

## Mudanças e validação

Mantenha alterações pequenas e documente decisões de arquitetura. Para
mudanças de comportamento, registre comandos, ambiente, revisão dos
componentes, resultados e limites em `reports/`. Use imagens descartáveis e
execute os gates exigidos pelo Patmos e pelos componentes afetados. Não declare
suporte com base apenas em compilação ou em um ensaio positivo isolado.

Antes de abrir um pull request, descreva o problema, a solução, os testes
executados e os gates que continuam pendentes. Para correções de segurança,
siga o canal privado em [SECURITY.md](SECURITY.md) em vez de abrir uma issue
pública com os detalhes.
