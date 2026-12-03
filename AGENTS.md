# AGENTS.md — Regras de Colaboração e Desenvolvimento (`Aspect-Devourer`)

Este documento define as regras obrigatórias para **Antigravity** e **Codex CLI** trabalharem em conjunto neste repositório. Nenhuma exceção é permitida sem autorização explícita do usuário.

---

## 1. Regra Obrigatória de Sessão (Início e Fim)

1. **Início de Toda Tarefa:**
   - **Leia `STATUS.md` antes de qualquer ação.**
   - Consulte `GDD.md`, `ARQUITETURA.md` e `ROTEIRO_MVP.md` para confirmar escopo, contratos e critérios de aceite da tarefa atual.
   - Verifique `git status` (quando o repositório Git estiver inicializado) antes de editar qualquer arquivo para evitar sobrescrever trabalho pendente de outro agente.

2. **Encerramento de Toda Tarefa:**
   - **Atualize `STATUS.md` ao concluir ou pausar qualquer tarefa**, registrando:
     - O que foi feito e validado;
     - Arquivos criados ou modificados;
     - Decisões técnicas tomadas ou desvios justificados;
     - Pendências/bloqueios encontrados;
     - Qual é a próxima tarefa da fila.
   - Marque os checkboxes concluídos (`[x]`) em `ROTEIRO_MVP.md` apenas após cumprir integralmente o critério de aceite da tarefa.

---

## 2. Stack Tecnológica e Padrões Godot 4 (GDScript)

1. **Engine e Renderização:**
   - **Godot 4.x** utilizando **Forward+** como renderizador alvo para viabilizar o contraste entre os materiais estilizados *noir* 2.5D do cenário e a iluminação PBR realista do monstro.
2. **Linguagem e Tipagem:**
   - **GDScript 2.0 com tipagem estática obrigatória** em variáveis, parâmetros, sinais tipados (quando aplicável) e retornos de função (ex.: `var speed: float = 4.0`, `func move(delta: float) -> void:`).
3. **Convenções de Nomenclatura:**
   - `snake_case`: pastas, arquivos (`.gd`, `.tscn`, `.tres`, `.gdshader`), funções, variáveis locais/membro e sinais.
   - `PascalCase`: `class_name`, nós na árvore da cena e nomes de `enum`.
   - `UPPER_SNAKE_CASE`: constantes e valores de `enum`.
   - Prefixo `_`: funções e propriedades privadas/internas do script.
4. **Arquitetura e Desacoplamento:**
   - Seguir o padrão **"Call down, signal up"** (pais chamam métodos dos filhos; filhos emitem sinais para cima ou para barramentos globais).
   - Utilizar exclusivamente os Autoloads definidos em `ARQUITETURA.md` (`GameState`, `EventBus`, `StimulusBus`, `TimelineManager`) para comunicação entre sistemas desacoplados.
   - **Preparação para Multiplayer (Pós-MVP):** Nunca acoplar lógica de IA, sensores ou interação a uma referência fixa/única de jogador global; operar sempre sobre referências `Node3D` e eventos de estímulo, mantendo o estado causal centralizado em `GameState`.
5. **Cenas e Recursos (`.tscn` / `.tres`):**
   - Preferir cenas pequenas, modulares e reutilizáveis.
   - Não editar manualmente UIDs (`uid://...`) ou blocos internos complexos de `.tscn`/`.tres` de forma imprudente; respeitar a integridade referencial da Godot 4.

---

## 3. Regras de Git e Versionamento

1. **Repositório e Ignore:**
   - O projeto usa **Git** (a ser inicializado na Tarefa #1 do `ROTEIRO_MVP.md`).
   - O `.gitignore` deve sempre ignorar `.godot/`, arquivos temporários de editor/OS e builds/exportações locais.
2. **Commits:**
   - Commits pequenos, atômicos e alinhados às tarefas do `ROTEIRO_MVP.md`.
   - Seguir **Conventional Commits**: `feat:`, `fix:`, `docs:`, `refactor:`, `chore:`, `art:`.
3. **Segurança do Histórico:**
   - **Proibido** executar `git push --force`, `git reset --hard`, `git clean -fd` ou reescrever histórico sem solicitação explícita do usuário.
   - Nunca fazer commit de arquivos quebrados ou que gerem erros de parse/runtime no console da Godot.

---

## 4. Coordenação Multi-Agente (Antigravity ↔ Codex CLI)

1. **Fonte Única de Verdade:**
   - `STATUS.md` coordena a passagem de bastão entre Antigravity e Codex CLI. Confie apenas no estado documentado e nos arquivos presentes no disco.
2. **Execução Sequencial e Escopo Estrito:**
   - Execute **uma tarefa pequena por vez** conforme a fila do `ROTEIRO_MVP.md`.
   - Nunca assuma uma tarefa marcada como `EM ANDAMENTO` por outro agente sem confirmação do usuário.
   - Nunca pule etapas ou implemente sistemas fora da fase atual sem aprovação prévia.
3. **Sincronização de Documentação:**
   - Toda alteração estrutural (novos diretórios, Autoloads, contratos de sinais ou mudanças de arquitetura) exige atualização imediata em `ARQUITETURA.md`.
4. **Critério de Conclusão:**
   - Nenhuma tarefa pode ser marcada como concluída sem validação do **Critério de Teste / Aceite** especificado no `ROTEIRO_MVP.md` e sem checar ausência de erros no debugger/console da Godot (ou informar claramente ao usuário quando uma validação manual no editor da Godot for necessária).
