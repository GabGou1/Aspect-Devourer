# STATUS.md — Diário de Bordo do Projeto (`Aspect-Devourer`)

> **REGRA OBRIGATÓRIA:** Todo agente (**Antigravity** ou **Codex CLI**) deve **ler este arquivo antes de iniciar qualquer tarefa** e **atualizá-lo ao encerrar qualquer tarefa**.

---

## Estado Atual

* **Última atualização:** 2026-12-07
* **Último agente ativo:** Antigravity
* **Fase atual:** Fase 2 em andamento — Tarefa #6 (Safe Room, salão comum, ambos os corredores e Quarto do Pai conectados na planta intacta).
* **Repositório Git:** Ativo na branch dev
* **Engine alvo:** Godot 4.x (GDScript 2.0 tipado, Forward+)

---

## Fila de Tarefas

* **Em andamento:** Tarefa #6 — Blocagem Greybox da Ala Norte (Presente) *(planta intacta conectada aguardando revisão do usuário)*.
* **Próxima tarefa:** Concluir Tarefa #6 após revisão da ala intacta (`wing_north_controller.tscn`, variação `wing_north_present.tscn` sombria, `NavigationRegion3D` excluindo a Safe Room e waypoints de patrulha).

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

### [2026-12-06] — Conferência da retomada (Codex CLI)

* Conferidos os documentos e o Git. A branch `dev` estava limpa e alinhada à referência local `origin/dev`. Apenas este diário foi atualizado na consulta.
* Fase 1 concluída, sem tarefa em andamento ou bloqueio registrado. A próxima é a #6, blocagem da Ala Norte no Presente.

### [2026-12-06] — Tarefa #6 (Parte 1): Blocagem Greybox do Quarto do Pai Intacto (Antigravity)

* **Resumo:** Construída a cena modular da blocagem 3D do Quarto do Pai intacto (abertura tranquila) com base no painel direito (1º andar) de `C:\Users\death\Desktop\Quick\Webtoon\Planta interna HP.clip` — identificado como o quarto comum de paciente no quadrante inferior direito do bloco central 2×2 (hachurado, distinto do quarto acolchoado à esquerda e com parede externa sul voltada para os fundos do hospital). Ajustada a altura da protagonista para `1,65 m` preservando `scenes/core/main.tscn` e todos os controles atuais.
* **Arquivos criados:**
  * `scenes/levels/wing_north/father_room_intact.tscn` — cena modular do Quarto do Pai (origem `(0, 0, 0)` no piso do canto interno noroeste; `+X` Leste, `+Z` Sul/fundos), contendo piso, teto, paredes, volume fechado do banheiro em L, batente e porta interativa `EntranceDoor` (usando `door_interactable.gd`), janela externa sul com peitoril, esquadria, montante central e `WindowGlass` com colisão física, cama, escrivaninha, cadeira, luminária de teto e `Marker3D`s de referência.
  * `scenes/levels/wing_north/father_room_review.tscn` — cena jogável de revisão em primeira pessoa instanciando `father_room_intact.tscn`, um patamar temporário de corredor na entrada leste, plano de horizonte externo (1º andar acima do solo) sem floresta, `WorldEnvironment` diurno tranquilo, `DirectionalLight3D` entrando pela janela, `Player`, `HUD` e `PauseMenu` com o sinal de configurações conectado.
* **Arquivos modificados:**
  * `scenes/player/player.tscn` e `scripts/player/player.gd` — estatura em pé ajustada de `1,80 m` para `1,65 m` (`STANDING_HEIGHT = 1.65`), agachado para `1,05 m` (`CROUCH_HEIGHT = 1.05`) e offset de câmera para `0,13 m` (olhos a `1,52 m` em pé e `0,92 m` agachado), mantendo intactos movimentação, isqueiro, interação e pausa.
  * `STATUS.md` — atualizado mantendo a **Tarefa #6 em aberto** em `ROTEIRO_MVP.md` até revisão do usuário.
* **Medidas assumidas (escala derivada da planta ~25,8 px/m, cama e estatura `1,65 m`):**
  * **Protagonista:** altura em pé `1,65 m` (olhos `1,52 m`), agachada `1,05 m` (olhos `0,92 m`), raio da cápsula `0,32 m`.
  * **Quarto (vão interno):** `5,00 m` (L↔O) × `5,35 m` (N↔S) × `2,90 m` de pé-direito; paredes internas `0,18 m`; parede externa sul `0,24 m`.
  * **Recorte fechado do banheiro (canto NO):** `1,85 m` (X) × `2,10 m` (Z) × `2,90 m` (h), formando a planta em L fiel ao desenho (interior do banheiro e ventilação ficam para etapa posterior).
  * **Entrada (parede Leste, junto ao canto NE):** vão livre de `0,96 m` × `2,15 m`; folha `0,94 m` × `2,10 m` × `0,05 m`; maçaneta a `1,00 m`; dobradiça no batente sul abrindo `90°` para dentro do quarto.
  * **Janela externa (parede Sul, voltada aos fundos):** vão de `2,40 m` de largura (`x = 2,15..4,55 m`) × `1,35 m` de altura (`y = 0,90..2,25 m`); peitoril a `0,90 m`; `WindowGlass` (`2,28 m` × `1,26 m` × `0,04 m`) com colisão física e sem projeção de sombra para entrada de luz.
  * **Cama (canto SO, junto à parede sul, travesseiro a oeste):** `2,00 m` × `1,00 m`; topo do colchão a `0,55 m`; cabeceira `0,98 m`; peseira `0,72 m`; corredor livre de `2,19 m` ao norte e `1,26 m` entre os pés da cama e a escrivaninha (acesso desobstruído até a janela).
  * **Escrivaninha (canto SE, junto à parede sul):** `1,60 m` × `0,78 m` × `0,75 m` de altura.
  * **Cadeira (face norte da escrivaninha, voltada para o sul/janela):** assento `0,46 m` × `0,46 m` a `0,45 m` de altura; encosto até `0,86 m`.
* **Validação executada (Godot 4.6.1, D3D12/Forward+ e headless):**
  * `--headless --import` concluído com código `0` e console limpo.
  * Script automatizado (`verify_father_room.gd`, saída `0`, `ALL_FATHER_ROOM_CHECKS_PASSED`) validou: cápsula `1,65 m` e olhos `1,52 m`; detecção e abertura da `EntranceDoor` (`[F] Abrir porta`) para dentro do quarto; passagem livre pela entrada; circulação ao lado da cama e colisão com a cama; chegada ao peitoril da janela sem atravessar; colisão física direta no `WindowGlass` na altura dos olhos (`1,52 m`) por raycast e shape query; regressão em `scenes/core/main.tscn` confirmando bloqueio em pé e passagem agachada sob o teto baixo de `1,30 m`.
  * Execução gráfica Forward+ (D3D12 / GeForce RTX 4060 Ti) validada sem erros/avisos no console, com inspeção visual da entrada, interior e vista pela janela.
* **Pendências / Próximo passo:** Aguardando revisão em primeira pessoa do usuário em `scenes/levels/wing_north/father_room_review.tscn` (escala, câmera e proporções). **Tarefa #6 permanece em aberto.**

### [2026-12-06] — Tarefa #6 (Parte 1 — Revisão): Cama com Vão Inferior, Rodapé, Lixeira, Interruptor e Referências Militares (Antigravity)

