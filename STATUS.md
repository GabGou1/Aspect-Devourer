# STATUS.md — Diário de Bordo do Projeto (`Aspect-Devourer`)

> **REGRA OBRIGATÓRIA:** Todo agente (**Antigravity** ou **Codex CLI**) deve **ler este arquivo antes de iniciar qualquer tarefa** e **atualizá-lo ao encerrar qualquer tarefa**.

---

## Estado Atual

* **Última atualização:** 2026-12-04
* **Último agente ativo:** Codex CLI
* **Fase atual:** Fase 1 concluída. Próxima fase — Fase 2.
* **Repositório Git:** Ativo na branch dev
* **Engine alvo:** Godot 4.x (GDScript 2.0 tipado, Forward+)

---

## Fila de Tarefas

* **Em andamento:** Nenhuma
* **Próxima tarefa:** Tarefa #6 — Blocagem Greybox da Ala Norte (Presente).

---

## Observações do Ambiente

* O arquivo `project.godot` está na raiz Git. Forward+ validado com D3D12 na GeForce RTX 4060 Ti.
* Executável localizado em `C:\Users\death\Downloads\Godot_v4.6.1-stable_win64.exe\Godot_v4.6.1-stable_win64.exe`.

---

## Decisões Arquiteturais Firmadas

1. **Autoloads Desacoplados:** `GameState`, `EventBus`, `StimulusBus` e `TimelineManager` coordenam estado causal, UI, estímulos sensoriais e troca de época.
2. **Dual-Timeline (`remove_child` / `add_child`):** `wing_north_present.tscn` e `wing_north_past.tscn` ficam em cache no `WingController` e são alternadas via árvore de cena com ciclo explícito de ativação e limpeza conforme a seção 6 da arquitetura.
3. **IA do Monstro Modular:** Máquina de Estados (`Inactive`, `Patrol`, `Investigate`, `Chase`, `Attack`) separada de sensores modulares (`VibrationSensor` no Estágio 1 do MVP; `HearingSensor` e `VisionSensor` nos estágios seguintes).
4. **Contraste Visual 2.5D:** Shader *noir* aplicado por material nos objetos do cenário (azul-petróleo/preto no Presente; sépia/âmbar no Passado), mantendo o monstro em `StandardMaterial3D` PBR realista.
5. **Base Multiplayer-Ready:** Sensores e interações operam sobre `Node3D` genéricos e estado centralizado em `GameState` para facilitar P2P / Listen Server (até 4 jogadores) após o MVP.
6. **Gameplay Enxuta e Modular:** Interação padrão por toque único (`[F]`), luz portátil (`lighter.tscn` / lanterna), inventário simples compartilhado entre Presente e Passado com comportamento de itens (inclusive futuros itens defensivos) definido no próprio item (`ItemData`) e não em `player.gd`, esconderijos como objetos de cenário (`hiding_spot.tscn` pós-MVP) e cutscene da porta derrubada tratada como QTE único adiado para a **Tarefa #14 (Fase 5)**.

---

## Diário de Bordo (Histórico de Sessões)

### [2026-12-03] — Fase de Planejamento e Organização (Antigravity)
* **Resumo:** Leitura completa do `GDD.md` e criação da documentação estrutural do projeto sem gerar código ou cenas da Godot prematuramente.
* **Arquivos criados:**
  * `AGENTS.md` — Regras rígidas de colaboração multi-agente (Antigravity ↔ Codex CLI), padrões de GDScript 2.0 tipado, Git e obrigatoriedade de leitura/atualização do `STATUS.md`.
  * `ARQUITETURA.md` — Árvore de pastas `res://`, contratos dos Autoloads, cenas principais, FSM + sistema sensorial do monstro e fluxo de transição Presente ↔ Passado.
  * `ROTEIRO_MVP.md` — Checklist em 6 fases e 15 tarefas pequenas e testáveis para construir o MVP completo.
  * `STATUS.md` — Diário de bordo inicial registrando a Tarefa #1 como pendente na fila.
* **Bloqueios / Pendências:** Aguardando aprovação do usuário para iniciar a **Tarefa #1**.

### [2026-12-03] — Revisão técnica e preparação do Git (Codex CLI)

