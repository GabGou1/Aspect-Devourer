# ARQUITETURA.md — Arquitetura Técnica (`Aspect-Devourer`)

Este documento especifica a arquitetura técnica do projeto **Aspect-Devourer** na **Godot 4 (GDScript)** com base no `GDD.md`, cobrindo o escopo do MVP e mantendo a base pronta para a evolução dos estágios da criatura e do multiplayer cooperativo (P2P / Listen Server até 4 jogadores) pós-MVP.

---

## 1. Visão Geral e Pilares Técnicos

* **Engine:** Godot 4.x (Renderizador **Forward+**).
* **Paradigma:** Primeira Pessoa 3D com estética **2.5D *noir*** aplicada por materiais/shaders no mundo e iluminação PBR realista na criatura.
* **Desacoplamento por Eventos:** Comunicação entre sistemas via `EventBus`, `StimulusBus`, `TimelineManager` e `GameState`.
* **Pronto para Multiplayer Futuro:** Embora o MVP seja single-player, os sensores do monstro, estímulos e regras de Safe Room operam sobre nós `Node3D` genéricos (e não em um singleton de jogador único), permitindo migração limpa para arquitetura *Host-Authoritative* (P2P / Listen Server) após o MVP.

---

## 2. Árvore de Pastas da Godot (`res://`)

As pastas desta árvore fazem parte da estrutura inicial. Cada pasta terminal vazia contém um `.gitkeep` para que possa ser versionada. As cenas, scripts e recursos listados são implementados nas respectivas tarefas do roteiro.