* **Resumo:** Aplicados os ajustes solicitados após a primeira revisão em primeira pessoa do Quarto do Pai intacto.
* **Arquivos criados / modificados:**
  * `scripts/interactables/light_switch_interactable.gd` (e `.uid`) — novo componente `LightSwitchInteractable` (`extends Interactable`, GDScript 2.0 tipado) que alterna a luz alvo (`CeilingLight`), o brilho emissivo da luminária (`CeilingFixture`) e a inclinação da tecla física do interruptor, exibindo `[F] Apagar luz` / `[F] Acender luz`.
  * `scenes/levels/wing_north/father_room_intact.tscn` —
    * **Cama hospitalar com vão inferior aberto:** base sólida substituída por 4 pés de canto (`0,38 m` de vão livre do piso até o estrado, cabeceira e peseira abertas embaixo; topo do colchão a `0,62 m`) com colisores separados (plataforma superior + 4 pés), mantendo espaço físico aberto embaixo para o futuro esconderijo;
    * **Rodapé (`Baseboards`):** `0,10 m` de altura × `0,024 m` de espessura contornando todas as paredes internas do quarto e o volume em L do banheiro;
    * **Lixeira (`TrashCan`):** cesto cilíndrico (`r = 0,13 m`, `h = 0,34 m`) com interior escuro e colisão posicionado ao lado esquerdo da escrivaninha sem obstruir o acesso à janela;
    * **Interruptor (`LightSwitch`):** instalado na parede norte ao lado do trinco da porta (`x = 4,72 m`, `y = 1,15 m`), fora do arco da folha aberta, ligado ao `CeilingLight` e `CeilingFixture`;
    * **Referências militares sobre a escrivaninha (`DeskProps`):** porta-retrato em pé com espaço de foto em branco (`MilitaryPhotoFrame`) e estojo aberto de madeira/veludo com 3 medalhas militares (`MilitaryMedalCase`).
  * `ARQUITETURA.md` e `STATUS.md` — atualizados com `light_switch_interactable.gd` e o novo registro. **Tarefa #6 segue em aberto** aguardando validação final do quarto.
* **Validação executada (Godot 4.6.1, headless e Forward+/D3D12):**
  * `--headless --import` com saída `0` e geração de `.uid` de `light_switch_interactable.gd`.
  * `verify_father_room.gd` concluído com saída `0` e `ALL_FATHER_ROOM_CHECKS_PASSED`: confirmados vão físico aberto sob a cama (`1,60 × 0,30 × 0,78 m` com `0` colisões), bloqueio pelo colchão/estrado, detecção e alternância do `LightSwitch` (`[F] Apagar luz` ↔ `[F] Acender luz` desligando e religando `CeilingLight`), passagem livre até o peitoril da janela com colisão no `WindowGlass` e regressão de `main.tscn`.
  * Renderização Forward+ (D3D12 / GeForce RTX 4060 Ti) validada sem erros/avisos com inspeção visual da cama aberta embaixo, rodapé, lixeira, interruptor (luz acesa e apagada) e referências militares sobre a escrivaninha.

### [2026-12-06] — Tarefa #6 (Parte 1 — Ajustes Finais do Quarto): Cortina, Interruptor à Direita e Armário (Antigravity)

* **Resumo:** Aplicados os últimos ajustes pedidos na revisão do Quarto do Pai intacto em `scenes/levels/wing_north/father_room_intact.tscn`.
* **Alterações realizadas:**
  * **Cortina na janela (`Window/Curtains`):** varão metálico (`2,76 m`, `y = 2,34 m`) com suportes/ponteiras e dois painéis abertos em pregas (`y = 0,82..2,34 m`) nas laterais da janela, mantendo `~1,98 m` de vista central livre para o exterior e sem colidir com a escrivaninha.
  * **Interruptor movido para a direita da porta (`LightSwitch`):** reposicionado da parede norte para a parede leste à direita da porta vista de dentro do quarto (`x = 5,00 m`, `y = 1,15 m`, `z = 1,38 m`, voltado para `-X`).
  * **Armário estático ao lado da cama (`Furniture/Wardrobe`):** guarda-roupa de duas portas fechado (`0,62 m` profundidade × `2,05 m` altura × `1,09 m` largura, com base, moldura superior, puxadores e colisão sólida) encostado na parede oeste ao lado da cama (`z = 2,825..3,875 m`), já em escala adequada para futuro esconderijo sem interação nesta etapa.
  * **Porta estática do banheiro (`Doorway/BathroomDoor`):** porta fechada sem interação (`0,82 m` × `2,10 m`, batente, moldura superior e maçaneta a `1,00 m`) instalada na parede leste do volume do banheiro (`x = 1,85 m`, `z = 1,08..1,90 m`), com rodapé da parede leste dividido nos batentes.
  * `STATUS.md` atualizado; **Tarefa #6 permanece em aberto** aguardando validação final para avançar ao restante da Ala Norte.
* **Validação executada (Godot 4.6.1, headless e Forward+/D3D12):** `verify_father_room.gd` saiu com código `0` (`ALL_FATHER_ROOM_CHECKS_PASSED`) validando mira e alternância do `LightSwitch` à direita da porta, colisão do `Wardrobe`, circulação ao lado da cama e vão inferior aberto, acesso livre à janela com colisão no `WindowGlass` e regressão de `main.tscn`. Renderização Forward+ inspecionada visualmente (incluindo `BathroomDoor`) sem erros ou avisos no console.

### [2026-12-06] — Tarefa #6 (Parte 2): Blocagem Greybox da Safe Room Intacta + `SafeRoomZone` (Antigravity)

* **Resumo:** Construída a cena modular da **Safe Room** (sala de observação dos funcionários no canto superior esquerdo do 1º andar em `Planta interna HP.clip`), usando a mesma escala da planta (`25,8 px/m`) e o cenário de revisão ao **pôr do sol**. Sincronizadas em `GDD.md` e `ARQUITETURA.md` as definições canônicas da abertura ao pôr do sol, desabamento do Quarto do Pai no Presente e mecânica de porta trancada vs esconderijo na Safe Room.
* **Arquivos criados:**
  * `scripts/world/safe_room_zone.gd` (e `.uid`) e `scenes/interactables/safe_room_zone.tscn` — `Area3D` (`class_name SafeRoomZone`) genérica para nós do grupo `players` emitindo `EventBus.safe_room_entered` / `safe_room_exited` e limpando ocupantes ao sair da árvore.
  * `scenes/levels/wing_north/safe_room_intact.tscn` — cena modular da Safe Room (origem `(0, 0, 0)` no piso do canto interno noroeste; `+X` Leste, `+Z` Sul), com:
    * Vão interno `10,30 m` (L↔O) × `3,20 m` (N↔S) × `2,90 m` pé-direito; paredes externas N/O `0,24 m`, paredes internas S/L `0,18 m`, rodapé contornando todo o perímetro.
    * **Janela interna de observação em L com vidro fumê unidirecional (`ObservationWindow`):** faixa horizontal (`y = 0,95..2,05 m`) cobrindo `7,70 m` na parede sul (`x = 2,60..10,30 m`) e `2,95 m` na parede leste (`z = 0,25..3,20 m`) com colisão física (`SouthGlass` / `EastGlass`), transparente fumê de dentro para fora e espelho escuro opaco de fora para dentro.
    * **Porta de entrada (`SafeRoomDoor`):** na parede sul à esquerda (`x = 1,24..2,28 m`, vão `0,96 × 2,15 m`), abrindo `90°` para dentro, com detalhe visual de ferrolho interno e interruptor `LightSwitch` no pilar ao lado (`x = 2,44 m`, `y = 1,15 m`) controlando as duas luminárias de teto (`CeilingLightWest` e `CeilingLightEast`).
    * **Mobiliário conforme a planta:** `DocumentCounter` (`3,90 × 0,74 × 0,88 m`) com pilhas de documentos na parede norte à esquerda; `HidingWardrobe` (`3,90 × 0,72 × 2,15 m`, banco de armários altos para esconderijo) na parede norte à direita; `ObservationDesk` (`2,70 × 0,88 × 0,75 m`) na parede leste com gaveteiros de 3 gavetas à esquerda e à direita + `DeskChair`; **3 araras de jalecos** (`CoatRack1..3` com base em cruz e jalecos pendurados) junto à parede sul; `SafeRoomZone` e marcadores `ArrivalPoint` e `InvestigationTablePoint`.
  * `scenes/levels/wing_north/safe_room_review.tscn` — cena jogável de revisão ao **pôr do sol** com área externa de preview contendo 3 mesas redondas do salão comum (para validar a visão panorâmica pelo vidro em L por dentro e a opacidade do espelho fumê por fora), `Player`, `HUD` e `PauseMenu`.
* **Arquivos modificados:**
  * `scripts/interactables/light_switch_interactable.gd` — adicionados `additional_light_paths` e `additional_fixture_paths` (retrocompatível com `father_room_intact.tscn`) para um interruptor controlar múltiplas luminárias.
  * `GDD.md`, `ARQUITETURA.md` e `STATUS.md` — atualizados com a estrutura narrativa/arquitetural da abertura ao pôr do sol, Safe Room de observação e bloqueio do Quarto do Pai no Presente. **Tarefa #6 permanece em aberto.**
