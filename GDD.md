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
* **Protagonista:** Uma jovem (1,65 m) que vai até um hospital psiquiátrico isolado visitar seu pai (ex-militar) internado.
* **Abertura Tranquila e Incidente Inicial:** Toda a visita ao hospital acontece ao pôr do sol, com vista para o mar entre as árvores ao fundo. A luz começa a cair quando se inicia o terror. Quando o clímax atinge o pico com barulhos vindos de fora do quarto, ela vai verificar a porta, que explode em sua direção, empurra-a contra o banheiro e derruba o teto — soterrando e bloqueando o interior do Quarto do Pai (que deixa de ser explorável na parte de terror).
* **Início da Fase de Terror (Cutscene Interativa / QTE Único):** A tela abre no escuro com som abafado de alarme. A protagonista acorda caída sob a porta de entrada derrubada do Quarto do Pai. O jogador segura `[F]` para empurrar a porta, levanta-se e assume o controle livre em primeira pessoa (WASD + Mouse) já voltado para o corredor da ala. O pai desapareceu. Trata-se de uma sequência narrativa única de abertura, e não de uma mecânica recorrente do jogo.

## 4. Loop Principal de Gameplay
1. **Exploração no Presente (Tensão):** Navegar pelos corredores escuros usando movimentação livre (`WASD`, corrida `Shift`, agachamento `C` para reduzir ruído/vibração; **sem pulo**), uma fonte de luz portátil (**isqueiro** no MVP / lanterna), **manipulação física de objetos do cenário** (segurar o botão esquerdo do mouse `LMB` para mover lixeiras, arrastar cadeiras e empurrar a maca/carrinho com cama — gerar impactos ou arrasto brusco pode produzir vibração/ruído, e o **Devorador atravessa e destrói esses objetos ao passar por eles**, impedindo que o jogador use móveis para travar a criatura) e **esconderijos espalhados pelo mapa** (armários e sob camas/mesas). Cada toque em `T` risca o isqueiro uma vez. A primeira tentativa tem 30% de chance de acender, a segunda tem 70% e a terceira sempre acende. A primeira verificação ocorre aos 45 s de jogo após acender e se repete a cada 10 s enquanto a chama durar. Em cada verificação, a chama tem 15% de chance de apagar em repouso, 35% ao andar agachado, 50% ao caminhar em pé e 80% ao correr.
2. **Safe Rooms (Salas Seguras):** Salas estratégicas do hospital (na Ala Norte, a sala de observação dos funcionários no canto superior esquerdo, com janela interna em L de vidro fumê só de dentro para fora). Contêm a **Mesa de Investigação** e um armário de esconderijo. A sala protege o jogador contra a entrada do monstro **quando a porta é trancada por dentro**; se o jogador deixá-la aberta ou destrancada, a criatura pode entrar e será preciso se esconder.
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