```text
res://
├── project.godot
├── autoload/
│   ├── game_state.gd
│   ├── event_bus.gd
│   ├── stimulus_bus.gd
│   └── timeline_manager.gd
├── scenes/
│   ├── core/
│   │   └── main.tscn
│   ├── player/
│   │   ├── player.tscn
│   │   └── lighter.tscn
│   ├── monster/
│   │   └── monster_devourer.tscn
│   ├── levels/
│   │   ├── ground_floor/
│   │   │   ├── hospital_parking_intact.tscn # portão duplo acionado na guarita, estacionamento gradeado e acesso reto ao depósito no extremo sul da lateral leste
│   │   │   ├── ground_floor_corridors_intact.tscn # piso dos corredores/recepção, entrada principal, pilastra e balcão circular do 1º andar
│   │   │   ├── consult_room_a_intact.tscn         # consultório médico A (corredor sul, oeste)
│   │   │   ├── consult_room_b_intact.tscn         # consultório médico B (corredor sul, leste)
│   │   │   ├── consult_room_c_intact.tscn         # consultório médico C (corredor norte, leste)
│   │   │   ├── consult_room_d_intact.tscn         # consultório médico D (corredor norte, oeste)
│   │   │   ├── archive_room_intact.tscn           # sala de arquivos (canto noroeste do 1º andar / Safe Room do Ato 2)
│   │   │   ├── staff_room_intact.tscn             # sala dos funcionários abaixo dos consultórios A e B
│   │   │   ├── rest_ward_west_intact.tscn         # sala de repouso oeste no centro dos corredores
│   │   │   ├── rest_ward_east_intact.tscn         # sala de repouso leste no centro dos corredores
│   │   │   ├── restroom_west_intact.tscn          # banheiro oeste (masculino) no canto SO do térreo (sem rodapé interno)
│   │   │   └── restroom_east_intact.tscn          # banheiro leste (feminino) no canto SO do térreo (sem rodapé interno)
│   │   └── wing_north/
│   │       ├── father_room_intact.tscn
│   │       ├── patient_room_a_intact.tscn
│   │       ├── patient_room_b_intact.tscn
│   │       ├── patient_room_c_intact.tscn
│   │       ├── padded_room_intact.tscn         # quarto acolchoado ao sul do depósito
│   │       ├── storage_room_intact.tscn        # depósito ao norte do quarto acolchoado, com cinco modelos GLB de utensílios em assets/models
│   │       ├── kitchen_intact.tscn             # cozinha e área de serviço ao leste do corredor direito
│   │       ├── stairwell_balcony_intact.tscn   # varanda interna com escada curva, parapeitos de vidro, fachadas envidraçadas e elevadores
│   │       ├── patient_bathrooms_intact.tscn # banheiros A+C e B+Pai com grade fixa única na divisória
│   │       ├── bathroom_sink.tscn           # pia e espelho instanciados em ambos os banheiros
│   │       ├── safe_room_intact.tscn
│   │       ├── corridors_intact.tscn
│   │       ├── opening_sunset.tscn     # céu, luz ambiente e sol compartilhados pela abertura
│   │       ├── wing_north_intact_review.tscn # cena jogável única reunindo as peças intactas
│   │       ├── wing_north_controller.tscn
│   │       ├── wing_north_present.tscn
│   │       └── wing_north_past.tscn
│   ├── interactables/
│   │   ├── door.tscn
│   │   ├── hospital_door.tscn
│   │   ├── hospital_door_right_hinged.tscn  # variante para dobradiça à direita
│   │   ├── padded_room_door.tscn           # porta hospitalar com visor transparente
│   │   ├── hospital_double_door.tscn
│   │   ├── kitchen_service_door.tscn   # variante branca com duas vigias de vidro
│   │   ├── fallen_door_intro.tscn      # cutscene única (Fase 5)
│   │   ├── document_pickup.tscn
│   │   ├── investigation_table.tscn
│   │   ├── safe_room_zone.tscn
│   │   └── hiding_spot.tscn            # esconderijos no mapa (pós-MVP)
│   └── ui/
│       ├── hud.tscn
│       ├── document_viewer.tscn
│       ├── inventory_ui.tscn
│       ├── investigation_ui.tscn
│       ├── timeline_transition.tscn
│       ├── game_over_screen.tscn
│       └── pause_menu.tscn
├── scripts/
│   ├── core/
│   ├── player/
│   │   ├── player.gd
│   │   ├── lighter.gd
│   │   └── prop_grabber.gd             # manipulação física de props via botão esquerdo (LMB)
│   ├── monster/
│   │   ├── monster_devourer.gd
│   │   ├── monster_state_machine.gd
│   │   ├── states/
│   │   │   ├── monster_state.gd
│   │   │   ├── state_inactive.gd
│   │   │   ├── state_patrol.gd
│   │   │   ├── state_investigate.gd
│   │   │   ├── state_chase.gd
│   │   │   └── state_attack.gd
│   │   └── sensors/
│   │       ├── perception_system.gd
│   │       ├── monster_sensor.gd
│   │       ├── vibration_sensor.gd
│   │       ├── hearing_sensor.gd
│   │       └── vision_sensor.gd
│   ├── world/
│   │   ├── wing_controller.gd
│   │   ├── bathroom_mirror.gd          # reflexão planar com câmera e SubViewport por espelho
│   │   └── safe_room_zone.gd
│   ├── interactables/
│   │   ├── interactable.gd
│   │   ├── door_interactable.gd
│   │   ├── light_switch_interactable.gd
│   │   ├── grabbable_prop.gd           # objetos físicos movíveis (lixeiras, cadeiras, maca)
│   │   ├── fallen_door_intro.gd
│   │   ├── document_pickup.gd
│   │   └── investigation_table.gd
│   ├── ui/
│   │   ├── hud.gd
│   │   └── pause_menu.gd
│   └── resources/
│       ├── stimulus_event.gd
│       ├── document_data.gd
│       ├── item_data.gd
│       └── monster_stage_config.gd
├── resources/
│   ├── documents/
│   ├── monster_stages/
│   ├── environments/
│   └── puzzles/
├── shaders/
│   ├── north_coast_backdrop.gdshader   # horizonte cenográfico pela janela norte da ala intacta
│   ├── bathroom_tile.gdshader          # azulejo cerâmico triplanar dos banheiros compartilhados
│   ├── shower_curtain.gdshader         # cortina de chuveiro plissada com balanço sutil
│   ├── noir_world.gdshader
│   └── timeline_transition.gdshader
└── assets/
    ├── textures/
    ├── models/
    │   ├── hanging_lab_coat.glb       # jaleco estático compartilhado pelas araras da Safe Room
    │   ├── hospital_washbasin.obj
    │   ├── washbasin_spout.obj
    │   ├── grand_stair_steps.obj      # degraus curvos da escada grande da varanda interna
    │   ├── grand_stair_glass.obj      # painéis curvos do parapeito de vidro da escada
    │   ├── grand_stair_handrails.obj  # corrimãos e montantes inox da escada curva
    │   ├── estate_gate_leaf.obj         # folha arqueada do portão da guarita
    │   ├── parking_fence_panel.obj      # painel modular da grade do estacionamento
    │   ├── reception_corridor_floor.obj # superfície contínua do piso da recepção e dos corredores do térreo
    │   ├── reception_desk_body.obj    # corpo curvo em madeira do balcão circular da recepção
    │   ├── reception_desk_plinth.obj  # rodapé e frisos metálicos do balcão da recepção
    │   ├── reception_desk_top.obj     # tampo elevado curvo do balcão da recepção
    │   └── reception_desk_inner.obj   # bancada interna inferior do balcão da recepção
    ├── audio/
    │   ├── sfx/
    │   └── ambience/
    └── fonts/
```

