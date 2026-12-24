# Interfaces e gates para KDE Plasma

## Estado

O perfil `profiles/arch-kde/packages.txt` e o construtor de rootfs preparam
uma userland Arch com pacotes gráficos oficiais e snapshot do Arch Linux
Archive. Eles não tornam a rootfs executável no CarlIO OS. Não há suporte de
Plasma declarado.

## Bloqueios observados no contrato atual

| Área | Necessidade para a sessão | Estado documentado no CarlIO OS |
| --- | --- | --- |
| Execução dinâmica | Loader, relocations, libc, ELF e processos para binários Arch oficiais | A rootfs Arch ainda não é executável; faltam loader dinâmico/relocations, `execve` geral, libc e transações ALPM. |
| Concorrência e sinais | Threads, `clone`, `futex`, sinais e temporizadores para Qt, compositor e serviços | ABI parcial; a cobertura exigida por aplicações e serviços segue aberta. |
| Gráficos | DRM/KMS, dispositivos de renderização e compositor Wayland ou X11 | Há framebuffer de boot com pixels escritos por CPU; modesetting, aceleração e controle de conectores ainda não existem. |
| Entrada | Dispositivos de teclado e ponteiro acessíveis à sessão | HID físico continua pendente. A prova de teclado USB em QEMU não demonstra uma pilha de entrada gráfica. |
| Sessão e autorização | PAM/contas, D-Bus de sistema, logind, polkit e gestão de sessão | O roadmap identifica essas integrações como dependências abertas para SDDM e Plasma. Hermes não equivale a systemd-logind. |
| Áudio e rede | ALSA/Audio, PipeWire e rede de usuário | Não há validação de áudio desktop; a rede e as interfaces de usuário têm gates próprios ainda abertos. |
| Gestão de serviços | Iniciar, supervisionar e encerrar SDDM, D-Bus, logind e serviços de usuário | Hermes e Services ainda não demonstram ciclo gráfico integrado. Não se adicionou uma unit que alegue compatibilidade prematura. |

## Sequência de integração

1. Fechar o loader, a libc e a execução de pacotes Arch dinâmicos no kernel.
2. Validar threads, sinais, futexes e temporizadores com dependências Qt e
   compositor.
3. Definir interfaces de DRM/KMS, entrada e áudio; o framebuffer de boot não é
   uma interface suficiente para anunciar Plasma.
4. Especificar a integração de Hermes/Services com D-Bus, PAM, polkit e uma
   implementação compatível com logind.
5. Preparar uma sessão de diagnóstico em QEMU descartável e validar login,
   compositor, entrada, áudio, falhas e encerramento antes de qualquer
   declaração de suporte.

Os gates devem apontar para revisões exatas do CarlIO OS, comandos, ambiente,
logs e limites observados. Os estados atuais do kernel devem ser confirmados
em seu roadmap e relatórios antes de cada marco.
