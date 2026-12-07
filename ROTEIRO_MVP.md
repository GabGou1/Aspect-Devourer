# ROTEIRO_MVP.md — Plano Passo a Passo do MVP (`Aspect-Devourer`)

Este checklist divide a construção da **Primeira Versão Jogável (MVP)** em tarefas pequenas, sequenciais e verificáveis: do Quarto do Pai (cutscene interativa sob a porta), passando pelo Corredor Principal e Safe Room, até a viagem ao Passado e a IA do Estágio 1 do monstro ("O Devorador de Conceitos").

> **Regra de uso:** Execute uma tarefa por vez. Leia `STATUS.md` antes de começar, marque os itens `[x]` apenas após validar o **Critério de Teste / Aceite** e atualize `STATUS.md` ao finalizar.

---

## Fase 0 — Setup do Ambiente e Estrutura Base

### Tarefa #1: Inicialização Git e Projeto Godot 4
- [x] Verificar/localizar o executável do Godot 4 no ambiente Windows.
- [x] Inicializar repositório Git (`git init`) na raiz do projeto.
- [x] Criar `.gitignore` padrão para Godot 4 (ignorando `.godot/`, arquivos temporários e exports).
- [x] Criar `project.godot` (Godot 4, Forward+) e toda a árvore de pastas definida em `ARQUITETURA.md`.
- [x] Configurar `Input Map` básico: `move_forward` (`W`), `move_back` (`S`), `move_left` (`A`), `move_right` (`D`), `sprint` (`Shift`), `crouch` (`C`), `interact` (`F`), `toggle_lighter` (`T`), `pause` (`Esc`).
- [x] Fazer o commit da estrutura Godot após validar o projeto. O planejamento tem um commit anterior próprio.
- **Critério de Teste / Aceite:** Projeto abre na Godot 4 sem erros ou avisos no console; `git status` está limpo e ignora `.godot/`.

### Tarefa #2: Autoloads Base e Cena Raiz (`main.tscn`)
- [x] Criar `res://scripts/resources/stimulus_event.gd`, `document_data.gd` e `monster_stage_config.gd`.
- [x] Criar os Autoloads tipados em `res://autoload/`: `game_state.gd`, `event_bus.gd`, `stimulus_bus.gd` e `timeline_manager.gd`, registrando-os em `project.godot`.
- [x] Criar cena raiz `res://scenes/core/main.tscn` com grupos de mundo e `CanvasLayer` para UI.
- **Critério de Teste / Aceite:** Executar `main.tscn` (F5) inicia sem erros de script, e os 4 singletons são acessíveis globalmente.

---

## Fase 1 — Controlador FPS, Interação e Isqueiro

### Tarefa #3: Controlador FPS (`player.tscn`)
- [x] Criar `res://scenes/player/player.tscn` (`CharacterBody3D`, `CollisionShape3D`, `Head`, `Camera3D`).
- [x] Implementar captura de mouse (`MOUSE_MODE_CAPTURED`) e rotação vertical limitada (`clamp`).
- [x] Implementar movimentação `WASD`, corrida (`Shift`), agachamento (`C`) com transição suave da altura da câmera/colisão e verificação de teto ao levantar.
- [x] Implementar *head-bob* proporcional ao estado (parado, agachado, andando, correndo).
- **Critério de Teste / Aceite:** Em cena de teste com chão e teto baixo, o jogador anda, corre, agacha e não consegue levantar se houver obstáculo acima da cabeça.

### Tarefa #4: Sistema de Interação e Primeira Porta
- [x] Criar interface/componente `res://scripts/interactables/interactable.gd` com interação simples por **toque único (`[F]`)**.
- [x] Adicionar `InteractionRay` (`RayCast3D`) ao jogador e criar `res://scenes/ui/hud.tscn` exibindo retícula sutil e prompt `[F] <Ação>` via `EventBus` (apenas quando o alvo ou texto mudar).
- [x] Criar `res://scenes/interactables/door.tscn` (`OPEN`, `CLOSED`, `LOCKED`, com verificação opcional de flag no `GameState`).
- **Critério de Teste / Aceite:** Mirar na porta exibe o prompt na HUD; apertar `[F]` abre/fecha porta destrancada e mostra feedback de trancada quando bloqueada por flag.

### Tarefa #5: Sistema do Isqueiro (`lighter.tscn`)
- [x] Criar `res://scenes/player/lighter.tscn` com `OmniLight3D` de alcance curto e modelo simples na mão do jogador.
- [x] Implementar toggle `[T]` com flicker suave/instável de luz e gancho para som de clique/chama.
- [x] Expor estado `is_lit: bool` no jogador para futura integração com sensores e UI.
- **Critério de Teste / Aceite:** O protótipo inicial alterna a iluminação curta e oscilante em ambiente escuro com `T`. A tarefa #5.1 detalha a ignição usada na versão jogável.