* **Validação executada (Godot 4.6.1, headless e Forward+/D3D12):**
  * `--headless --import` com código `0` registrando `LightSwitchInteractable` e `SafeRoomZone`.
  * `verify_safe_room.gd` saiu com código `0` (`ALL_SAFE_ROOM_CHECKS_PASSED`): abertura da `SafeRoomDoor` para dentro, entrada/saída disparando `EventBus.safe_room_entered` e `safe_room_exited` uma vez cada, `LightSwitch` desligando/religando ambas as luzes, circulação de ponta a ponta até a `ObservationDesk` e colisão física em `SouthGlass` e `EastGlass` na altura dos olhos (`1,52 m`).
  * Regressão completa de `verify_father_room.gd` (incluindo `main.tscn`) aprovada com código `0` (`ALL_FATHER_ROOM_CHECKS_PASSED`).
  * Renderização Forward+ (D3D12 / GeForce RTX 4060 Ti) validada sem erros/avisos com inspeção visual confirmando espelho escuro opaco por fora e visão panorâmica fumê por dentro sob pôr do sol.
* **Pendências / Próximo passo:** Aguardando revisão em primeira pessoa da Safe Room (`scenes/levels/wing_north/safe_room_review.tscn`) para confirmar escala e layout antes de montar o corredor e o salão comum.

### [2026-12-06] — Tarefa #6 (Parte 2 — Ajustes): Porta Padrão Unificada, Segurar `[F]` para Trancar e Mesas da Recreação (Antigravity)

* **Resumo:** Unificado o modelo da porta do Quarto do Pai em uma cena modular reutilizável sem frestas, habilitado o trancamento/destrancamento manual segurando `[F]`, removida a trava de fechamento com jogador na soleira e ampliadas as mesas redondas da área de recreação com cadeiras.
* **Arquivos criados / modificados:**
  * `scenes/interactables/hospital_door.tscn` — cena reutilizável com exatamente o modelo da porta do Quarto do Pai (batentes, guarnição superior, batentes internos/stops que eliminam qualquer fresta de luz nas laterais e topo, folha `0,956 × 2,108 × 0,05 m` e maçaneta a `1,00 m`), preservando `door.tscn` para `main.tscn`.
  * `scenes/levels/wing_north/father_room_intact.tscn` e `scenes/levels/wing_north/safe_room_intact.tscn` — entrada do Quarto do Pai, porta do banheiro (`interaction_enabled = false`) e porta da Safe Room (`can_manual_lock = true`) todas padronizadas usando `hospital_door.tscn`.
  * `scripts/interactables/interactable.gd`, `scripts/interactables/door_interactable.gd`, `scripts/player/player.gd`, `scripts/ui/hud.gd` e `scenes/ui/hud.tscn` —
    * Removida a trava de fechamento na soleira: fechar a porta estando no vão sempre fecha suavemente atravessando o jogador sem empurrá-lo, recuperando a colisão física assim que o jogador sai do volume da folha;
    * Adicionado suporte opcional `can_manual_lock` (`0,65 s` segurando `[F]` com `HoldProgressBar` na HUD via `EventBus.hold_interaction_progress`) para trancar (inclusive fechar e trancar estando aberta) e destrancar a porta da Safe Room, mantendo toque único imediato em portas comuns e interruptores.
  * `scenes/levels/wing_north/safe_room_review.tscn` — mesas redondas ampliadas para `2,30 m` de diâmetro (`r = 1,15 m`) com cadeiras de 4 pés ao redor (2 nas mesas 1 e 2; 3 na mesa 3, conforme a planta).
  * `ARQUITETURA.md` e `STATUS.md` — atualizados mantendo a **Tarefa #6 em aberto**.
* **Validação executada (Godot 4.6.1, headless e Forward+/D3D12):**
  * `--headless --import` com saída `0`.
  * `verify_safe_room.gd` (`ALL_SAFE_ROOM_CHECKS_PASSED`) validou fechamento atravessando jogador na soleira e re-solidificação ao afastar, segurar `[F]` para trancar/destrancar, bloqueio de toque enquanto trancada, fechar-e-trancar estando aberta, `SafeRoomZone` e colisão nos vidros em L.
  * `verify_father_room.gd` (`ALL_FATHER_ROOM_CHECKS_PASSED`) confirmou integridade do Quarto do Pai e `main.tscn`.
  * Renderização Forward+ (D3D12 / GeForce RTX 4060 Ti) validada sem erros/avisos com inspeção visual confirmando vedação total sem frestas na porta da Safe Room, porta do banheiro unificada e mesas/cadeiras ampliadas na recreação.

### [2026-12-06] — Revisão das plantas do hospital (Codex CLI)

* Conferidas as plantas externa e interna do autor e sua relação com o percurso do MVP. A proposta de abertura tranquila antecede a abertura sob a porta prevista no roteiro. A posição do Quarto do Pai e da Safe Room ainda precisa ser identificada na planta.
* Apenas este diário foi atualizado. A fila segue na tarefa #6. Subsolo e floresta estão em planejamento.

### [2026-12-06] — Definição dos atos e orientação para o Quarto do Pai

* O autor situou o Ato 1 no primeiro andar. A sala segura é a sala dos funcionários no canto superior esquerdo, com vidro para observar o monstro. O Quarto do Pai é o quarto comum no setor inferior direito, distinto do acolchoado. O quarto e a escadaria têm vista para a floresta. A Sala de Arquivos do térreo é a sala segura do Ato 2. A floresta pertence ao Ato 3.
* Preparada a orientação para o Antigravity blocar apenas o Quarto do Pai intacto, como primeira parte da #6. A ventilação do banheiro e os bloqueios de acesso ficam para a etapa desses ambientes. Apenas este diário foi alterado. A revisão do quarto pelo autor precede a expansão da ala.

### [2026-12-06] — Tranca interna da sala de observação (Codex CLI)

* Alterados `safe_room_intact.tscn`, `door_interactable.gd`, `safe_room_zone.gd`, `player.gd`, arquitetura e diário. A lingueta gira ao completar o gesto. O ator precisa permanecer dentro da sala. A soleira e o corredor não habilitam o gesto nem a indicação de destrancar.
* Testadas as entradas de F, o cancelamento ao sair, a rotação nos dois sentidos, o fechamento com trava por dentro e a abertura por fora quando destrancada. Testes em headless e Forward+/D3D12 passaram. Console gráfico limpo. O headless registrou a restrição conhecida de certificados. Inspecionadas imagens do quarto, do salão visto pelo vidro e da tranca. Sem bloqueios.

### [2026-12-06] — Mobiliário e pôr do sol da abertura (Codex CLI)

* Em `safe_room_review.tscn` e `safe_room_intact.tscn`, ajustadas posições e orientações fixas das sete cadeiras do salão e da cadeira de observação. Em `father_room_intact.tscn`, o gaveteiro esquerdo da escrivaninha recebeu duas frentes com puxadores. A cadeira do pai continua alinhada.
* Criada `opening_sunset.tscn`, usada por `father_room_review.tscn` e `safe_room_review.tscn`. O GDD registra a passagem para o escuro no início do terror e a arquitetura identifica a cena compartilhada.
* Conferidos o sol pela janela, as duas gavetas vistas da cadeira e a disposição das mesas em capturas da Godot 4.6.1 Forward+/D3D12. Console sem erros. Sem bloqueios. Próximo trecho da #6: conectar os ambientes intactos pelo corredor e salão comum.

### [2026-12-06] — Tarefa #6 (Parte 3): Salão Comum e Os Dois Corredores Conectados ao Quarto do Pai (Antigravity)