* Revisados os cinco documentos. A arquitetura passou a definir reentrada das alas, descarte de sinais pendentes, chegada segura, sincronização da navegação e reinício dos Autoloads. O roteiro inclui a repetição da viagem para validar esses contratos.
* Inicializado o repositório local e criado o arquivo `.gitignore`. O primeiro commit está pendente porque a sessão permite apenas leitura de `.git` e o Git não conseguiu criar `.git/index.lock` durante o staging. Alterados `ARQUITETURA.md`, `ROTEIRO_MVP.md` e `STATUS.md`. As regras de exclusão foram conferidas com `git check-ignore` para cache, builds, exports e temporários. Os caminhos de projeto, UID e metadados de importação continuam versionáveis.
* Próxima tarefa após autorização do usuário — localizar o executável Godot 4 e iniciar a parte Godot da Tarefa #1. Os critérios de aceite no editor seguem pendentes.

### [2026-12-03] — Orientação para criação manual (Codex CLI)

* Conferidos o caminho da raiz na Área de Trabalho e o renderizador Forward+ previsto na arquitetura. Apenas este diário foi atualizado. A próxima etapa é o usuário criar o projeto nessa raiz e verificar a localização de `project.godot`. O primeiro commit segue pendente.

### [2026-12-03] — Verificação da criação manual (Codex CLI)

* Conferidos o arquivo de projeto, o ícone, os metadados de importação e a textura gerada no cache. A Godot 4.6.1 importou uma cópia temporária sem cache em modo headless e terminou com código 0. O console registrou falha na leitura dos certificados do Windows e na gravação das preferências globais do editor em AppData.
* Apenas este diário foi atualizado no repositório. A próxima etapa é alinhar a pasta e o renderizador ao planejamento antes de prosseguir com a estrutura e o Input Map. Primeiro commit pendente.

### [2026-12-03] — Alinhamento do renderizador (Codex CLI)

* Confirmado o caminho corrigido pelo usuário. Alterados `project.godot` e este diário. A Godot 4.6.1 iniciou com Forward+ na GPU e concluiu a verificação com `--import` e código 0. Persiste a mensagem sobre leitura dos certificados do Windows.
* Próxima etapa da Tarefa #1 — estrutura de pastas e Input Map. Primeiro commit pendente.

### [2026-12-03] — Diagnóstico dos certificados do Windows

* Os repositórios raiz de usuário e máquina abriram em modo de leitura com 60 certificados cada. O serviço CryptSvc está ativo. A chamada usada pela Godot 4.6.1, CertOpenSystemStoreA para ROOT, retornou o erro 5 (acesso negado) nesta sessão restrita. Nenhuma alteração no Windows. Apenas este diário foi atualizado.
* O aviso permanece nos testes desta sessão. O desenvolvimento local pode prosseguir com a estrutura de pastas e o Input Map da Tarefa #1.

### [2026-12-03] — Estrutura de pastas e WASD (Codex CLI)

* Criada e conferida a árvore de diretórios da seção 2 de `ARQUITETURA.md`. Documentada a presença de `.gitkeep` nas 25 pastas terminais para possibilitar o versionamento da estrutura.
* Configuradas em `project.godot` as teclas físicas W, A, S e D. A Godot 4.6.1 carregou o projeto e reconheceu cada evento de tecla na ação correspondente. Teste headless com saída 0 e o erro de leitura dos certificados já registrado.
* Disponível para revisão pelo Antigravity. Próximo item da Tarefa #1 — completar o Input Map. O commit inicial segue pendente. O controlador FPS pertence à Tarefa #3.

### [2026-12-03] — Protótipo de movimentação e interação

* Atendido o pedido de antecipar um teste jogável dos controles. A cena principal inclui chão, paredes, bloco com colisão, porta, jogador e UI. A porta abre por proximidade, com deslocamento instantâneo do painel. C e Shift funcionam enquanto pressionados. T alterna modelo e luz. Escape pausa e libera o mouse.
* Criadas as cenas main, player, lighter, door e pause_menu e os scripts de jogador, porta e pausa. Atualizados project.godot, GDD.md, ARQUITETURA.md, ROTEIRO_MVP.md e este diário.
* Teste automatizado em Forward+ na Godot 4.6.1 passou para movimento, colisão com bloco, câmera, postura, porta, isqueiro e pausa. O erro ambiental de acesso aos certificados continua no console. O teste de câmera exigiu janela gráfica. Revisão manual de sensibilidade e iluminação disponível no editor.

### [2026-12-03] — Preferências de controle na pausa

* Alterados a cena e o script do menu de pausa, o script do jogador, a conexão na cena principal, a arquitetura e este diário. Sensibilidade inicial de 100% e agachamento no modo Segurar. As preferências são locais ao usuário.
* Teste gráfico automatizado na Godot 4.6.1 com Forward+ validou navegação na pausa, sensibilidade de câmera em dobro a 200%, modos Segurar e Alternar e restauração das duas preferências após recarregar a cena. Persiste a mensagem de certificados na sessão restrita.
* Revisão do protótipo confirmou a emissão do aviso da porta a cada passo de física e a luz constante do isqueiro. A seleção de um único alvo pertence à Tarefa #4. A oscilação e a propriedade is_lit pertencem à Tarefa #5.