### Tarefa #5.1 — Tentativas de ignição e perda da chama
- [x] Animar o gesto e a faísca a cada novo toque em `T`. Chances de acender por tentativa: 30%, 70% e 100%.
- [x] Ao acender, fazer a primeira verificação aos 45 s de jogo. Se a chama continuar acesa, repetir a cada 10 s. A chance de apagar depende da postura no instante da verificação: 15% parado, 35% andando agachado, 50% andando e 80% correndo. Expor os ajustes no Inspetor.
- **Critério de teste e aceite:** Verificar sucesso na primeira e segunda tentativas e ignição garantida após duas falhas. Toques durante o gesto não acumulam tentativas. Verificar que o contador avança também em repouso. Apagar manualmente ou por sorteio reinicia a sequência.

---

### Tarefa #5.2 — Colisão da porta ao abrir e fechar

- [x] Permitir que o painel atravesse o jogador enquanto abre ou fecha. Manter a folha detectável pelo raio durante o giro e o desbloqueio por flag. Restaurar a colisão física na posição final assim que o espaço do painel estiver livre.
- **Critério de aceite:** Abrir a porta por dentro com o jogador no arco de abertura e verificar que ele mantém a posição. Repetir ocupando a posição final do painel, sair e confirmar que a porta aberta bloqueia a passagem através da folha e que a soleira ocupada impede iniciar o fechamento. Com o fechamento já iniciado, entrar no arco e na posição final, verificar ausência de empurrão e confirmar a colisão da folha fechada após sair.

---

## Fase 2 — Blocagem da Ala Norte (Presente)

### Tarefa #6: Blocagem Greybox — Ala Norte (Presente)
- [ ] Criar `res://scenes/levels/wing_north/wing_north_controller.tscn` e `wing_north_present.tscn`.
- [ ] Construir em Greybox: **Quarto do Pai**, **Corredor Principal** (com móveis/obstáculos para linha de tensão) e **Safe Room** com porta trancável.
- [ ] Criar `res://scenes/interactables/safe_room_zone.tscn` (`Area3D`) cobrindo o interior da Safe Room e conectando aos sinais do `EventBus`.
- [ ] Configurar `NavigationRegion3D` cobrindo quarto e corredor, **excluindo** o interior da Safe Room, além de `Marker3D` waypoints de patrulha.
- [ ] Configurar `WorldEnvironment` sombrio (preto e azul-petróleo escuro) para o Presente.
- **Critério de Teste / Aceite:** É possível caminhar do Quarto do Pai pelo corredor até entrar na Safe Room; `NavigationRegion3D` compila sem erros e não gera malha navegável dentro da Safe Room.

### Tarefa #6.1: Manipulação Física de Objetos do Cenário (Lixeiras, Cadeiras e Carrinho/Maca)
- [ ] Configurar ação de input `grab_prop` (Botão Esquerdo do Mouse — `LMB`) e criar `res://scripts/player/prop_grabber.gd` (componente filho da câmera, mantendo `player.gd` enxuto e sem pulo) + `res://scripts/interactables/grabbable_prop.gd`.
- [ ] Converter móveis selecionados para `RigidBody3D` com `GrabbableProp` em dois perfis físicos:
  - **Leve (lixeiras):** massa baixa, pode ser erguido e movido diante da câmera;
  - **Arrasto de chão (cadeiras e `StretcherCart`):** massa maior com `axis_lock_angular_x/z` para deslizar/girar sobre o piso sem capotar e redução proporcional da velocidade do jogador enquanto segura.
- [ ] Validar todas as salvaguardas técnicas obrigatórias:
  - Movimento por força/velocidade física (nunca atravessar paredes, pisos ou portas) e soltura automática se a distância exceder o limite;
  - Nenhuma elevação involuntária, *prop-flying*, travamento ou empurrão anômalo da cápsula do jogador ao encostar ou segurar o objeto;
  - Portas (`DoorInteractable`) e navegação (`NavigationRegion3D` / IA do monstro) não sofrem travamento permanente: implementar destruição dos objetos movíveis (`destroy_by_monster()` em `GrabbableProp`) quando o monstro passar por eles — removendo bloqueio físico imediatamente, soltando caso o jogador esteja segurando, exibindo destroços/feedback visual e gancho de SFX;
  - Posição e integridade dos objetos restauradas de forma limpa ao reiniciar a cena;
  - Gancho pronto para emitir `StimulusEvent` (`VIBRATION`/`SOUND`) no `StimulusBus` em impactos ou arrasto brusco.