---

## 3. Autoloads (Singletons) e Contratos

1. **`GameState` (`res://autoload/game_state.gd`)**
   * Mantém o estado causal persistente entre Presente e Passado:
     * `flags: Dictionary` (ex.: portas destrancadas, puzzles resolvidos, intros concluídas);
     * `discovered_documents: Array[String]` (IDs de documentos lidos/coletados);
     * `unlocked_clues: Array[String]` (pistas conectadas para liberar viagem ao Passado);
     * `inventory_items: Array[String]` (itens de investigação/equipamentos compartilhados entre Presente e Passado — previsto para a fase de inventário);
     * `current_monster_stage: int` (1 = Larval, 2 = Assimilado, 3 = Pesadelo).
   * Métodos principais: `set_flag(key: String, value: Variant) -> void`, `has_flag(key: String) -> bool`, `add_document(doc_id: String) -> void`, `add_item(item_id: String) -> void` / `has_item(item_id: String) -> bool` (a adicionar na fase de inventário), `reset_state() -> void`.
   * `has_flag` consulta a presença da chave. O valor causal fica em `flags[key]`. Documentos usam IDs únicos. `DocumentData` expõe `doc_id`, `title` e `body`.

2. **`EventBus` (`res://autoload/event_bus.gd`)**
   * Sinais de desacoplamento entre mundo, jogador e UI:
     * `interaction_prompt_changed(prompt_text: String, visible: bool)`
     * `hold_interaction_progress(progress: float, visible: bool)` *(usado pela barra de progresso da HUD em ações de segurar `[F]` como trancar/destrancar portas manuais da Safe Room e a cutscene única da abertura)*
     * `document_opened(doc_data: DocumentData)`
     * `document_closed()`
     * `safe_room_entered(player_node: Node3D)`
     * `safe_room_exited(player_node: Node3D)`
     * `player_caught(monster_node: Node3D, target_node: Node3D)`
     * `game_restart_requested()`

3. **`StimulusBus` (`res://autoload/stimulus_bus.gd`)**
   * Barramento central de percepção sensorial do jogo.
   * Sinal: `stimulus_emitted(stimulus: StimulusEvent)`
   * Estrutura de `StimulusEvent` (`Resource` ou `RefCounted`):
     * `type: StimulusType` (`VIBRATION`, `SOUND`, `VISION`)
     * `origin: Vector3`
     * `radius: float`
     * `intensity: float` (0.0 a 1.0+)
     * `source: Node3D`