### [2026-12-03] — Aceite da Tarefa #1 e conclusão da Tarefa #2

* Tarefa #1 aceita com o F5 validado pelo usuário fora do sandbox, a revisão dos controles pelo Antigravity, o commit `dc7286f` e a árvore de trabalho limpa antes das alterações da Tarefa #2. Conferida a exclusão de `.godot/`.
* Criados os três scripts de Resource em `scripts/resources/` e os quatro scripts em `autoload/`, com os UIDs gerados pela Godot. Registrados os singletons em `project.godot` e os grupos `world` e `players` na cena principal. Atualizados arquitetura, roteiro e diário.
* A Godot 4.6.1 iniciou a cena principal com Forward+ e sem erros de script. Em projeto temporário com importação limpa, foram validados os tipos globais, o acesso nominal aos quatro Autoloads, sinais, deduplicação de documentos, ordem das transições e rejeição de callbacks anteriores ao reinício. A sessão restrita continua registrando o erro ambiental de certificados.
* Tarefas #1 e #2 marcadas no roteiro. Próxima tarefa da fila: #3.

### [2026-12-03] — Alinhamento de escopo de gameplay e reordenação da cutscene (Antigravity)
* **Resumo:** Documentação ajustada a pedido do usuário para manter a gameplay enxuta (movimentação, luz portátil, inventário simples compartilhado entre Presente/Passado, esconderijos no mapa e futuros itens defensivos configurados no próprio item, sem acoplamento em `player.gd`).
* **Ajustes realizados:**
  * `GDD.md` — Explicita que a porta derrubada é um QTE/cutscene único de abertura e inclui o inventário simples, esconderijos e itens defensivos configuráveis por item.
  * `ARQUITETURA.md` — Remove `hold_duration` do `interactable.gd` (interação padrão por toque único `[F]`), reserva `hold_interaction_progress` apenas para a cutscene única da Fase 5 e documenta `ItemData`, `inventory_ui.tscn` e `hiding_spot.tscn`.
  * `ROTEIRO_MVP.md` — Simplifica a Tarefa #4 para toque único `[F]`, inclui o inventário simples na Tarefa #7 (Fase 3) e move a cutscene da porta derrubada para a Tarefa #14 (Fase 5).
  * `STATUS.md` — Registra a decisão arquitetural #6 e mantém a **Tarefa #3** (teto baixo do controlador FPS) como próxima da fila.
* **Pendência local:** Fazer `git commit` das alterações de documentação antes/junto ao próximo passo.

### [2026-12-03] — Aceite da Tarefa #3 (Codex CLI)

* Em `scenes/core/main.tscn`, adicionado um teto com colisão preso à parede esquerda, com vão livre de 1,30 m e percurso de 3 m. Marcados os quatro itens da Tarefa #3 em `ROTEIRO_MVP.md` e atualizado este diário.
* Validação automatizada na cena principal, com física Jolt e Forward+ na Godot 4.6.1. Em Segurar e Alternar, o personagem caminhou a 3,4 m/s, correu a 5,8 m/s, parou na entrada em pé e atravessou agachado. A tentativa de levantar dentro da passagem manteve a cápsula a 1,10 m, inclusive parado. Após sair, a cápsula voltou a 1,80 m.
* Conferidas a captura do mouse, a limitação de rotação vertical e a estabilidade da câmera ao parar sob o teto. O balanço durante o movimento foi menor ao agachar e maior ao correr. Os dois percursos passaram sem erro de script. Persiste a mensagem ambiental de certificados no sandbox.
* Próxima tarefa da fila — #4, interação por toque único e HUD.

### [2026-12-04] — Aceite da Tarefa #4: Sistema de Interação e Primeira Porta (Antigravity)

* **Resumo:** Implementada a base de interação por toque único (`[F]`) com `Interactable`, `InteractionRay` (`RayCast3D`) no jogador, `HUD` desacoplada via `EventBus.interaction_prompt_changed` e `DoorInteractable` com estados `CLOSED`, `OPEN` e `LOCKED` ligados ao `GameState`.
* **Arquivos criados:**
  * `scripts/interactables/interactable.gd` (e `.uid`) — componente/classe base `Interactable` com `can_interact(actor: Node3D)`, `get_prompt_text(actor: Node3D)` e `interact(actor: Node3D)`.
  * `scripts/ui/hud.gd` (e `.uid`) e `scenes/ui/hud.tscn` — retícula central sutil e `PromptLabel` atualizado exclusivamente por `EventBus.interaction_prompt_changed`.
