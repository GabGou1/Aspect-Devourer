<div align="center">

# 🕯️ Aspect-Devourer

**Jogo de terror e sobrevivência em primeira pessoa com alternância temporal, estética *noir* e IA sensorial modular.**

![Godot Engine](https://img.shields.io/badge/Godot-4.6.1-478CBF?style=for-the-badge&logo=godot-engine&logoColor=white)
![GDScript](https://img.shields.io/badge/GDScript-2.0_Tipado-355570?style=for-the-badge&logo=godot-engine&logoColor=white)
![Renderizador](https://img.shields.io/badge/Render-Forward%2B_%7C_Jolt-111111?style=for-the-badge)
![Status](https://img.shields.io/badge/Status-Em_Desenvolvimento_(MVP)-yellow?style=for-the-badge)

</div>

---

## 📖 Sobre o Projeto

**Aspect-Devourer** é um jogo desenvolvido na **Godot 4** focado em tensão atmosférica, exploração e sobrevivência. A mecânica central gira em torno da alternância dinâmica entre duas linhas do tempo (**Presente** e **Passado**), com contraste visual marcado por shaders *noir* e uma criatura guiada por sensores modulares de vibração, audição e visão.

---

## ✨ Principais Mecânicas e Pilares Técnicos

* **⏳ Dual-Timeline (Presente ↔ Passado):** Alternância de cenários em tempo real (`WingController`) com gerenciamento de estado causal e inventário compartilhado entre épocas.
* **🎨 Contraste Visual *Noir* 2.5D:** Paleta em azul-petróleo e preto no **Presente**, contrastando com tons em sépia e âmbar no **Passado**, mantendo a criatura em PBR realista (`StandardMaterial3D`).
* **👁️ IA Sensorial Modular:** Máquina de estados (`Inactive`, `Patrol`, `Investigate`, `Chase`, `Attack`) desacoplada de sensores independentes (`VibrationSensor`, `HearingSensor` e `VisionSensor`).
* **🔦 Sobrevivência Enxuta:** Movimentação FPS completa (caminhada, corrida, agachamento com verificação de teto baixo), luz portátil (`lighter`), esconderijos e sistema de itens orientado a dados (`ItemData`).
* **🌐 Arquitetura Multiplayer-Ready:** Sistemas desacoplados via *Autoloads* (`GameState`, `EventBus`, `StimulusBus`, `TimelineManager`), preparados para suporte futuro a Co-op P2P / Listen Server (até 4 jogadores).

---

## 🎮 Controles (Protótipo Atual)

| Ação | Tecla |
| :--- | :--- |
| **Mover** | `W` `A` `S` `D` |
| **Correr** | `Shift` |
| **Agachar** | `C` *(Segurar ou Alternar no menu de pausa)* |
| **Interagir** | `F` |
| **Luz Portátil (Isqueiro)** | `T` |
| **Pausar / Configurações** | `Esc` |

---

## 🗂️ Estrutura do Repositório

```text
Aspect-Devourer/
├── autoload/           # Singletons globais (GameState, EventBus, StimulusBus, TimelineManager)
├── scenes/             # Cenas principais (core, jogador, entidades, UI e alas temporais)
├── scripts/            # Lógica em GDScript 2.0 tipado e Resources (ItemData)
├── AGENTS.md           # Diretrizes de fluxo e padrões de código para agentes IA
├── ARQUITETURA.md      # Especificação técnica, contratos de sinais e árvore de cenas
├── GDD.md              # Game Design Document
├── ROTEIRO_MVP.md      # Plano de entregas dividido em 6 fases e 15 tarefas
└── STATUS.md           # Diário de bordo atualizado a cada sessão de desenvolvimento
