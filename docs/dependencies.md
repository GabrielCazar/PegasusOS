# Dependências Git

## CarlIO OS

O CarlIO OS é a dependência de kernel do Pegasus OS. A origem e a revisão
consumida ficam registradas em [`../dependencies.lock`](../dependencies.lock).
O manifesto guarda o SHA completo do commit; o nome da branch remota não é usado
para resolver a versão durante a preparação.

O checkout local é preparado por:

```sh
./scripts/bootstrap-dependencies.sh
```

O diretório `dependencies/carlio-os` é ignorado pelo Git do PegasusOS. Assim,
cada clone pode obter a revisão necessária sem incluir os fontes do kernel no
histórico deste repositório.

## Compatibilidade de formato Git

O repositório PegasusOS usa objetos SHA-256 e o repositório CarlIO OS usa
objetos SHA-1. O Git não permite que um gitlink de submódulo aponte entre esses
formatos diferentes. Por isso, `.gitmodules` não pode representar essa
dependência enquanto os dois repositórios mantiverem seus formatos atuais. O
manifesto `dependencies.lock` e o script de bootstrap preservam a origem e a
revisão exata sem reescrever o histórico de nenhum repositório.

## Atualizar a revisão

1. Escolha uma revisão publicada do CarlIO OS e confira o SHA completo.
2. Atualize a terceira coluna de `dependencies.lock`.
3. Execute `./scripts/bootstrap-dependencies.sh` e valide a integração antes
   de registrar a nova revisão.

O script recusa modificar um checkout com alterações locais ou cuja origem não
corresponda ao manifesto.