4. **`TimelineManager` (`res://autoload/timeline_manager.gd`)**
   * Enum `Timeline { PRESENT, PAST }`
   * Propriedade `current_timeline: Timeline = Timeline.PRESENT` e `is_transitioning: bool = false`.
   * Sinais:
     * `timeline_transition_started(target: Timeline)`
     * `timeline_changed(new_timeline: Timeline)`
     * `timeline_transition_finished(new_timeline: Timeline)`
   * Método: `request_timeline_switch(target: Timeline) -> void`
   * Ao receber o sinal de início, o controlador e a UI guardam o `transition_id` daquele pedido. O controlador chama `confirm_timeline_switch(request_id)` após ativar a ala, e a UI chama `finish_transition(request_id)` ao concluir o fade. O manager ignora confirmações antigas e etapas fora de ordem.
   * Ao receber `EventBus.game_restart_requested`, o manager invalida o ID, restaura o Presente e reinicia o estado causal antes da recarga da ala. Callbacks de cena pendentes devem verificar o ID antes de alterar nós.

---

## 4. Lista de Cenas Principais e Hierarquia

Na cena de testes atual, `main.tscn` contém sala, teto baixo, jogador com `InteractionRay` (`RayCast3D`), porta destrancada (`Door`), porta trancada por flag (`LockedDoor`), `HUD` conectada ao `EventBus.interaction_prompt_changed` e menu de pausa. O painel da porta mantém a camada 3 de interação ativa e suspende a camada 1 de bloqueio físico durante a abertura e o fechamento e recupera a solidez quando termina o giro e o volume final está livre de corpos da máscara de ocupação. O raio consulta as camadas 1 e 3 para respeitar paredes e detectar a folha mesmo quando a câmera está dentro dela. A hierarquia de produção completa abaixo será integrada nas próximas etapas do MVP.

O menu de pausa carrega as preferências locais de `user://controls.cfg` e as salva ao sair das configurações. A cena principal conecta o sinal tipado `control_settings_changed` ao jogador para aplicar o multiplicador de sensibilidade e o modo de agachamento.

* **`main.tscn` (`scenes/core/main.tscn`):**
  * Nó raiz do jogo. Instancia o controlador da ala (`wing_north_controller.tscn`), o jogador (`player.tscn`), o monstro (`monster_devourer.tscn`) e a camada de UI (`CanvasLayer` contendo `hud.tscn`, `document_viewer.tscn`, `investigation_ui.tscn`, `timeline_transition.tscn`, `game_over_screen.tscn`, `pause_menu.tscn`).
* **`player.tscn` (`scenes/player/player.tscn`):**
  * `CharacterBody3D` com `CollisionShape3D` dinâmica (em pé vs agachado), `Head` (`Node3D` para altura e *head-bob*), `Camera3D`, `InteractionRay` (`RayCast3D`), `Lighter` (`lighter.tscn` com `OmniLight3D` curta + flicker) e módulos de movimento, postura e emissão de vibração (`VibrationEmitter`). O jogador expõe `is_lit: bool` para consulta. O componente `Lighter` controla as tentativas e emite os sinais locais `struck` ao riscar e `lit_changed(is_lit: bool)` quando a chama muda de estado. O jogador chama `advance_time(delta, mode)` a cada passo de física, inclusive em repouso. As probabilidades e os intervalos ficam no Inspetor do isqueiro.
* **`monster_devourer.tscn` (`scenes/monster/monster_devourer.tscn`):**
  * `CharacterBody3D` com `NavigationAgent3D`, malha 3D realista (com material PBR orgânico), `AudioStreamPlayer3D` (passos/respiração), `PerceptionSystem` e `MonsterStateMachine`.
* **`wing_north_controller.tscn` (`scenes/levels/wing_north/wing_north_controller.tscn`):**
  * Gerencia a troca de sub-árvores entre `wing_north_present.tscn` e `wing_north_past.tscn`, `WorldEnvironment` dinâmico, `NavigationRegion3D` e waypoints de patrulha.