* **Resumo:** Revisados os aprimoramentos recentes do Codex CLI (`manual_lock_zone` + `is_actor_past_threshold`, giro da lingueta, `opening_sunset.tscn`, ajuste fino das 7 cadeiras da recreação e gaveteiro do Quarto do Pai) e construída a ala intacta conectada unindo **Safe Room → Salão Comum → Corredor Esquerdo e Corredor Direito → Quarto do Pai** na escala exata da planta (`25,8 px/m`).
* **Arquivos criados:**
  * `scenes/levels/wing_north/wing_north_intact.tscn` — cena modular da ala intacta (`25,60 m` L↔O × `19,85 m` N↔S × `2,90 m` de pé-direito), instanciando `safe_room_intact.tscn` em `(0, 0, 0)` e `father_room_intact.tscn` em `(12,50, 0, 14,50)` sem sobreposição de piso/teto/paredes, contendo:
    * **Salão Comum (`z = 0..9,25 m`):** fechado por paredes e teto completos com rodapé, abrigando as 3 mesas redondas e 7 cadeiras (posições polidas pelo Codex CLI) e 4 luminárias de teto (`HallLamp1..4`).
    * **Corredor Esquerdo (`x = 4,80..7,35 m`, largura `2,55 m`, `z = 9,25..19,85 m`):** entre o volume fechado do depósito/quarto acolchoado e o bloco dos quartos, com paredes, teto, rodapé e 3 luminárias de teto (`LeftCorridorLamp1..3`).
    * **Corredor Direito (`x = 17,68..20,15 m`, largura `2,47 m`, `z = 9,25..19,85 m`):** entre o bloco dos quartos e o volume da lavanderia/banheiro coletivo, dando acesso direto à porta interativa do Quarto do Pai (`z = 14,63..15,67 m`), com paredes, teto, rodapé e 3 luminárias de teto (`RightCorridorLamp1..3`).
  * `scenes/levels/wing_north/wing_north_intact_review.tscn` — cena jogável de revisão da ala inteira conectada usando `opening_sunset.tscn`, `wing_north_intact.tscn`, plano de horizonte externo ao sul da janela do Quarto do Pai, `Player`, `HUD` e `PauseMenu`.
* **Arquivos modificados:**
  * `ARQUITETURA.md` e `STATUS.md` — atualizados mantendo `main.tscn`, `father_room_review.tscn`, `safe_room_review.tscn` intactas e a **Tarefa #6 em aberto**.
* **Validação executada (Godot 4.6.1, headless e Forward+/D3D12):**
  * `--headless --import` concluído com código `0`.
  * `verify_wing_intact.gd` saiu com código `0` (`ALL_WING_INTACT_CHECKS_PASSED`): entrada/saída na Safe Room (`EventBus.safe_room_entered`/`exited`), percurso completo pelo Corredor Esquerdo até o fundo, travessia do Salão Comum até o Corredor Direito, percurso completo pelo Corredor Direito, detecção e abertura da porta do Quarto do Pai e chegada à janela com colisão no `WindowGlass`.
  * Renderização Forward+ (D3D12 / GeForce RTX 4060 Ti) validada sem erros/avisos com inspeção visual do salão fechado, ambos os corredores iluminados, porta do Quarto do Pai no corredor direito e visão panorâmica de dentro da Safe Room pelo vidro fumê em L.
* **Pendências / Próximo passo:** Aguardando revisão do usuário em `scenes/levels/wing_north/wing_north_intact_review.tscn` para avançar para o fechamento da Tarefa #6 (`wing_north_controller.tscn`, `wing_north_present.tscn` sombrio, `NavigationRegion3D` e waypoints).

### [2026-12-06] — Tarefa #6 (Parte 3 — Reorganização Modular): Montagem Direta na `wing_north_intact_review.tscn` (Antigravity)

* **Resumo:** Removido o invólucro intermediário `wing_north_intact.tscn` e extraída a peça modular `corridors_intact.tscn` (apenas Salão Comum + os dois corredores). Agora `wing_north_intact_review.tscn` instancia diretamente lado a lado na árvore de cena `SafeRoomIntact` (`safe_room_intact.tscn`), `FatherRoomIntact` (`father_room_intact.tscn`) e `CorridorsAndHall` (`corridors_intact.tscn`), consolidando o fluxo modular "cria cada ambiente separado e encaixa direto na cena da ala".
* **Arquivos alterados:** criado `scenes/levels/wing_north/corridors_intact.tscn`, removido `scenes/levels/wing_north/wing_north_intact.tscn`, removidas as cenas de revisão isoladas obsoletas (`father_room_review.tscn` e `safe_room_review.tscn`) mantendo `wing_north_intact_review.tscn` como única cena jogável de revisão da ala, atualizados `ARQUITETURA.md` e `STATUS.md`.
* **Validação (Godot 4.6.1, headless e Forward+/D3D12):** `--headless --import`, `verify_wing_intact.gd` (`ALL_WING_INTACT_CHECKS_PASSED`) e boot gráfico Forward+ (`--quit-after 30`) concluídos com saída `0` e console limpo. **Tarefa #6 segue em aberto.**

### [2026-12-06] — Tarefa #6 (Parte 3 — Detalhes do Salão Comum): Janela Norte, Quadros de Avisos e Lixeira (Antigravity)

* **Resumo:** Adicionados os três elementos identificados na planta do salão comum em `scenes/levels/wing_north/corridors_intact.tscn` e ampliado o plano de horizonte externo em `scenes/levels/wing_north/wing_north_intact_review.tscn`.
* **Alterações realizadas:**
  * **Janela Norte ao lado da Safe Room (`HallNorthWindow`):** abertura de `4,80 m` (`x = 11,00..15,80 m`) × `1,35 m` (`y = 0,90..2,25 m`, peitoril a `0,90 m`) na parede norte logo à direita da Safe Room, dividida em 3 folhas com esquadria, peitoril e vidro com colisão (`Glass`, sem sombra para passagem da luz do pôr do sol).
  * **Quadros de avisos com papéis em branco (`BulletinBoard/Panel1..3`):** 3 murais de cortiça com moldura de madeira na parede norte do bloco dos quartos (`z = 9,235 m`, `y = 1,45 m`, posições `x = 10,58 / 12,15 / 14,36 m` conforme as 3 barras da planta), preenchidos com folhas A4/bilhetes em branco e tachinhas vermelhas.
  * **Lixeira do salão (`HallTrashCan`):** cesto cilíndrico de corredor (`r = 0,20 m`, `h = 0,62 m`, borda, interior escuro e colisão sólida) posicionado à esquerda dos murais (`x = 9,36 m`, `z = 8,92 m`) exatamente no círculo desenhado na planta.
  * **`ExteriorHorizonGround` (`wing_north_intact_review.tscn`):** ampliado para `120 × 130 m` cobrindo tanto o lado sul (Quarto do Pai) quanto o lado norte (nova janela do salão).
* **Validação (Godot 4.6.1, headless e Forward+/D3D12):** `verify_wing_intact.gd` (`ALL_WING_INTACT_CHECKS_PASSED`) confirmou colisão no `HallNorthWindow/Glass`, colisão na `HallTrashCan` e todo o percurso da ala; capturas Forward+ confirmaram vista do pôr do sol pela janela norte, murais e lixeira sem erros no console. **Tarefa #6 segue em aberto.**

### [2026-12-06] — Janela panorâmica e jalecos na ala integrada (Codex CLI)

* Em `corridors_intact.tscn`, a janela norte passou a ocupar 12 × 2,10 m, com peitoril a 0,55 m. Em `wing_north_intact_review.tscn`, a vista ganhou um horizonte costeiro estático com o shader `north_coast_backdrop.gdshader`.
* Em `safe_room_intact.tscn`, as duas araras ocupadas usam o modelo `assets/models/hanging_lab_coat.glb` e seus metadados de importação. Variadas a escala e a orientação. Atualizada a arquitetura.
* Na cena integrada, conferidos em Forward+/D3D12 a vista do corredor, os jalecos e 20 pontos de colisão no vidro. Console gráfico sem erros. Importação headless concluída com as restrições ambientais conhecidas de certificados e preferências. Sem bloqueios. A tarefa #6 segue aberta para a ala do Presente e sua navegação.

### [2026-12-06] — Tarefa #6 (Parte 3 — Encerramento do Dia): Sol Único no Janelão Norte e Outros 3 Quartos dos Pacientes (Antigravity)