- **Critério de Teste / Aceite:** Segurar o botão esquerdo permite mover lixeiras livremente e arrastar cadeiras e o carrinho/maca de forma natural e pesada; nenhum objeto atravessa paredes, lança/eleva o jogador ou trava portas/console da Godot, e o contrato de destruição pelo monstro destrói/libera a passagem sem erro (inclusive se o objeto estiver sendo segurado).

---

## Fase 3 — Investigação, Inventário Simples e Troca Presente ↔ Passado

### Tarefa #7: Documentos, Inventário Simples e Leitura (`document_viewer.tscn` / `inventory_ui.tscn`)
- [ ] Criar `DocumentData` (`.tres`) para 2 a 3 pistas iniciais no Quarto do Pai e no Corredor (ex.: bilhete do pai, registro de incidente).
- [ ] Criar `res://scripts/resources/item_data.gd` e suporte a inventário simples em `GameState` + `res://scenes/ui/inventory_ui.tscn` para itens de investigação compartilhados entre Presente e Passado (com lógica definida no próprio item, preparando a base para futuros itens defensivos sem acoplar ao `player.gd`).
- [ ] Criar `res://scenes/interactables/document_pickup.tscn` e `res://scenes/ui/document_viewer.tscn`.
- [ ] Pausar controle de câmera/movimento ao ler documento/abrir inventário, registrar ID em `GameState` e fechar com `[F]` ou `[Esc]`.
- **Critério de Teste / Aceite:** Coletar/inspecionar um documento ou item abre o leitor/inventário na tela, salva no `GameState`, persiste entre Presente e Passado e devolve o controle ao jogador ao fechar.

### Tarefa #8: Blocagem Greybox — Ala Norte (Passado)
- [ ] Criar `res://scenes/levels/wing_north/wing_north_past.tscn` alinhada exatamente às mesmas coordenadas de `wing_north_present.tscn`.
- [ ] Configurar estética do Passado: iluminação estável em tons sépia/âmbar quente e corredor/quartos intactos (sem porta arrebentada).
- [ ] Adicionar registros médicos legíveis e um **puzzle lógico simples no Passado** (ex.: sequência/código de prontuário ou chave de acesso da ala) que grava uma flag de desbloqueio no `GameState`.
- [ ] Adicionar ponto de retorno na Safe Room do Passado para voltar ao Presente.
- **Critério de Teste / Aceite:** A cena `wing_north_past.tscn` possui geometria alinhada ao Presente, iluminação sépia/âmbar distinta e o puzzle atualiza a flag correta no `GameState`.

### Tarefa #9: Mesa de Investigação e Troca Presente ↔ Passado
- [ ] Criar `res://scenes/interactables/investigation_table.tscn` dentro da Safe Room e `res://scenes/ui/investigation_ui.tscn` (conexão simples das pistas/itens coletados no MVP).
- [ ] Criar `res://scenes/ui/timeline_transition.tscn` (efeito visual + áudio de transição entre épocas).
- [ ] Implementar troca no `wing_controller.gd` usando `remove_child()` / `add_child()` controlada pelo `TimelineManager`.
- [ ] Conectar persistência causal: resolver o puzzle no Passado destranca uma porta/caminho chave no Presente.
- [ ] Repetir a ida e a volta duas vezes na mesma partida. Conferir a porta destrancada, a posição segura do jogador e um único sinal de mudança por troca, inclusive ao pressionar a interação repetidamente durante o fade.
- **Critério de Teste / Aceite:** Na Safe Room, após coletar e conectar as pistas na Mesa de Investigação, o jogador viaja ao Passado sem quedas de FPS ou colisões fantasmas; resolver o puzzle no Passado e retornar ao Presente destranca a porta correspondente.

---

## Fase 4 — O Devorador de Conceitos (Estágio 1: Larval)

### Tarefa #10: Emissor de Vibração do Jogador
- [ ] Implementar componente `VibrationEmitter` em `player.tscn` emitindo `StimulusEvent` (`VIBRATION`) no `StimulusBus`.
- [ ] Calibrar emissão conforme GDD:
  - Parado: sem emissão;
  - Agachado andando: vibração desprezível / segura;
  - Andando em pé: raio moderado;
  - Correndo (`Shift`): raio amplo e alta intensidade.
- [ ] Suprimir ou neutralizar emissão ofensiva quando dentro de `SafeRoomZone` (jogador protegido).
- [ ] Adicionar flag opcional de debug (gizmo/log) para visualizar raios de vibração.
- **Critério de Teste / Aceite:** Alternar entre parado, agachado, andando e correndo emite eventos no `StimulusBus` com raios e intensidades distintos e previsíveis.

