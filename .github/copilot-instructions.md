# Project notes (managed by Prompt Optimizer)

<!-- prompt-optimizer:memory:begin -->

> Auto-generated from Prompt Optimizer workspace memory.
> Do not edit between markers — edits will be overwritten on the next sync.

### README (excerpt)

# 🎲 RollDice App — Estudo de Flutter

> 📱 Aplicativo Flutter que simula a rolagem de um dado de 6 lados, criado como projeto de estudo para compreender os fundamentos do Flutter: widgets, estado, composição e boas práticas.

**👤 Autor:** Marcos Antonio Da Silva Pinto  
**🎯 Objetivo:** Material de revisão para iniciantes em Flutter, com definições claras e exemplos diretos extraídos do código.

---

## 📚 Índice

1. [Sobre o Projeto](#-sobre-o-projeto)
2. [Estrutura de Arquivos](#-estrutura-de-arquivos)
3. [Conceitos Fundamentais](#-conceitos-fundamentais)
4. [Análise Arquivo por Arquivo](#-análise-arquivo-por-arquivo)
5. [Árvore de Widgets](#-árvore-de-widgets)
6. [Boas Práticas Aplicadas](#-boas-práticas-aplicadas)
7. [Como Executar](#-como-executar)

---

## 🎯 Sobre o Projeto

O **RollDice App** é um aplicativo simples que exibe um dado de 6 lados e um botão **"Roll Dice"**. Ao clicar, o dado é rolado aleatoriamente e a imagem é atualizada na tela.

### ✨ Funcionalidades

- 🎲 Exibe uma imagem de dado (1 a 6)
- 🔄 Botão para rolar o dado aleatoriamente
- 🎨 Fundo com gradiente verde
- 📱 Interface centralizada e responsiva

### 🧠 O que este projeto ensina

| Conceito | Onde aparece |
|---|---|
| `StatelessWidget` | `GradientContainer` |
| `StatefulWidget` | `DiceRoller` |
| `setState()` | Atualização do dado |
| Composição de widgets | `main.dart` |
| Construtores nomeados | `GradientContainer.green()` |
| Interpolação de strings | `'dice-$currentDiceRoll.png'` |
| Gerenciamento de recursos | `pubspec.yaml` |

---

## 📁 Estrutura de Arquivos

      roll_dice_app/
      ├── lib/
      │ ├── main.dart # Ponto de entrada do app
      │ ├── gradient_container.dart # Widget de fundo com gradiente
      │ └── dice_roller.dart # Widget do dado (stateful)
      ├── assets/
      │ └── images/
      │ ├── dice-1.png
      │ ├── dice-2.png
      │ ├── dice-3.png
      │ ├── dice-4.png
      │ ├── dice-5.png
      │ └── dice-6.png
      └── pubspec.yaml # Configuração e dependências

---

## 🧩 Conceitos Fundamentais

### 🏗️ O que é um Widget?

> **Definição:** Um **widget** é a unidade básica de construção da interface no Flutter. Tudo o que você vê na tela é um widget — textos, botões, imagens, layouts e até o próprio aplicativo.

No Flutter, a interface 
... (truncated)

### Project knowledge graph (auto)

- **__workspace_seed__**: Aggregated workspace harvest
- **to**: Symbol: to (defined in linux/flutter/ephemeral/flutter_linux/fl_value.h)
- **that**: Symbol: that (defined in linux/flutter/ephemeral/flutter_linux/fl_texture_gl.h)
- **linux/flutter/ephemeral/flutter_linux/fl_texture_gl.h**: Source file — 108 lines
- **fl_texture_gl**: File name: linux/flutter/ephemeral/flutter_linux/fl_texture_gl.h
- **linux/flutter/ephemeral/flutter_linux/fl_texture_registrar.h**: Source file — 96 lines
- **fl_texture_registrar**: File name: linux/flutter/ephemeral/flutter_linux/fl_texture_registrar.h
- **linux/flutter/ephemeral/flutter_linux/fl_value.h**: Source file — 689 lines

<!-- prompt-optimizer:memory:end -->
