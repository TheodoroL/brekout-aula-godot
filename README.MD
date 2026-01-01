# 🎮 Breakout - Jogo Educacional em Godot

Um jogo clássico de Breakout desenvolvido em Godot 4.3 como projeto educacional. O objetivo é destruir todos os blocos na tela rebatendo a bola com o jogador.

## 📋 Descrição

Este é um jogo no estilo Breakout/Arkanoid onde o jogador controla uma barra na parte inferior da tela e deve rebater uma bola para destruir todos os blocos coloridos. O jogo apresenta 4 fases com dificuldades crescentes e um sistema de gerenciamento de blocos com diferentes níveis de vida.

## 🎯 Características

- **4 Fases Progressivas**: Desafios crescentes do Fase01 ao Fase04
- **Sistema de Vida dos Blocos**: Blocos com 1 a 3 pontos de vida que mudam de cor conforme o dano
- **Física Realista**: Movimento suave da bola com colisão em paredes e objetos
- **Efeitos Sonoros**: Sons de impacto com jogador, blocos e barreiras
- **Interface Simples**: Resolução 800x600 com design limpo

## 🎨 Sistema de Cores dos Blocos

- 🟢 **Verde**: 3 pontos de vida
- 🔵 **Azul**: 2 pontos de vida
- 🔴 **Vermelho**: 1 ponto de vida
- ⚪ **Branco**: Estado padrão

## 🕹️ Controles

- **Lançar Bola**: Ação "Lançar Bola" (configurável no projeto)
- **Reiniciar**: Ação "Reniciar"
- **Sair**: Ação "Sair"

## 📁 Estrutura do Projeto

```
brekout-aula-godot/
├── scnes/                   # Cenas do jogo
│   ├── Bloco/              # Sistema de blocos destrutíveis
│   ├── Bola/               # Mecânica da bola
│   ├── Jogador/            # Controle do jogador
│   ├── GameManager/        # Gerenciador do jogo
│   ├── Fase01-04/          # 4 fases do jogo
│   └── Fim/                # Tela final
├── arquivos/
│   └── assets/             # Recursos visuais e sonoros
│       ├── sprites/        # Gráficos (bola, jogador, campos)
│       ├── sons/           # Efeitos sonoros
│       └── fonte/          # Fonte de texto
└── project.godot           # Configuração do projeto
```

## 🚀 Como Executar

1. Instale o [Godot Engine 4.3](https://godotengine.org/download) ou superior
2. Clone este repositório
3. Abra o projeto no Godot
4. Pressione F5 ou clique em "Play" para iniciar o jogo

## 🎓 Aspectos Técnicos

- **Engine**: Godot 4.3
- **Linguagem**: GDScript
- **Resolução**: 800x600 (não redimensionável)
- **Modo de Renderização**: GL Compatibility
- **Estrutura**: Baseada em nós e cenas

## 📦 Assets

Os assets utilizados neste projeto incluem:

- Sprites customizados para bola, jogador e campos (preto, roxo, verde)
- Efeitos sonoros para impactos
- Fonte pixelada (PublicPixel)

Veja os créditos completos em `arquivos/Créditos dos Assets.txt`

## 🛠️ Mecânicas Implementadas

- Sistema de colisão entre bola, jogador e blocos
- Gerenciamento de fases com progressão automática
- Sistema de contagem de blocos restantes
- Reset de bola após queda
- Escolha aleatória de direção inicial da bola
- Timer para transição entre fases

## 📝 Notas de Desenvolvimento

Este projeto foi desenvolvido com propósito de estudos para demonstrar conceitos de:

- Gerenciamento de cenas no Godot
- Física 2D e colisões
- Sistema de sinais e comunicação entre nós
- Estruturação de código em GDScript
- Design de níveis progressivos

## 🤝 Contribuições

Este é um projeto educacional. Sinta-se livre para usar como base para aprendizado.