* **Resumo:** Alinhada a luz direcional do pôr do sol com o janelão panorâmico norte (eliminando o sol duplicado e o reflexo especular redondo na janela sul do Quarto do Pai) e construídos os outros 3 quartos de pacientes vazios com portas interativas `hospital_door.tscn`.
* **Arquivos criados / modificados:**
  * `scenes/levels/wing_north/opening_sunset.tscn` — `SunsetLight` girada para `rotation = Vector3(-0.14, 3.04, 0)` com `sky_mode = 1` (`SKY_MODE_LIGHT_ONLY`), direcionando a luz dourada do pôr do sol da costa norte diretamente pelo janelão panorâmico para dentro do salão sem duplicar o disco solar do céu na janela sul.
  * `scenes/levels/wing_north/patient_rooms_empty_intact.tscn` — cena modular dos outros 3 quartos comuns do bloco 2×2 sem móveis (`NO`, `SO` e `NE`), com piso, teto, paredes, recortes fechados dos banheiros centrais em L, luminárias de teto, 3 portas interativas `hospital_door.tscn` (`DoorNW`, `DoorSW`, `DoorNE`) e janela sul com colisão no quarto `SO` (`SWWindow`).
  * `scenes/levels/wing_north/corridors_intact.tscn` e `scenes/levels/wing_north/wing_north_intact_review.tscn` — removidos os blocos sólidos provisórios (`PatientLeftBlock`, `PatientTopRightBlock`), ajustado o piso do corredor esquerdo (`x = 4,80..7,35 m`, sem sobreposição), divididos os rodapés nos novos vãos de porta e instanciado `PatientRoomsEmptyIntact` diretamente em `wing_north_intact_review.tscn`.
  * `scenes/levels/wing_north/father_room_intact.tscn` — ajustado `GlassMat` para `specular_mode = 2` (`SPECULAR_DISABLED`, sem `metallic`) para eliminar o reflexo circular da lâmpada do teto que parecia um segundo sol na janela sul.
  * `ARQUITETURA.md` e `STATUS.md` — atualizados mantendo a **Tarefa #6 em aberto** (ponto de pausa limpo para commit do usuário na metade da Tarefa #6).
* **Validação executada (Godot 4.6.1, headless e Forward+/D3D12):**
  * `--headless --import` com saída `0`.
  * `verify_all_patient_rooms.gd` (`ALL_PATIENT_ROOMS_AND_SUN_CHECKS_PASSED`) validou direção/modo da `SunsetLight`, detecção/abertura e entrada nos 3 novos quartos vazios (`NO`, `SO`, `NE`), colisão no vidro da janela do quarto `SO` e porta do Quarto do Pai.
  * Renderização Forward+ (D3D12 / GeForce RTX 4060 Ti) validada sem erros/avisos com capturas confirmando sol único no janelão norte, janela sul do Quarto do Pai limpa sem segundo sol e os dois corredores com as 4 portas dos pacientes alinhadas.
* **Próximo passo ao retomar:** Completar a segunda metade da Tarefa #6 (demais cômodos pendentes conforme decisão do usuário, `wing_north_controller.tscn`, variação sombria `wing_north_present.tscn`, `NavigationRegion3D` excluindo a Safe Room e waypoints de patrulha).

### [2026-12-07] — Conferência da retomada (Codex CLI)

* Conferidos os documentos e a fila. A branch `dev` estava limpa e alinhada à referência local de origem. Apenas este diário foi atualizado.
* A Tarefa #6 aguarda revisão da ala intacta pelo usuário e definição dos cômodos restantes antes da montagem do Presente sombrio e da validação da navegação.

### [2026-12-07] — Tarefa #6 (Ajuste Pontual): Diagnóstico dos 11 Avisos do Depurador e Redução de Lâmpadas nos Corredores (Antigravity)

* **Resumo:** Validados os 11 itens amarelos no painel `Erros (11)` do Depurador da Godot (nenhum erro real: 9 avisos `unused_signal` em `event_bus.gd` e `stimulus_bus.gd` + 2 avisos `shadowed_variable_base_class` do parâmetro `is_visible` em `hud.gd`, sem alterar esses scripts) e removida a lâmpada central de cada um dos dois corredores da ala intacta (de 3 para 2 luminárias por corredor).
* **Arquivos modificados:**
  * `scenes/levels/wing_north/corridors_intact.tscn` — removidos `LeftCorridorLamp2` (`z = 14,8 m`) e `RightCorridorLamp2` (`z = 15,1 m`) com suas luminárias de teto, renumerando as lâmpadas sul (`z = 18,2 m` e `z = 18,4 m`) para `LeftCorridorLamp2` e `RightCorridorLamp2`.
  * `STATUS.md` — atualizado mantendo a **Tarefa #6 em aberto**.
* **Validação executada (Godot 4.6.1, headless `--debug` e Forward+/D3D12):**
  * `--headless --debug --quit-after 5` em `wing_north_intact_review.tscn` confirmou exatamente os 11 avisos esperados e zero erros de cena ou script.
  * Execução gráfica Forward+ (D3D12 / GeForce RTX 4060 Ti, `--quit-after 30`) em `wing_north_intact_review.tscn` encerrou com código `0` e console limpo.
* **Próximo passo:** Confirmar se o usuário deseja silenciar/corrigir os 11 avisos de GDScript e avançar na conclusão da Tarefa #6 (`wing_north_controller.tscn`, `wing_north_present.tscn`, `NavigationRegion3D` e waypoints).

### [2026-12-07] — Tarefa #6 (Detalhes do Salão e Corredores): Interruptores dos Corredores, Maca com Rodinhas e Porta Dupla do Ato 1 (Antigravity)

* **Resumo:** Adicionados os dois interruptores de luz nos pontos vermelhos marcados na planta (um na entrada do corredor esquerdo e outro na entrada do corredor direito), a maca/carrinho hospitalar com cama no canto nordeste da sala de recreação e a porta dupla de acesso ao Ato 1 na parede leste do salão.
* **Arquivos criados / modificados:**
  * `scripts/interactables/door_interactable.gd` — suporte opcional a folha secundária sincronizada (`secondary_hinge_path` e `secondary_open_angle_degrees`) para portas duplas, preservando integralmente portas simples, suspensão de colisão durante giro e tremor de porta trancada nas duas folhas.
  * `scenes/interactables/hospital_double_door.tscn` — nova cena modular reutilizável de porta dupla hospitalar (`2,08 × 2,15 m`, duas folhas com chapas metálicas inferiores, barras de empuxo, visores escuros, batentes/vedação central sem fresta de luz e giro simultâneo para dentro).
  * `scenes/levels/wing_north/corridors_intact.tscn` —
    * `Switches/LeftCorridorLightSwitch` (`(4,80, 1,15, 9,85)`, voltado para `+X`) controlando `LeftCorridorLamp1` e `LeftCorridorLamp2` + luminárias;
    * `Switches/RightCorridorLightSwitch` (`(20,15, 1,15, 9,85)`, voltado para `-X`) controlando `RightCorridorLamp1` e `RightCorridorLamp2` + luminárias;
    * `RecreationFurniture/StretcherCart` (`(20,90, 0, 1,35)`, `rot_y = -0,34 rad`): carrinho hospitalar com 4 rodinhas, bandeja inferior, estrutura metálica, grades laterais, barras de empurrar, colchão, cobertor, travesseiro a leste e colisão sólida;
    * Parede leste (`HallEastWallNorth`, `HallEastWallSouth`, `HallEastWallHeader`) e rodapé divididos ao redor do vão (`z = 3,46..5,54 m`) com `Doorway/Act1EntranceDoubleDoor` (`hospital_double_door.tscn`, `required_flag = "act1_entrance_unlocked"`, abrindo para dentro do salão quando destrancada).
  * `ARQUITETURA.md` e `STATUS.md` — atualizados mantendo a **Tarefa #6 em aberto**.
* **Validação executada (Godot 4.6.1, headless `--import` e Forward+/D3D12):**
  * `--headless --import` com código `0`.
  * Script automatizado (`verify_corridor_additions.gd`, saída `0`, `ALL_CORRIDOR_ADDITIONS_CHECKS_PASSED`) validou exatamente 2 lâmpadas por corredor, mira/alternância independente dos dois interruptores (`[F] Apagar luz` ↔ `[F] Acender luz`), colisão sólida do `StretcherCart`, detecção de ambas as folhas da `Act1EntranceDoubleDoor`, feedback `"Porta trancada"` sem a flag, abertura simultânea para dentro do salão (`±90°`) após `GameState.set_flag("act1_entrance_unlocked", true)` e regressão da porta do Quarto do Pai.
  * Inspeção visual em capturas Forward+ (D3D12 / GeForce RTX 4060 Ti) confirmou posicionamento fiel à planta, ausência de frestas na porta dupla e console sem erros.