### Tarefa #11: IA do Monstro — Estágio 1 (Larval)
- [ ] Criar `MonsterStageConfig` para o Estágio 1 (`Larval`: apenas `VibrationSensor` ativo).
- [ ] Criar `res://scenes/monster/monster_devourer.tscn` com `NavigationAgent3D`, `PerceptionSystem` e `MonsterStateMachine` (`Inactive`, `Patrol`, `Investigate`, `Chase`, `Attack`).
- [ ] Implementar reação ao `TimelineManager`: `Inactive` no Passado; ativo em `Patrol` no Presente.
- [ ] Validar regra da Safe Room: o monstro não entra na Safe Room e abandona perseguição se o jogador entrar nela.
- **Critério de Teste / Aceite:** No Presente, o monstro patrulha o corredor, ignora o jogador parado ou andando agachado a média/curta distância segura, investiga quando o jogador anda próximo, persegue ao correr e desiste ao jogador entrar na Safe Room; no Passado, desaparece.

### Tarefa #12: Captura, Game Over e Reinício Limpo
- [ ] Implementar estado `Attack` ao alcançar o jogador fora da Safe Room, emitindo `EventBus.player_caught`.
- [ ] Criar `res://scenes/ui/game_over_screen.tscn` com feedback breve de captura e botão **Tentar Novamente**.
- [ ] Garantir reset completo (`GameState.reset_state()`, posição do jogador/monstro, timeline em `PRESENT`, abertura ou checkpoint definido).
- **Critério de Teste / Aceite:** Deixar o monstro alcançar o jogador aciona Game Over sem erros; clicar em Tentar Novamente reinicia o ciclo limpo e jogável.

---

## Fase 5 — Polimento 2.5D, Cutscene Interativa e Playtest End-to-End

### Tarefa #13: Contraste Visual 2.5D e Áudio Base
- [ ] Criar `res://shaders/noir_world.gdshader` (contraste *noir*, sombras pesadas/hachura) e aplicar aos materiais do cenário (azul-petróleo/preto no Presente; sépia/âmbar no Passado).
- [ ] Configurar `StandardMaterial3D` PBR realista no monstro para garantir o contraste visual de "anomalia 3D rasgando o mundo 2D/ilustrado".
- [ ] Integrar SFX/ambientes essenciais (alarme abafado da intro, passos do jogador, clique do isqueiro, passos/respiração 3D do monstro, som da transição temporal).
- **Critério de Teste / Aceite:** O cenário apresenta estética *noir* distinta entre Presente e Passado enquanto o monstro se destaca com iluminação 3D realista; áudios principais tocam sem clipping ou erros.

### Tarefa #14: Cutscene Interativa de Abertura (Porta Derrubada — QTE Único)
- [ ] Criar `res://scenes/interactables/fallen_door_intro.tscn` posicionada sobre o jogador no Quarto do Pai como **sequência narrativa única** (não como mecânica geral do jogo).
- [ ] Configurar estado inicial: tela abrindo no escuro, som abafado de alarme (`AudioStreamPlayer`), câmera caída no chão sob a porta derrubada e movimentação travada.
- [ ] Implementar QTE único da cena: segurar `[F]` exibe progresso pontual na HUD, empurra a porta derrubada com animação/interpolação, levanta a câmera do jogador e libera o controle FPS livre.
- [ ] Registrar conclusão em `GameState` para não repetir ao reiniciar dentro da mesma sessão de fase (exceto em Game Over/New Game).
- **Critério de Teste / Aceite:** Ao dar Play, o jogador começa sob a porta no escuro com alarme abafado; ao segurar `[F]` até completar, empurra a porta, levanta-se e passa a explorar o Quarto do Pai normalmente.

### Tarefa #15: Playtest End-to-End do MVP
- [ ] Executar fluxo completo do MVP sem atalhos de editor:
  1. Cutscene inicial sob a porta caída no Quarto do Pai (segurar `[F]`);
  2. Coleta de pista inicial e saída para o Corredor Principal com isqueiro;
  3. Evasão/furtividade contra o Estágio 1 do Devorador usando agachamento e imobilidade;
  4. Entrada na Safe Room (monstro barrado fora);
  5. Uso da Mesa de Investigação e viagem ao Passado (sem monstro);
  6. Resolução do puzzle do Passado e retorno ao Presente;
  7. Abertura da porta/objetivo desbloqueado no Presente (fim do loop do MVP).
- [ ] Corrigir quaisquer bugs ou bloqueios encontrados e registrar relatório final no `STATUS.md`.
- **Critério de Teste / Aceite:** Todo o loop do MVP é concluído do início ao fim com zero erros no debugger/console da Godot.
