# Game Design Document (GDD) — Projeto Terror 2.5D

## 1. Visão Geral
* **Gênero:** Terror Psicológico, Sobrevivência e Investigação em Primeira Pessoa (2.5D).
* **Engine:** Godot 4 (Cenas 3D simples + Texturas/Shaders 2D estilizados).
* **Referências:** Tensão, vulnerabilidade e ritmo de *Outlast* e *Resident Evil 7*, combinados com a estética de quadrinhos *noir* de alto contraste de *The Darkest Files* e Amnesia: The Bunker.
* **Plataforma Alvo:** PC (Steam) com multiplayer por Jogador-Host (P2P / Listen Server) com até 4 jogadores.

## 2. Direção de Arte e Contraste Visual
* **O Mundo (2D dentro do 3D):** Corredores, salas e móveis são construídos com geometria 3D simples, revestidos com texturas ilustradas em estilo *noir* (nanquim pesado, sombras em preto e azul-petróleo escuro no presente; tons sépia e âmbar quente nas memórias do passado).
* **A Anomalia (3D Realista/Distorcido):** O monstro é o **único elemento 3D com iluminação realista/orgânica** do jogo. Esse contraste visual proposital faz a criatura parecer um corpo estranho rasgando a realidade ilustrada do hospital.

## 3. Premissa e Abertura
* **Protagonista:** Uma jovem que vai até um hospital psiquiátrico isolado visitar seu pai internado.
* **Incidente Inicial:** Durante a visita, um alarme geral dispara e o caos toma conta do prédio. A porta do quarto do pai é arrebentada de fora para dentro, atingindo a protagonista e deixando-a desacordada.
* **Início Jogável (Cutscene Interativa / QTE Único):** A tela abre no escuro com som abafado de alarme. A câmera está caída no chão sob a porta derrubada. O jogador segura `[F]` para empurrar a porta, levanta-se e assume o controle livre em primeira pessoa (WASD + Mouse). O pai desapareceu. Trata-se de uma sequência narrativa única de abertura, e não de uma mecânica recorrente do jogo.

## 4. Loop Principal de Gameplay
1. **Exploração no Presente (Tensão):** Navegar pelos corredores escuros usando movimentação livre (`WASD`, corrida `Shift`, agachamento `C` para reduzir ruído/vibração), uma fonte de luz portátil (**isqueiro** no MVP / lanterna) e **esconderijos espalhados pelo mapa** (armários e sob mesas). Cada toque em `T` risca o isqueiro uma vez. A primeira tentativa tem 30% de chance de acender, a segunda tem 70% e a terceira sempre acende. A primeira verificação ocorre aos 45 s de jogo após acender e se repete a cada 10 s enquanto a chama durar. Em cada verificação, a chama tem 15% de chance de apagar em repouso, 35% ao andar agachado, 50% ao caminhar em pé e 80% ao correr.
2. **Safe Rooms (Salas Seguras):** Salas trancadas espalhadas pelo hospital onde o monstro não entra. Contêm uma **Mesa de Investigação**.
3. **Inventário Simples e Itens Configuráveis:** O jogador carrega um inventário simples com pistas e itens de investigação compartilhados entre **Presente** e **Passado**. Futuros itens defensivos terão sua lógica e uso definidos na configuração do próprio item, sem acoplar mecânicas de combate ao personagem jogável.
4. **Viagem ao Passado (Investigação):** Ao reunir e conectar documentos, fotos e objetos na Mesa de Investigação da Safe Room, a protagonista é transportada para uma versão do **passado** daquela mesma ala do hospital.
   * No passado não há perseguição física.
   * O jogador explora o ambiente intacto, lê registros médicos, resolve puzzles de lógica e descobre o que aconteceu com os pacientes e com seu pai.
   * Resolver o mistério do passado desbloqueia caminhos, senhas ou chaves para avançar no presente.

## 5. A Criatura: "O Devorador de Conceitos"
* **Origem:** Protótipo desenvolvido em laboratório para apagar traumas e doenças psicológicas da mente humana. Em vez de destruir os traumas, a criatura os assimilou e passou a assumir a forma dos piores medos e pesadelos dos pacientes.
* **Mecânica de Evolução:** A criatura evolui de acordo com o progresso da história, desbloqueando novos sentidos de caça:

| Estágio | Momento do Jogo | Sentidos Ativos | Estratégia de Sobrevivência |
| :--- | :--- | :--- | :--- |
| **Estágio 1: Larval** | Início / Ala Norte | **Vibração** (Cego e surdo) | Andar agachado ou ficar completamente imóvel quando a criatura passar por perto. Correr revela a posição. |
| **Estágio 2: Assimilado** | Meio / Ala Médica | **Vibração + Audição** | Evitar derrubar objetos, abrir portas devagar e não riscar o isqueiro perto dela (o som do clique atrai). |
| **Estágio 3: Pesadelo** | Final / Subsolo | **Vibração + Audição + Visão** | Apagar o isqueiro totalmente, evitar linhas de visão e se esconder dentro de armários ou debaixo de mesas. |

## 6. Escopo do MVP (Primeira Versão Jogável)
* **Mapa:** 1 corredor principal + Quarto do Pai + 1 Safe Room (versão Presente e versão Passado).
* **Sistemas Básicos:** Controlador FPS (andar, correr, agachar, balanço de câmera), sistema de isqueiro/luz portátil, leitura de documentos e inventário simples (Presente/Passado), transição Presente/Passado e IA do Estágio 1 do monstro (patrulha + detecção por vibração). A cutscene interativa única de abertura entra na etapa final do MVP (após a base jogável pronta); esconderijos ativos e itens defensivos entram na expansão pós-MVP.