* **Próximo passo:** Aguardando revisão do usuário na ala intacta ([wing_north_intact_review.tscn](file:///c:/Users/death/Desktop/Aspect-Devourer/scenes/levels/wing_north/wing_north_intact_review.tscn)) para decidir se há mais ajustes ou seguir para a conclusão da Tarefa #6 (`wing_north_controller.tscn`, `wing_north_present.tscn`, `NavigationRegion3D` e waypoints).

### [2026-12-07] ? Quartos por letra e mobiliário inicial do A (Codex CLI)

* Conferidos os ajustes do Antigravity no salão e corredores e as letras em `Planta interna HP.clip`. A montagem direta em `wing_north_intact_review.tscn` usa `patient_room_a_intact.tscn` (NO), `patient_room_b_intact.tscn` (NE) e `patient_room_c_intact.tscn` (SO), substituindo `patient_rooms_empty_intact.tscn`. Atualizada a árvore em `ARQUITETURA.md`.
* O A recebeu cama, escrivaninha com cadeira, armário, cadeira de visita em diagonal e lixeira conforme a leitura da planta. O banheiro continua blocado.
* Godot 4.6.1 confirmou piso nas três entradas e colisão dos seis móveis do A em headless e Forward+/D3D12. Captura do A inspecionada. Console gráfico limpo; no headless apareceu a restrição conhecida de certificados.
* Próximo passo da #6: revisar o mobiliário do A, depois detalhar B e C nessa ordem. A variante do Presente e sua navegação seguem pendentes.

### [2026-12-07] — Armário, poltrona e portas dos quartos (Codex CLI)

* Em `patient_room_a_intact.tscn`, mantida a metade norte do armário com uma porta e colisão ajustada. A poltrona estofada tem o encosto voltado à quina entre o banheiro e a parede leste.
* Criada a variante herdada `hospital_door_right_hinged.tscn`, usada nas entradas do A e de `father_room_intact.tscn`. Atualizada a arquitetura. B e C já abriam junto à divisória.
* Na ala integrada, teste Forward+/D3D12 confirmou para as quatro entradas o deslocamento para dentro, a folha paralela e próxima à parede (consulta de colisão) e o retorno ao fechar. Verificadas as colisões do mobiliário. Console gráfico limpo.
* Tarefa #6 em andamento. Próximo quarto a detalhar: B, seguido de C.

### [2026-12-07] — Cadeira da escrivaninha do quarto A

* Em `patient_room_a_intact.tscn`, a cadeira avançou 20 cm sob a mesa, com deslocamento lateral de 6 cm e giro de 12°. A ala integrada carregou em headless com saída 0 e o aviso ambiental conhecido de certificados. Próximo quarto da #6: B.

### [2026-12-07] — Tarefa #6 (Banheiros Compartilhados dos 4 Quartos): `patient_bathrooms_intact.tscn` (Antigravity)

* **Resumo:** Criada a cena modular unificada dos banheiros compartilhados centrais (`patient_bathrooms_intact.tscn`), conectando o **Quarto A ↔ Quarto C** no lado esquerdo e sua cópia espelhada conectando **Quarto B ↔ Quarto do Pai** no lado direito, separados por uma parede divisória central própria (`CenterDividerWall`) já pronta para receber o duto de ventilação de passagem entre os lados na próxima etapa.
* **Arquivos criados / modificados:**
  * `scenes/levels/wing_north/patient_bathrooms_intact.tscn` — cena centrada em `(12,41, 0, 14,41)` na ala (`3,88 × 4,38 m` externos; dois banheiros espelhados de `1,73 × 4,14 m` livres cada), contendo:
    * 4 portas interativas abrindo para dentro contra as paredes norte/sul (`DoorFromRoomA`, `DoorFromRoomC`, `DoorFromRoomB`, `DoorFromFatherRoom`, usando `hospital_door.tscn` e `hospital_door_right_hinged.tscn`);
    * Em cada banheiro (espelhado): **1 chuveiro** central junto à parede divisória (base, ralo, registro quente/frio, coluna e ducha cromada, varão em U e cortina translúcida semiaberta), **1 pia** na parede externa oposta com torneira, sifão ligado à parede e espelho emoldurado, **2 privadas** encostadas na parede divisória (uma próxima a cada porta), faixa de azulejo hospitalar, piso/teto diferenciados e luminária de teto própria.
  * `scenes/levels/wing_north/patient_room_a_intact.tscn`, `patient_room_b_intact.tscn`, `patient_room_c_intact.tscn` e `father_room_intact.tscn` — removidos os 4 blocos sólidos provisórios de banheiro (e a porta estática antiga do Quarto do Pai), encurtadas as divisórias que antes atravessavam o miolo do banheiro (`CenterNorthDivider` e `LeftHorizDivider` em A; `NorthWall` e `WestWall` no Quarto do Pai) preservando 100% do mobiliário e rodapés.
  * `scenes/levels/wing_north/wing_north_intact_review.tscn` — instanciado `PatientBathroomsIntact` em `(12,41, 0, 14,41)`.
  * `ARQUITETURA.md` e `STATUS.md` — atualizados mantendo a **Tarefa #6 em aberto**.
* **Validação executada (Godot 4.6.1, headless `--import` e Forward+/D3D12):**
  * `--headless --import` com código `0`.
  * Script automatizado (`verify_bathrooms.gd`, saída `0`, `ALL_BATHROOM_CHECKS_PASSED`) validou abertura para dentro de todas as 4 portas sem colidir com privadas/pia/móveis, colisão sólida nas 2 pias e 4 privadas, bloqueio pela `CenterDividerWall` e travessia real com `CharacterBody3D.move_and_slide()` em ambos os trajetos (**Quarto A → Banheiro Esquerdo → Quarto C** e **Quarto B → Banheiro Direito → Quarto do Pai**).
  * Inspeção visual em capturas Forward+ (D3D12 / GeForce RTX 4060 Ti) confirmou encaixe exato nos rodapés do Quarto do Pai, integridade do Quarto A e interior limpo nos dois banheiros espelhados, sem erros de console.
* **Próximo passo:** Aguardando revisão do usuário nos banheiros em [wing_north_intact_review.tscn](file:///c:/Users/death/Desktop/Aspect-Devourer/scenes/levels/wing_north/wing_north_intact_review.tscn) para em seguida construir a **ventilação de passagem** entre os dois banheiros (através da `CenterDividerWall`) e depois detalhar o Quarto B.

### [2026-12-07] — Tarefa #6 (Acabamento): Rodapés Externos da Safe Room e Rodapés do Quarto A (Antigravity)

* **Resumo:** Adicionados os rodapés na face externa da Safe Room (voltada ao salão comum, acompanhando o mesmo material do salão) e em todo o perímetro interno do Quarto A (no padrão do Quarto do Pai, respeitando os vãos das portas do corredor e do banheiro).
* **Arquivos modificados:**
  * `scenes/levels/wing_north/safe_room_intact.tscn` — adicionados `ExteriorSouthWest`, `ExteriorSouthEast` e `ExteriorEast` em `Structure/Baseboards`, alinhados aos batentes da `SafeRoomDoor` e aos rodapés do salão comum.
  * `scenes/levels/wing_north/patient_room_a_intact.tscn` — criado o grupo `Structure/Baseboards` com 8 segmentos (`North`, `EastNorth`, `BathroomNorth`, `BathroomWestNorth`, `BathroomWestSouth`, `South`, `WestNorth`, `WestSouth`) no padrão `0,10 × 0,024 m` do Quarto do Pai.
  * `STATUS.md` — atualizado mantendo a **Tarefa #6 em aberto**.
* **Validação executada (Godot 4.6.1, Forward+/D3D12):**
  * Capturas Forward+ (`verify_baseboards.gd`, `BASEBOARD_VISUALS_OK`, saída `0`) confirmaram encaixe contínuo nas quinas e batentes de ambas as cenas, sem sobreposição nem erros no console.
* **Próximo passo:** Aguardando decisão do usuário sobre o formato da passagem de ventilação entre os banheiros compartilhados antes de implementá-la e seguir para o Quarto B.

### [2026-12-07] — Tarefa #6 (Banheiros): Azulejo Cerâmico Procedural e Passagem de Ventilação Agachada (Antigravity)

* **Resumo:** Aplicado azulejo cerâmico triplanar nos pisos, meias-paredes e área molhada dos chuveiros dos banheiros compartilhados e implementada a passagem de ventilação/manutenção hidráulica conectando o Banheiro Esquerdo (A+C) ao Banheiro Direito (B+Pai) pelo trecho norte da parede divisória central.
* **Arquivos criados / modificados:**
  * `shaders/bathroom_tile.gdshader` — shader espacial triplanar em espaço de mundo gerando azulejos quadrados sem distorção (`20 × 20 cm` nas paredes verde-hospitalar com friso superior e `25 × 25 cm` no piso cinza-claro), rejunte fosco, leve variação tonal por peça e brilho cerâmico.
  * `scenes/levels/wing_north/patient_bathrooms_intact.tscn` —
    * Aplicado `bathroom_tile.gdshader` no piso, meias-paredes (`y = 0..1,35 m`, com friso escuro) e painel alto atrás dos dois chuveiros (`y = 1,35..2,22 m`);
    * Reposicionadas levemente as privadas norte (`z = -1,72 m`), sul (`z = +1,62 m`) e os chuveiros (`z = +0,06 m`) para liberar o vão norte da parede central;
    * Recortada a parede central em `z = -1,45..-0,67 m` (`0,78 m` de largura × `1,20 m` de altura livre) com `VentPassage`: caixilho/duto de aço escovado rente ao piso, tubulações de cobre no topo interno e duas grades metálicas articuladas com 10 aletas (`VentGrilleLeft` e `VentGrilleRight`, usando `DoorInteractable` com `[F] Abrir grade` / `[F] Fechar grade` abrindo `88°` em paralelo ao box do chuveiro sem encostar na cortina).
  * `ARQUITETURA.md` e `STATUS.md` — atualizados mantendo a **Tarefa #6 em aberto**.
* **Validação executada (Godot 4.6.1, headless `--import` e Forward+/D3D12):**
  * `--headless --import` com código `0`.
  * Script automatizado (`verify_tiles_and_vent.gd`, saída `0`, `ALL_TILES_AND_VENT_CHECKS_PASSED`) validou mira e abertura/fechamento de ambas as grades (`[F] Abrir grade` ↔ `[F] Fechar grade`), bloqueio do jogador em pé (`1,65 m`) na entrada do duto, travessia contínua real com `Input.action_press("crouch")` (`1,05 m`) do Banheiro Esquerdo até o Banheiro Direito e manutenção do agachamento (`_can_stand() == false`) dentro do duto.
  * Inspeção visual em capturas Forward+ (D3D12 / GeForce RTX 4060 Ti) confirmou azulejos alinhados sem distorção, grades abertas sem encostar nas cortinas e console limpo.
* **Próximo passo:** Aguardando teste do usuário em [wing_north_intact_review.tscn](file:///c:/Users/death/Desktop/Aspect-Devourer/scenes/levels/wing_north/wing_north_intact_review.tscn) para aprovar os banheiros/ventilação e seguir para o Quarto B.

### [2026-12-07] — Pias, espelhos e grade fixa dos banheiros (Codex CLI)

* Em `patient_bathrooms_intact.tscn`, as duas pias usam `bathroom_sink.tscn`, com cuba côncava e bica curva (`hospital_washbasin.obj`, `washbasin_spout.obj` e seus arquivos de importação). O espelho usa `bathroom_mirror.gd` e seu UID para renderizar o banheiro conforme a posição da câmera. Atualizada a arquitetura.
* Uma grade estática central substitui as duas folhas articuladas. A passagem mantém seu caixilho e tubulações. O bloqueio é físico pelos dois lados, sem prompt nem ação de abrir.
* Na ala integrada, o teste Forward+/D3D12 verificou a colisão da grade pelos dois lados e a posição refletida de um objeto em quatro vistas (duas por espelho). Capturas das duas pias inspecionadas; console gráfico sem erros. Boot headless com saída 0 e a restrição ambiental de certificados já registrada.
* A Tarefa #6 continua aberta. Próximo quarto da fila: B, seguido de C.

### [2026-12-07] — Cintilação nas laterais da ventilação

* Comparados os dois prints do autor. Em `patient_bathrooms_intact.tscn`, as faces internas do revestimento metálico coincidiam com as da divisória e dos azulejos. O aço agora avança 8 mm para o interior do vão nas laterais e no teto, com colisões correspondentes. As travessas do acabamento e da grade terminam entre os montantes.
* Em Forward+/D3D12, reproduzida a alternância entre aço e parede antes do ajuste. Depois, a cor do mesmo ponto da lateral permaneceu idêntica nas cinco rotações de câmera em cada banheiro (amostra fora da retícula). Console gráfico limpo.
* Sem bloqueios. A Tarefa #6 segue aberta e o próximo quarto a detalhar é o B.

### [2026-12-07] — Tarefa #6 (Quarto B): Mobiliário Completo, Sapateira, Mesinha Pequena e Rodapés (Antigravity)

* **Resumo:** Detalhado o **Quarto B** (`patient_room_b_intact.tscn`) conforme a planta atualizada (`Planta interna HP.clip`) e as especificações do usuário (sapateira com calçados ao lado da cama e mesinha pequena ao lado da lixeira na parede leste em vez de armário), incluindo rodapés em todo o perímetro interno no padrão dos Quartos A e do Pai.
* **Arquivos modificados:**
  * `scenes/levels/wing_north/patient_room_b_intact.tscn` —
    * Adicionado `Structure/Baseboards` com os 8 segmentos contornando todas as paredes internas e recortados nos batentes da porta do corredor (`DoorNE`) e da porta do banheiro (`DoorFromRoomB`);
    * Adicionado `Furniture` completo: `Bed` (canto NO, travesseiro a oeste, vão inferior aberto de `0,38 m` com colisores separados para futuro esconderijo), `ShoeRack` (sapateira de 3 níveis na parede oeste entre a cama e o banheiro com 4 pares de calçados/chinelos), `Desk` + `DeskChair` (canto NE, cadeira levemente recuada/angulada), `TrashCan` (junto à parede leste ao lado da escrivaninha) e `SmallSideTable` (mesinha pequena de madeira com 2 gavetas, prateleira inferior aberta e colisão sólida na parede leste).
  * `STATUS.md` — atualizado mantendo a **Tarefa #6 em aberto**.
* **Validação executada (Godot 4.6.1, Forward+/D3D12):**
  * Script automatizado (`verify_room_b.gd`, saída `0`, `ALL_ROOM_B_CHECKS_PASSED`) validou colisão sólida nos 6 móveis (`Bed`, `Desk`, `DeskChair`, `TrashCan`, `SmallSideTable`, `ShoeRack`), vão inferior físico livre sob a cama e circulação livre da porta do corredor (`DoorNE`) até a porta do banheiro (`DoorFromRoomB`).
  * Inspeção visual em 3 capturas Forward+ (D3D12 / GeForce RTX 4060 Ti) confirmou alinhamento de rodapés, móveis e ausência de erros no console.
* **Próximo passo:** Aguardando revisão do Quarto B em [wing_north_intact_review.tscn](file:///c:/Users/death/Desktop/Aspect-Devourer/scenes/levels/wing_north/wing_north_intact_review.tscn); próximo quarto da fila: **Quarto C**.

### [2026-12-07] — Tarefa #6 (Dormitórios Concluídos): Interruptores nos Quartos A/B/C e Mobiliário Completo do Quarto C (Antigravity)

* **Resumo:** Adicionados interruptores de luz (`LightSwitchInteractable`, no padrão do Quarto do Pai) ao lado da maçaneta das portas de entrada dos **Quartos A, B e C** e concluído o mobiliário, cortinas e rodapés do **Quarto C**, encerrando todos os 4 dormitórios do bloco central da ala intacta.
* **Arquivos modificados:**
  * `scenes/levels/wing_north/patient_room_a_intact.tscn` — adicionado `LightSwitch` em `(0,18, 1,15, 3,68)` (voltado para `+X`, ao lado do trinco da `DoorNW`) controlando `RoomNWLight` e `RoomNWFixture`.
  * `scenes/levels/wing_north/patient_room_b_intact.tscn` — adicionado `LightSwitch` em `(5,18, 1,15, 3,68)` (voltado para `-X`, ao lado do trinco da `DoorNE`) controlando `RoomNELight` e `RoomNEFixture`.
  * `scenes/levels/wing_north/patient_room_c_intact.tscn` —
    * Adicionado `Structure/Baseboards` (8 segmentos alinhados às portas `DoorSW` e `DoorFromRoomC`), cortinas abertas na janela sul (`SWWindow/Curtains`, no padrão do Quarto do Pai) e `LightSwitch` em `(0,18, 1,15, 1,48)` controlando `RoomSWLight` e `RoomSWFixture`;
    * Adicionado `Furniture` completo conforme a planta: `Bed` (canto SE, travesseiro a leste, vão inferior aberto de `0,38 m`), `Nightstand` (criado-mudo com gaveta, porta inferior, caixa e abajur na parede leste ao lado da cama), `Desk` + `DeskChair` (canto SO sob a janela sul), `TrashCan` (parede oeste entre escrivaninha e armário) e `Wardrobe` (armário de duas portas na parede oeste).
  * `STATUS.md` — atualizado mantendo a **Tarefa #6 em aberto**.
* **Validação executada (Godot 4.6.1, Forward+/D3D12):**
  * Script automatizado (`verify_switches_and_room_c.gd`, saída `0`, `ALL_SWITCHES_AND_ROOM_C_CHECKS_PASSED`) validou mira e alternância (`[F] Apagar luz` ↔ `[F] Acender luz`) dos 3 interruptores (A, B e C), colisão sólida nos 6 móveis e vidro da janela do Quarto C, vão livre sob a cama e circulação livre da porta do corredor até a janela e a porta do banheiro.
  * Inspeção visual em 4 capturas Forward+ (D3D12 / GeForce RTX 4060 Ti) confirmou posicionamento dos interruptores, encaixe dos rodapés, cortinas e mobiliário completo do Quarto C sem erros de console.
* **Próximo passo:** Todos os 4 dormitórios (A, B, C e Quarto do Pai) e os banheiros compartilhados estão concluídos na planta intacta. Aguardando revisão do usuário para decidir se detalhamos mais algum cômodo lateral do 1º andar ou se avançamos para o fechamento da Tarefa #6 (`wing_north_controller.tscn`, variação sombria `wing_north_present.tscn`, `NavigationRegion3D` e waypoints).

### [2026-12-07] — Conferência da fila de retomada (Codex CLI)

* Conferidos os documentos de projeto e o Git. A branch dev acompanha origin/dev e contém alterações locais fora do staging. Apenas este diário foi atualizado nesta consulta.
* A Tarefa #6 segue em andamento. A próxima decisão é revisar a ala intacta e escolher entre detalhar um cômodo lateral do primeiro andar e iniciar o fechamento da versão do Presente.

### [2026-12-07] — Quarto acolchoado do primeiro andar (Codex CLI)

* Conferida a planta interna do HP. O quarto ocupa a metade sul do antigo bloco oeste, com entrada no corredor esquerdo. Criadas as cenas padded_room_intact.tscn e padded_room_door.tscn e o shader padded_vinyl.gdshader com UID. As quatro paredes, o piso e o teto têm painéis com costuras e depressão central. A porta herda a interação hospitalar e tem visor transparente à altura dos olhos.
* Ajustados corridors_intact.tscn (volume do depósito e recorte do rodapé) e wing_north_intact_review.tscn (instância do quarto). Atualizados ARQUITETURA.md e este diário.
* Validada a ala integrada em Godot 4.6.1 Forward+/D3D12. Uma captura com a porta fechada mostrou os painéis pelo visor e o prompt de abertura. O teste abriu a porta e caminhou com o jogador do corredor para o interior; saída 0 e console sem erros.
* A Tarefa #6 permanece em andamento. Próximo passo: revisão da ala intacta pelo usuário antes da montagem da versão sombria do Presente e da navegação.

### [2026-12-07] — Acabamento da porta e interruptor do quarto acolchoado

* Em padded_room_door.tscn, a face interna da folha recebeu almofadas ao redor do visor. Em padded_room_intact.tscn, um interruptor à esquerda da porta pelo corredor controla a luz do quarto e a emissão da luminária.
* Na ala integrada, o teste em Forward+/D3D12 confirmou a mira pelo corredor e os dois estados pelo comando de interação do jogador. Captura interna conferida com visor livre e maçaneta visível. Console sem erros na execução final.
* Atualizado este diário. A Tarefa #6 aguarda revisão da ala intacta.

### [2026-12-07] — Tarefa #6 (Banheiros — Encerramento do Dia): Cortinas Plissadas com Balanço nos Chuveiros (Antigravity)

* **Resumo:** Substituídos os painéis planos dos chuveiros em `patient_bathrooms_intact.tscn` por cortinas plissadas com efeito real de tecido/vinil translúcido, argolas cromadas presas ao varão e balanço suave contínuo via shader dedicado, preservando integralmente as pias, espelhos e grade fixa do Codex CLI.
* **Arquivos criados / modificados:**
  * `shaders/shower_curtain.gdshader` (e `.uid`) — shader espacial de cortina com dobras 3D analíticas (`VERTEX` + normais recalculadas), leve balanço contínuo preso ao topo do varão (`UV.y = 0`), barra/bainha sutil e translucidez fosca de vinil hospitalar.
  * `scenes/levels/wing_north/patient_bathrooms_intact.tscn` — atualizados os 4 painéis da cortina dos dois chuveiros (`LeftBathroom/Shower` e `RightBathroom/Shower`) para `PlaneMesh` subdivididos com `shower_curtain.gdshader`, adicionadas argolas cromadas (`TorusMesh`) ao longo do varão e afastados os painéis frontais da quina para evitar interseção.
  * `ARQUITETURA.md` e `STATUS.md` — atualizados mantendo a **Tarefa #6 em aberto**.
* **Validação executada (Godot 4.6.1, headless `--import` e Forward+/D3D12):**
  * `--headless --import` com código `0`.
  * Capturas Forward+ (`verify_shower_curtain.gd`, `SHOWER_CURTAIN_VISUALS_OK`, saída `0`) em ambos os banheiros confirmaram dobras 3D limpas, argolas no varão, silhueta da ducha através da cortina e zero erros/avisos de shader no console.
* **Próximo passo:** Aguardando revisão do usuário e decisão sobre iniciar a segunda metade da Tarefa #6 (`wing_north_controller.tscn`, `wing_north_present.tscn` sombrio, `NavigationRegion3D` e waypoints) e/ou adicionar interação física de mover objetos leves.

### [2026-12-07] — Registro no Planejamento: Manipulação Física de Objetos (Tarefa #6.1) e Pausa do Dia (Antigravity)

* **Resumo:** Registrada na documentação do projeto a nova mecânica de manipulação física de objetos do cenário (lixeiras, cadeiras e carrinho/maca via botão esquerdo `LMB`, confirmando que a protagonista não possui pulo e que o **monstro destrói esses objetos ao passar por eles**), incluindo todas as salvaguardas técnicas a verificar na implementação. Nenhuma cena ou script foi alterado nesta atualização documental.
* **Arquivos modificados:**
  * `GDD.md` — explicitada ausência de pulo e incluída a manipulação física de lixeiras, cadeiras e maca via `LMB` na Seção 4.
  * `ARQUITETURA.md` — adicionados `scripts/player/prop_grabber.gd` e `scripts/interactables/grabbable_prop.gd` na árvore e especificadas as salvaguardas técnicas na Seção 4.1 (física sem atravessar paredes, prevenção de elevação/empurrão anômalo do jogador, compatibilidade com portas/navmesh, reset de fase e gancho para `StimulusBus`).
  * `ROTEIRO_MVP.md` — criada a **Tarefa #6.1 — Manipulação Física de Objetos do Cenário (Lixeiras, Cadeiras e Carrinho/Maca)** com checklist completo de verificação e critério de aceite.
  * `STATUS.md` — atualizado encerrando a sessão do dia com **Tarefa #6** ainda em aberto.
* **Próximo passo ao retomar:** Concluir a Tarefa #6 (eventuais cômodos laterais restantes conforme decisão do usuário, `wing_north_controller.tscn`, variação sombria `wing_north_present.tscn`, `NavigationRegion3D` excluindo a Safe Room e waypoints) e, em seguida, implementar a **Tarefa #6.1** (manipulação física de lixeiras, cadeiras e maca).