* **`wing_north_present.tscn` e `wing_north_past.tscn`:**
  * Compartilham exatamente as mesmas coordenadas espaciais (`0, 0, 0`) a partir da planta intacta do 1º andar (usada tanto na abertura ao pôr do sol quanto no Passado) para que o jogador permaneça alinhado ao trocar de época.
  * Na ala intacta, a cena de revisão instancia diretamente os quartos A (noroeste), B (nordeste), C (sudoeste) e o Quarto do Pai (sudeste). Cada quarto tem cena própria com coordenadas locais. As divisórias compartilhadas entre A/B e A/C pertencem ao A.
  * **Presente:** Entrada do Quarto do Pai bloqueada pelos escombros do teto desabado (com `fallen_door_intro.tscn` na soleira), Corredor Principal e salão comum escuros/degradados, Safe Room de observação no canto superior esquerdo (`safe_room_zone.tscn` + `investigation_table.tscn` + vidro fumê unidirecional) e portas com bloqueio causal.
  * **Passado:** Mesma planta intacta, tons sépia/âmbar (ou iluminação tranquila de pôr do sol na abertura), Quarto do Pai acessível, registros médicos (`document_pickup.tscn`) e puzzle lógico que atualiza flags em `GameState`.
* **Interativos (`scenes/interactables/`):**
  * `interactable.gd` (classe base ou componente simples com `prompt_text` e `interact(actor: Node3D)`, usando **toque único `[F]`** como padrão do jogo).
  * `fallen_door_intro.tscn`: **cutscene interativa / QTE único** isolado da abertura (implementado na Fase 5 após a base jogável pronta); não representa uma mecânica geral de *hold* no resto do jogo.
  * `door.tscn`: porta padrão com estados `OPEN`, `CLOSED`, `LOCKED`, verificando flags em `GameState`.
  * `document_pickup.tscn`: lê `DocumentData` (`.tres`) e dispara `EventBus.document_opened`.
  * `investigation_table.tscn`: na Safe Room; abre `investigation_ui.tscn` ou dispara `TimelineManager.request_timeline_switch(...)`.
  * `safe_room_zone.tscn`: `Area3D` que marca jogadores protegidos e bloqueia entrada/perseguição do monstro.
  * `hiding_spot.tscn` *(pós-MVP)*: esconderijos no mapa (armários e sob mesas) independentes da movimentação base do jogador.

### 4.1. Inventário, Itens Configuráveis, Objetos Físicos e Esconderijos
* **Inventário Simples (`inventory_ui.tscn` + `ItemData`):** Armazena pistas e itens de investigação compartilhados entre Presente e Passado.
* **Comportamento no Item (não no Player):** Futuros itens defensivos ou utilitários terão seu efeito, uso e consumo definidos na configuração do próprio item (`ItemData`/cena do item), mantendo `player.gd` enxuto e focado apenas em movimentação (sem pulo), postura, interação `[F]` e luz portátil (`lighter.tscn` / lanterna).
* **Manipulação Física de Objetos (`prop_grabber.gd` + `grabbable_prop.gd`):** Componente desacoplado na câmera ouvindo o botão esquerdo do mouse (`grab_prop` / `LMB`) para manipular móveis selecionados (`RigidBody3D`) em dois perfis — **leve/levantável** (lixeiras) e **arrasto de chão** (cadeiras e carrinho/maca com `axis_lock_angular_x/z` e leve redução de velocidade do jogador). Regras de segurança obrigatórias:
  * Movimentação exclusivamente via velocidade/força física (sem teletransporte através de paredes ou portas) com soltura automática ao exceder a distância máxima;
  * Prevenção contra elevação involuntária, *clipping* ou empurrão anômalo da cápsula do jogador ao segurar/empurrar um objeto (mesmo sem ação de pulo);
  * Compatibilidade com portas (`DoorInteractable`) e `NavigationRegion3D` — **destruição pelo monstro:** o Devorador atravessa esses objetos destruindo-os ao contato (método/gancho `destroy_by_monster()` em `GrabbableProp`, soltando automaticamente da mão do jogador se estiver sendo segurado, removendo o bloqueio físico imediatamente e acionando destroços/efeito visual + gancho de SFX), garantindo que móveis arrastados nunca travem a IA nem bloqueiem passagens;
  * Restauração limpa das posições ao reiniciar a fase e gancho de emissão para o `StimulusBus` (`VIBRATION` / `SOUND`) em impactos ou arrasto rápido.
* **Esconderijos no Mapa:** Implementados como objetos de cenário (`hiding_spot.tscn`) que sinalizam estado protegido ao jogador/sensores, sem complicar o controlador FPS.

---