* **Arquivos modificados:**
  * `scripts/interactables/door_interactable.gd` e `scenes/interactables/door.tscn` — substituída a abertura por proximidade por `DoorInteractable` com dobradiça (`Hinge` / `AnimatableBody3D`), rotação suave de 90°, trava opcional via `required_flag` no `GameState`, feedback `"Porta trancada"` com tremor curto e proteção contra fechar com corpo ocupando a soleira.
  * `scenes/player/player.tscn` e `scripts/player/player.gd` — adicionado `InteractionRay` (`target_position = (0, 0, -2.6)`), detecção por toque único (`not event.is_echo()`) e emissão de `EventBus.interaction_prompt_changed` apenas quando o texto ou a visibilidade mudam.
  * `scenes/core/main.tscn` — integrada a `HUD` e adicionada uma instância `LockedDoor` (`required_flag = "test_door_unlocked"`) ao lado da `Door` destrancada para testes.
  * `ARQUITETURA.md`, `ROTEIRO_MVP.md` e `STATUS.md` — atualizados para refletir `HUD`, `InteractionRay` e conclusão da Tarefa #4.
* **Validação executada (Godot 4.6.1, Forward+ / D3D12 / Jolt):**
  * `--headless --import` concluído com saída `0` e registro das classes globais `Interactable` e `DoorInteractable`.
  * Script automatizado de verificação (`verify_task4.gd`, executado em `--headless`) validou com saída `0` e `ALL_TASK4_CHECKS_PASSED`: prompt oculto ao iniciar, exibição única sem spam ao mirar, abertura/fechamento suaves a 90° em toque único, descarte de `echo`, bloqueio na soleira e retorno imediato ao sair da soleira, ocultação ao desviar a mira, oclusão por parede (`Left`), feedback `"Porta trancada"` sem a flag e desbloqueio/abertura após `GameState.set_flag("test_door_unlocked", true)`.
  * Teste gráfico em janela (`--quit-after 30` em Forward+ / D3D12 na GeForce RTX 4060 Ti) iniciou e encerrou com código `0` e zero erros/avisos de script ou cena.
* **Observação / Próxima tarefa:** Alterações locais ainda não commitadas na branch `dev` (aguardando revisão/commit conforme preferência do usuário). Próxima tarefa da fila: **Tarefa #5 — Sistema do Isqueiro (`lighter.tscn`)**.

### [2026-12-04] — Conferência da fila (Codex CLI)

* Conferidos os documentos de projeto e o estado do Git na branch `dev`. As alterações da Tarefa #4 aguardam revisão e commit. Apenas este diário foi atualizado nesta consulta.
* Nenhuma tarefa em andamento. A próxima é a #5, Sistema do Isqueiro.

### [2026-12-04] — Aceite da Tarefa #5 (Codex CLI)

* Criados `scripts/player/lighter.gd` e seu UID. Atualizados `scenes/player/lighter.tscn` e `scripts/player/player.gd` para oscilar a energia enquanto aceso, expor `is_lit` e emitir um sinal local para o áudio. Removidos o bloco central e sua colisão em `scenes/core/main.tscn`. Atualizados arquitetura, roteiro e diário.
* Teste gráfico na Godot 4.6.1 (Forward+/D3D12), com a sala escurecida durante o teste. Dois toques na tecla física T alternaram modelo e luz imediatamente, com um sinal por toque. A energia variou entre 2,20 e 2,75 nas amostras, com alcance de 4 m. A leitura dos pixels do piso confirmou a iluminação. Teste encerrado com código 0 e console gráfico sem erros. Na importação headless, o sandbox registrou as restrições conhecidas de certificados e gravação das preferências do editor.
* Sem bloqueios. As tarefas #4 e #5 aguardam o commit conjunto pelo usuário. Próxima tarefa da fila — #6, blocagem da Ala Norte no Presente.

### [2026-12-04] — Aceite da Tarefa #5.1 (Codex CLI)

