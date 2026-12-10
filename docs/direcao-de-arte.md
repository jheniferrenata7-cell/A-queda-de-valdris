# Direção de Arte — A Queda de Valdris

Documento oficial de identidade visual do projeto. Versão 1.0 — fase de revisão dos 4 assets iniciais.
Data: 2026-12-09. Status: em revisão (nada aprovado ainda).

## 1. Referência e princípios

Referência principal de qualidade e linguagem: screenshot de Warspear Online enviada pelo
usuário (cidade do deserto, praça com NPCs, barracas, estátua, palmeiras). A referência é usada
apenas como régua de qualidade — proporção, densidade, perspectiva e acabamento. **Nenhum
sprite, personagem, mapa ou material de Warspear é copiado.** Todos os personagens, criaturas,
cenários e nomes de Valdris são originais.

Princípios:
- Aparência de MMORPG comercial, não de jogo infantil ou protótipo.
- Pixel art detalhada, com leitura clara mesmo em sprites pequenos.
- Consistência total: os 4 assets desta fase (e os centenas futuros) pertencem ao mesmo universo.
- Qualidade percebida alvo: 85% a 90% da referência.

## 2. Análise da referência (o que a imagem ensina)

### 2.1 Proporção dos personagens
Personagens humanoides têm cerca de 1,5 tile de altura. Cabeça pequena em relação ao corpo
(aprox. 1/6 da altura total), ombros largos, pernas curtas. A silhueta é reconhecível a 10 metros
de distância na tela: arma, escudo, elmo e capa se leem antes dos detalhes.

### 2.2 Tamanho em relação ao cenário
O personagem é pequeno diante do mundo. Uma praça cabe 8 a 12 personagens lado a lado.
O cenário domina a tela; o jogador é um elemento dele, não o centro. Isso dá sensação de
mundo grande e explorável.

### 2.3 Perspectiva da câmera
Visão de cima com leve inclinação (top-down três-quartos): o chão é visto de cima em grade
quadrada, mas personagens, construções e objetos mostram a face frontal. Pés no chão do tile,
cabeça erguida. Nada de vista lateral pura nem isométrica 45°.

### 2.4 Densidade de detalhes
Quase não há chão vazio. Cada tile carrega microdetalhes: pedrinhas, rachaduras, flores,
vasos, barris, barracas, estátuas, animais. A riqueza vem da quantidade de elementos pequenos
bem desenhados, não de efeitos.

### 2.5 Paleta de cores
Chão quente e dessaturado (areia/bege) como base neutra; objetos e personagens com cores
saturadas e contrastantes (vermelho e amarelo dos toldos, verde das palmeiras, roxo e azul das
barracas). A regra: base neutra + acentos fortes. Nunca tudo saturado, nunca tudo cinza.

### 2.6 Texturas
Textura é sugerida com poucos pixels: 2 a 3 tons por material. Pedra = base cinza + juntas
escuras + 1 tom de luz. Madeira = base marrom + veios escuros. Metal = base + brilho branco
pontual. Sem gradientes suaves, sem ruído aleatório.

### 2.7 Iluminação
Luz chapada de cima, com sombra projetada simples: elipse escura e semitransparente sob os pés
do personagem e sob os objetos. Um ponto de brilho no metal, no vidro e no slime. Sem luz
dinâmica nesta fase.

### 2.8 Contornos
Contorno escuro de 1 pixel ao redor de personagens e objetos, com cor próxima do material
(azul-marinho no metal, marrom-escuro na madeira), nunca preto puro chapado. O contorno é o
que separa o personagem do chão e garante leitura em qualquer terreno.

### 2.9 Estilo de animação
Poucos quadros, movimento direto e legível: caminhada em 4 a 6 quadros, idle com leve
respiração (2 a 4 quadros), ataque em 4 quadros com antecipação e golpe. Sem interpolação
suave — o charme é o movimento marcado, quadro a quadro.

### 2.10 Construção dos terrenos
Chão em grade de tiles quadrados com junta sutil. Cada tile tem variação própria, mas as
bordas se conectam sem emenda visível. Transições (grama→terra, grama→pedra) usam tiles de
borda dedicados, nunca corte seco.

### 2.11 Aparência das criaturas
Criaturas têm a mesma escala e acabamento dos personagens jogáveis: mesmo contorno, mesma
luz, mesma densidade de detalhe. Um slime não é "uma bola verde": tem núcleo, brilho,
transparência sugerida e personalidade (olhos, deformação, reação).

## 3. Identidade própria de Valdris

Valdris não é o deserto da referência. É fantasia medieval sombria de reino caído:
- Paleta base mais fria que a referência: pedra cinza-azulada, grama verde-escura, madeira
  envelhecida. Os acentos quentes (dourado da Ordem da Aurora, brasa da forja) aparecem em
  pontos, não no chão inteiro.
- Regiões claras existem (Vila do Refúgio é a mais quente e acolhedora) e escurecem à medida
  que o jogador avança até a Capital Morta.
- Inimigos mortos-vivos têm paleta fria (osso branco-acinzentado, manto escuro, brilho
  espectral), contrastando com o aço e o dourado dos vivos.

## 4. Padrão técnico único (vale para todos os assets)