## 5. Máquina de Estados do Monstro por Sentidos ("O Devorador de Conceitos")

A IA do monstro é dividida em **Percepção Modular** (`PerceptionSystem`) e **Máquina de Estados Finita** (`MonsterStateMachine`).

### 5.1. Sistema de Percepção Modular (`PerceptionSystem`)
* Controlado por um Resource `MonsterStageConfig` (`stage_id`, `patrol_speed`, `chase_speed`, `suspicion_decay`, `enabled_sensors`).
* Sensores registrados como nós filhos em `PerceptionSystem`:
  1. **`VibrationSensor` (Estágio 1: Larval — MVP):**
     * Inscreve-se em `StimulusBus.stimulus_emitted` filtrando `StimulusType.VIBRATION`.
     * Calcula distância efetiva até `stimulus.origin` comparando com `stimulus.radius` e sensibilidade do estágio.
     * Emissão prevista do jogador:
       * Parado: `0.0` (invisível ao sensor);
       * Andando agachado: raio mínimo/abaixo do limiar de detecção (seguro perto do monstro);
       * Andando em pé: raio moderado (gera suspeita → `Investigate`);
       * Correndo (`Shift`): raio amplo e alta intensidade (eleva suspeita rapidamente → `Chase`).
  2. **`HearingSensor` (Estágio 2: Assimilado — Pós-MVP):**
     * Filtra `StimulusType.SOUND` (clique do isqueiro, queda de objetos, portas abertas bruscamente).
  3. **`VisionSensor` (Estágio 3: Pesadelo — Pós-MVP):**
     * Usa `Area3D` (cone frontal) + `RayCast3D` de linha de visão, modulado pela iluminação do isqueiro e flag de esconderijo.

### 5.2. Estados da FSM (`MonsterStateMachine`)
* **`Inactive`:** Monstro oculto/desabilitado (colisão e física pausadas) enquanto o jogador está no **Passado** ou durante a cutscene inicial sob a porta.
* **`Patrol`:** Move-se entre `Marker3D` waypoints do corredor usando `NavigationAgent3D`. Reduz suspeita gradualmente.
* **`Investigate`:** Ao detectar vibração moderada, move-se até `last_stimulus_position`, realiza pausa de varredura (`scan_timer`) e retorna para `Patrol` se nenhum novo estímulo ocorrer.
* **`Chase`:** Ativado quando o nível de alerta atinge o máximo ou por estímulo intenso contínuo (ex.: corrida próxima). Persegue a origem atualizada enquanto houver estímulo; se o alvo entrar em uma `SafeRoomZone` ou o rastro esfriar, muda para `Investigate` do último ponto válido fora da sala.
* **`Attack`:** Ao alcançar distância de captura fora da Safe Room, trava o alvo e emite `EventBus.player_caught`.

### 5.3. Proteção da Safe Room
* A Safe Room da Ala Norte é a sala de observação dos funcionários no canto superior esquerdo (com vidro fumê unidirecional e armário interno para esconderijo).
* No MVP base, a malha de navegação (`NavigationRegion3D`) exclui a área interna da Safe Room quando protegida e a `SafeRoomZone` (`Area3D`) registra os jogadores no interior via `EventBus` (`safe_room_entered` / `safe_room_exited`).
* Regra de design confirmada para evolução com trava de porta e esconderijos: a proteção absoluta depende de o jogador **trancar a porta da Safe Room por dentro**; caso permaneça aberta ou destrancada, a criatura poderá invadir e o jogador deverá recorrer ao armário interno.
* A porta consulta a posição do ator na zona da sala ao iniciar e durante o gesto de segurar F. Ao completar o gesto, a lingueta na face interna da folha gira 90° para indicar o estado da trava. Pelo corredor, o jogador pode operar a porta destrancada por toque.

---

## 6. Sistema de Troca entre Presente e Passado