* Alterados `scripts/player/lighter.gd`, `scripts/player/player.gd` e `scenes/player/lighter.tscn`. O jogador risca o isqueiro com T; o gesto mostra uma faísca. Cada tentativa tem chance crescente e a terceira sempre acende. A chama pode apagar após movimento acumulado. GDD, arquitetura e roteiro registram o comportamento e os parâmetros iniciais.
* Teste automatizado da cena principal na Godot 4.6.1 em headless e Forward+/D3D12. Probabilidades controladas reproduziram acerto na primeira, segunda e terceira tentativas, bloqueio de toques sobrepostos, gesto e faísca, proteção inicial, pausa do contador em repouso, perda ao andar, ciclo de reacendimento e extinção manual. Ambos passaram; o console gráfico saiu sem erros, e o headless registrou a restrição de certificados já conhecida.
* As probabilidades podem ser refinadas durante o playtest da Ala Norte. Sem bloqueios; próxima tarefa #6. O commit conjunto das tarefas #4, #5 e #5.1 fica com o usuário.

### [2026-12-04] — Ajuste da chama e aceite da Tarefa #5.2 (Codex CLI)

* Atualizados `scripts/player/player.gd` e `scripts/player/lighter.gd`. Cada verificação usa o modo de movimento atual: 15% agachado, 30% andando e 60% correndo. Mantidos os intervalos da #5.1.
* Em `scripts/interactables/door_interactable.gd`, o painel atravessa o jogador durante a abertura e só recupera a colisão quando o giro termina e sua posição final fica livre. Atualizados GDD, arquitetura, roteiro e diário.
* Teste na cena principal em Godot 4.6.1 headless/Jolt: conferidos os três valores padrão e a seleção por movimento com probabilidades controladas. Abrir por dentro preservou a posição do jogador no arco e no destino da folha. Verificados o bloqueio físico com a porta aberta e fechada e a proteção da soleira. Teste final com saída 0, sem erros de script. Persiste o erro ambiental de certificados do sandbox.
* Sem bloqueios. Próxima tarefa da fila: #6, blocagem da Ala Norte no Presente.

### [2026-12-04] — Fechamento da porta e ajuste de probabilidades

* Em `scripts/interactables/door_interactable.gd`, aplicada ao fechamento a mesma suspensão de colisão durante o giro. A soleira deve estar livre para iniciar o fechamento. Se o jogador entrar durante o giro, a folha espera o espaço ficar livre antes de recuperar a colisão.
* Em `scripts/player/lighter.gd`, somados 20 pontos percentuais à chance de apagar por verificação: 35% agachado, 50% andando e 80% correndo. Atualizados GDD, arquitetura e roteiro.
* Teste da cena principal na Godot 4.6.1 headless/Jolt confirmou os três valores, seleção por movimento, ausência de empurrão nos dois sentidos e colisão após desocupar a posição final. Saída 0; apenas a restrição ambiental de certificados já registrada. Sem bloqueios. Próxima tarefa: #6, blocagem da Ala Norte.

### [2026-12-04] — Regressão de interação da porta e cadência do isqueiro (Codex CLI)

* Em `door_interactable.gd`, `door.tscn` e `player.tscn`, a folha permanece na camada 3 para interação. Só a camada física 1 é suspensa durante o giro. A mira também detecta a folha por dentro. Destrancar a porta já fechada dispensa o tween.
* Em `player.gd`, o tratamento de comandos descarta a repetição automática da tecla. Em `lighter.gd`, a primeira verificação ocorre aos 45 s de movimento desde a ignição e as seguintes a cada 10 s de movimento. Atualizados `GDD.md`, `ROTEIRO_MVP.md`, `ARQUITETURA.md` e este diário, inclusive as chances de ignição de 30%, 70% e 100% e a árvore de scripts.
* Três verificações na cena principal com Godot 4.6.1 headless passaram com saída 0. Confirmados desbloqueio sob a mira, uma emissão da HUD por giro mantendo a mira na folha, interação de dentro do painel, ausência de empurrão e recuperação da colisão. Verificados echo de T/C, tentativas de ignição, repouso e novo sorteio 10 s após sobreviver ao primeiro. O console final registrou apenas a restrição ambiental de certificados do Windows.
* Sem bloqueios. Próxima tarefa da fila — #6, blocagem da Ala Norte no Presente.

### [2026-12-04] — Isqueiro em repouso (Codex CLI)

* Ajustados `scripts/player/player.gd` e `scripts/player/lighter.gd` para contar tempo de jogo mesmo parado. A chance por sorteio em repouso é 15%, inclusive agachado sem andar. Sincronizados GDD, roteiro e arquitetura.
* Teste headless da cena principal na Godot 4.6.1 confirmou o padrão de 15% e, com sorteios controlados, a primeira verificação aos 45 s em pé e a segunda aos 55 s agachado sem deslocamento. Saída 0. O console registrou a restrição conhecida de certificados do Windows.
* Sem bloqueios. Próxima tarefa — #6, blocagem da Ala Norte no Presente.