### 4.1 Resolução e escala
| Elemento | Medida |
|---|---|
| Tile base | 32 × 32 px |
| Frame de personagem/criatura | 64 × 64 px (personagem ocupa ~40 × 52 px dentro do frame; altura ≈ 1,5 tile) |
| Frame de slime | 64 × 64 px (corpo ~44 × 32 px, mais baixo e largo que um humanoide) |
| Tile de terreno | 32 × 32 px |
| Ampliação de exibição | 2× ou 3× com filtro Nearest (sem suavização) |

### 4.2 Perspectiva
Top-down três-quartos, como a referência. Personagens de frente no idle e de lado
(virados para a direita) na caminhada/corrida/ataque. O espelhamento horizontal cobre a
direção oposta; não se desenha o lado esquerdo separadamente.

### 4.3 Quadros por animação
| Animação | Quadros | FPS |
|---|---|---|
| Idle | 4 | 6 |
| Caminhada | 4 | 10 |
| Corrida | 4 | 12 |
| Ataque | 4 | 10 |
| Receber dano (hurt) | 2 | 8 |
| Morte | 4 | 8 |

Spritesheets: grade de 5 linhas × 4 colunas, cada célula 64 × 64 px, linhas na ordem
idle, caminhada, corrida/ataque conforme o asset, hurt, morte. Células sem uso ficam com o
fundo-chave. O arquivo `manifest.json` de cada asset registra quais células são válidas.

### 4.4 Paleta compartilhada (16 cores base)
- Aço claro #C8D0D8 · Aço escuro #6E7A88 · Dourado #E8B84B · Dourado escuro #9A7422
- Couro #7A5230 · Couro escuro #4A2E18 · Tecido azul #2E4E8F · Tecido azul escuro #1C3059
- Osso #E8E0C8 · Osso sombra #A89E80 · Manto morto #3A3348 · Brilho espectral #7FE0C8
- Slime #3FA66A · Slime claro #7FE0A0 · Slime núcleo #B8F0C8
- Grama #4A7A3A · Grama clara #6A9A4A · Terra #8A6A42 · Pedra #9A9A92 · Pedra escura #6A6A62
- Contorno padrão #1E2430 (azul-marinho quase preto, nunca preto puro)

### 4.5 Transparência
Arquivos finais em PNG com canal alfa. Durante a geração, usa-se fundo magenta #FF00FF
como cor-chave, removida no pós-processamento. Nenhum pixel magenta pode restar no asset
final. Sombras sob os pés são desenhadas como elipse semitransparente no próprio frame.

### 4.6 Contorno, luz e textura
Contorno de 1 px na cor de contorno padrão (ou variante do material). Luz de cima:
brilho de 1 a 2 px no topo do elmo, ombros e lâmina. Textura com 2 a 3 tons por material,
sem gradiente.

### 4.7 Organização dos spritesheets
- Um spritesheet por asset: `<asset>_spritesheet.png` (grade 5×4 de 64×64, total 256×320).
- Frames individuais: `<asset>_<animacao>_f<nn>.png` (nn = 01..04).
- Manifesto: `<asset>_manifest.json` com animações, quadros válidos e fps.
- Terreno: `terreno_tileset.png` (grade 4×4 de 32×32, total 128×128) + tiles individuais
  `tile_<nome>_f<nn>.png` + `terreno_manifest.json` com o mapa da grade.

### 4.8 Convenção de nomes
- Assets: `01_cavaleira`, `02_esqueleto`, `03_slime`, `04_terreno`.
- Animações: `idle`, `walk`, `run`, `attack`, `hurt`, `death`, `jump`, `move`.
- Pastas: `review/assets/<asset>/` na fase de revisão; `assets/aprovados/<asset>/` só após
  aprovação do usuário (não mover nada sem autorização).

## 5. Os 4 assets desta fase

| # | Asset | Descrição | Animações |
|---|---|---|---|
| 01 | Cavaleira jogável | Mulher cavaleira, armadura de aço detalhada com filete dourado, tabardo azul, elmo com pluma, escudo pipa e espada longa. Silhueta reconhecível. | idle, walk, run, attack, hurt |
| 02 | Esqueleto inimigo | Guerreiro esqueleto hostil, ossatura detalhada, crânio rachado com olhos espectrais, espada enferrujada, manto escuro rasgado. Mesma proporção da cavaleira. | idle, walk, attack, hurt, death |
| 03 | Slime | Criatura viva gelatinosa verde-azulada, corpo translúcido com núcleo claro e brilho, olhos expressivos, formato orgânico com deformação. | idle, move, jump, hurt, death |
| 04 | Terreno grama e pedra | Grama detalhada (4 variações), terra (2), caminho de pedra (2), calçamento medieval (3), transições grama→terra (2), grama→pedra (2), terra→pedra (1). Tiles conectáveis sem emenda. | — (tiles estáticos) |

## 6. Regras de originalidade
- Nada de copiar sprites, personagens, mapas ou nomes de Warspear Online.
- A referência define o nível de qualidade, não o conteúdo.
- Todo asset passa por revisão do usuário antes de ir para a pasta de aprovados.

## 7. Fluxo de revisão
1. Produzir → 2. Salvar em `review/assets/` → 3. Gerar prévia ampliada →
4. Organizar spritesheets → 5. Galeria HTML + demo interativa →
6. Aguardar avaliação do usuário → 7. Corrigir se pedido →
8. Só após aprovação, mover para aprovados e integrar ao projeto.
Silêncio não é aprovação.