### 6.1. Estratégia Dual-Timeline (`remove_child` / `add_child`)
* O `WingController` instancia `wing_north_present.tscn` e `wing_north_past.tscn` no carregamento da ala e mantém ambas em memória (em cache no script).
* Apenas a timeline ativa permanece anexada à `SceneTree` do `WingController`.
* A remoção da árvore retira os corpos e as áreas do mundo físico. A instância continua em memória e pode receber sinais de Autoloads. Cada ala conecta seus ouvintes globais ao entrar na árvore e os desconecta ao sair. O controlador cancela ações pendentes antes da troca e libera também a ala desanexada ao encerrar a fase. [Ciclo de vida de Node](https://docs.godotengine.org/en/stable/classes/class_node.html)

### 6.2. Fluxo Completo da Transição
1. O jogador interage com a `InvestigationTable` na Safe Room (tendo reunido os documentos/pistas necessários no Presente) ou com o ponto de retorno no Passado.
2. `TimelineManager.request_timeline_switch(target)` inicia a transição (`is_transitioning = true`) e emite `timeline_transition_started`.
3. O input do jogador é temporariamente bloqueado e `timeline_transition.tscn` reproduz o efeito visual/sonoro (fade + shader de transição *noir*/sépia + SFX).
4. No pico da transição (tela encoberta):
   * `WingController` remove a sub-árvore atual (`remove_child`) e anexa a sub-árvore da nova época (`add_child`).
   * `WorldEnvironment` alterna o perfil visual:
     * **Presente:** sombras profundas em preto e azul-petróleo escuro, neblina densa e iluminação mínima.
     * **Passado:** tons sépia e âmbar quente, ambiente preservado e iluminação legível.
   * O monstro transiciona para `Inactive` ao entrar no **Passado** e retoma `Patrol` (em waypoint seguro fora da Safe Room) ao voltar ao **Presente**.
   * Nós reativos da cena ativa consultam `GameState` (ex.: senha descoberta ou puzzle resolvido no Passado destranca porta/passagem correspondente no Presente).
5. Após a confirmação do controlador, o manager atualiza `current_timeline` e emite `timeline_changed`. Ao terminar o fade, limpa `is_transitioning`, emite `timeline_transition_finished` e libera os controles. Pedidos para a época atual ou durante uma troca são ignorados.

### 6.3. Contratos de reentrada e reinício

* O controlador reaplica as flags de portas e documentos a cada ativação. Em uma instância reutilizada, `_ready()` normalmente só roda na primeira entrada. A troca da árvore deve ocorrer fora dos callbacks de colisão. [Ciclo de vida de Node](https://docs.godotengine.org/en/stable/classes/class_node.html)
* Cada época reserva na Safe Room um ponto de chegada com piso e espaço livre para a cápsula em pé. Durante a troca, zerar a velocidade do jogador e posicioná-lo nesse ponto. Restabelecer a proteção da sala antes de habilitar estímulos ou captura.
* Ao voltar ao Presente, aguardar a sincronização da região ativa com o mapa de navegação antes de pedir a primeira rota. A FSM descarta o alvo anterior e usa os waypoints do Presente. A captura exige alvo desprotegido e caminho físico livre entre os corpos, inclusive na soleira da sala. [Navegação com agentes](https://docs.godotengine.org/en/stable/tutorials/navigation/navigation_using_navigationagents.html)
* Os Autoloads sobrevivem à recarga de `main.tscn`. Em **Tentar Novamente**, cancelar callbacks da transição anterior, restaurar `PRESENT`, limpar o bloqueio de transição e reiniciar `GameState` antes de carregar a nova ala. A nova partida começa sob a porta.

---

## 7. Direção de Arte 2.5D e Contraste Visual

* **Mundo Ilustrado (*Noir*):** Paredes, pisos e móveis recebem materiais com `noir_world.gdshader` (contraste acentuado, hachura/nanquim nas sombras, paleta frio/azul-petróleo no Presente e sépia/âmbar no Passado).
* **Anomalia 3D Realista:** O monstro **não** usa o shader *noir*; usa `StandardMaterial3D` PBR realista com iluminação dinâmica e sombras suaves, destacando-o visualmente como um corpo estranho invadindo o cenário ilustrado.
* A estilização é aplicada **por material nos objetos do cenário** (e não como filtro pós-processado na tela inteira) justamente para preservar esse contraste.
