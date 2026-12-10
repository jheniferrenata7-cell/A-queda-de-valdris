# A Queda de Valdris

Jogo offline 2D em pixel art, estilo Warspear Online, feito no **Godot 4**.
Fantasia sombria, em portugues. Um jogador, sem servidor, com o progresso
salvo no proprio aparelho.

Historia: o Rei Aldric fez um pacto com o Rei Esqueleto para vencer uma
guerra. Os mortos tomaram a capital Valdris, e 20 anos depois os filhos dos
refugiados comecam a reconquista, regiao por regiao, ate a Sala do Trono.

> Este e o esqueleto do projeto: codigo, cenas e arte provisoria para
> comecar a jogar e testar. A arte final sera feita no Aseprite e o
> multiplayer (web app) entra depois, sem mudar a historia.

## Como abrir no Godot 4

1. Instale o **Godot 4.2 ou mais novo** (https://godotengine.org/download).
2. No Godot, clique em **Importar** e escolha o arquivo `project.godot`
   desta pasta (ou arraste a pasta para a lista de projetos).
3. Aperte **F5** (ou o botao de play) para rodar. A cena inicial e
   `scenes/main.tscn`.

Nao precisa instalar mais nada: nao ha plugins nem dependencias externas.

## Controles

| Acao | Tecla / botao |
|---|---|
| Andar | WASD ou setas |
| Atacar | Espaco ou Z (ou botao "Ataque") |
| Defesa | Botao "Defesa" (placeholder) |
| Magia | Botao "Magia" (-10 MP) |
| Pocao | Botao "Pocao" (+30 HP) |

O inimigo esqueleto persegue o jogador e ataca ao encostar. Ao morrer,
ele solta ouro, que aparece no contador da tela.

## Estrutura de pastas

```
a-queda-de-valdris/
  project.godot            Configuracao do Godot 4 (2D, pixel art, 1280x720)
  README.md                Este arquivo
  scenes/
    main.tscn              Cena inicial: chao, jogador, esqueleto, slime e HUD
    vila_do_refugio.tscn   Regiao 1: vila segura com NPCs, cerca e saida
  scripts/
    game.gd                Autoload "Game": ouro, nivel, XP e save/load
    player.gd              Jogador (CharacterBody2D): andar, atacar, dano, cura
    enemy.gd               Inimigo (esqueleto/slime): perseguir, atacar, ouro
    ui.gd                  HUD: barras de HP/MP, ouro, nivel e botoes
  assets/
    sprites/characters/    cavaleiro.png (jogador)
    sprites/enemies/       esqueleto.png, slime.png
    sprites/tiles/         tiles_atlas.png (grade 3x3: grama, pedra, terra)
    audio/                 (vazio por enquanto)
```

## Save / load

O progresso (ouro, nivel, XP, regiao e mapa atual) e salvo em
`user://save.json`, ou seja, na pasta do usuario do sistema — funciona
offline e sobrevive a fechar o jogo. O save e carregado sozinho quando o
jogo abre (autoload `Game`) e salvo ao trocar de mapa.

## As 5 regioes e os 35 mapas

O mundo tem 5 regioes com 7 mapas cada (35 no total), ligadas andando ate
a borda do mapa — igual no Warspear, sem teleporte livre. Cada regiao
termina numa masmorra com chefe.

| Regiao | Niveis | Mapas (7 por regiao) | Chefe |
|---|---|---|---|
| 1. Vila do Refugio | 1–5 | Praca da Fonte, Rua do Ferreiro, Mercado e Armazem, Bairro das Casas, Cerca Norte, Cerca Sul, **Porao da Forja** | Ferreiro Louco |
| 2. Floresta Apodrecida | 6–12 | Clareira, Trilha das Raizes, Pantano Verde, Cemiterio Antigo, Bosque das Aranhas, Ruinas do Altar, **Cripta das Raizes** | Viuva da Floresta |
| 3. Estrada dos Exilados | 13–19 | Posto Neutro, Estrada Alta (PvP), Acampamento da Aurora, Acampamento da Cinza, Pedreira, Vila Queimada, **Forte Quebrado** | Capitao Traidor |
| 4. Portoes de Valdris | 20–26 | Acampamento do Cerco, Campo de Batalha, Pe da Muralha, Torres e Ameias, Bairro Militar Morto, Portao Principal, **Esgotos** | Carrasco de Aldric |
| 5. Capital Morta | 27–30 | Avenida Real, Mercado Morto, Bairro Nobre, Catedral Profanada, Cemiterio Real, Patio do Palacio, **Sala do Trono** | Rei Esqueleto (raid) |

**O que ja existe neste projeto:**

- `scenes/main.tscn` — cena inicial de teste (chao, jogador, inimigos, HUD).
- `scenes/vila_do_refugio.tscn` — Regiao 1, mapa da vila: praca de pedra,
  NPCs (Ferreiro, Mercador, Capita da Vila), cerca com colisao e a
  `ExitTrigger` na abertura de baixo, que chama `Game.go_to_next_map()`.

**O que falta criar (proximos passos):**

- Os outros 6 mapas da Vila do Refugio e os 28 mapas das regioes 2 a 5.
  Cada mapa novo e uma cena `.tscn` igual a `vila_do_refugio.tscn`:
  um `TileMap` com o chao, os NPCs/inimigos, a cerca e uma `ExitTrigger`
  apontando para o proximo mapa.
- As masmorras e os 5 chefes (o `enemy.gd` ja serve de base: basta mudar
  `max_hp`, `speed`, `attack_damage` e o sprite na cena).
- As outras 3 classes (Mago, Arqueiro, Sacerdote) alem do Cavaleiro.
- Sistema de grupo/guilda/arena — so na versao web app multiplayer.

## Arte (provisoria)

Os sprites incluidos sao **provisorios**, gerados para testar o jogo:

- `cavaleiro.png` (96x128), `esqueleto.png` (69x128) e `slime.png`
  (169x128): PNG com fundo transparente, prontos para o Godot.
- `tiles_atlas.png` (384x384, 9 tiles de 128x128): linha 1 grama,
  linha 2 pedra, linha 3 terra. O `TileSet` das cenas ja usa este atlas.
- `tiles_grama_pedra.png` e a imagem original 3x3 antes do recorte.

A arte final deve ser refeita no Aseprite no mesmo tamanho de tile
(128x128 ou 16x16/32x32, se preferir tiles menores) e substituida nestas
mesmas pastas, mantendo os nomes dos arquivos para nao quebrar as cenas.

## Dicas para continuar

- Para criar um mapa novo, duplique `scenes/vila_do_refugio.tscn` no
  editor do Godot, renomeie e pinte o chao no `TileMap` com o atlas.
- Para criar um inimigo novo, duplique o no `Esqueleto` de `main.tscn`,
  troque o `Sprite2D` e ajuste `max_hp`, `speed` e `gold_drop` no
  inspetor (sao `@export` do `enemy.gd`).
- Para mudar a cena inicial, altere `run/main_scene` no `project.godot`.
