# 🛍️ Clone do App Mercado Livre

[![Flutter](https://img.shields.io/badge/Flutter-3.x-02569B.svg?style=for-the-badge&logo=flutter)](https://flutter.dev/)
[![Dart](https://img.shields.io/badge/Dart-3.10-0175C2.svg?style=for-the-badge&logo=dart)](https://dart.dev/)
[![MobX](https://img.shields.io/badge/MobX-2.6.0-FF5722.svg?style=for-the-badge&logo=mobx)](https://mobx.pub/)
[![GetIt](https://img.shields.io/badge/Get_It-9.2.0-5C2D91.svg?style=for-the-badge)](https://pub.dev/packages/get_it)
[![License](https://img.shields.io/badge/License-MIT-green.svg?style=for-the-badge)](LICENSE)

> 🇧🇷 **Português** | 🇺🇸 [**English Version**](README.en.md)

Aplicativo mobile desenvolvido em Flutter com gerenciamento de estado reativo via MobX e injeção de dependências com GetIt, reproduzindo a experiência de navegação, listagem de produtos e carrinho de compras inspirada no Mercado Livre.

## 📌 Navegação Rápida

- [📝 Sobre o Projeto](#-sobre-o-projeto)
- [🖼️ Preview](#️-preview)
- [✨ Funcionalidades](#-funcionalidades)
- [🛠️ Tecnologias e Ferramentas Utilizadas](#️-tecnologias-e-ferramentas-utilizadas)
- [🏛️ Arquitetura da Solução](#️-arquitetura-da-solução)
- [📁 Estrutura do Repositório](#-estrutura-do-repositório)
- [💡 Decisões Técnicas](#-decisões-técnicas)
- [🚀 Como Executar o Projeto](#-como-executar-o-projeto)

## 📝 Sobre o Projeto

O **Clone do App Mercado Livre** foi desenvolvido como parte de um desafio prático de desenvolvimento mobile com Flutter. O projeto replica a interface de marketplace do Mercado Livre com foco em reatividade em tempo real, componentização e gerenciamento de estado previsível.

O usuário navega por uma listagem de produtos com opções de parcelamento, frete grátis, avaliação interativa por estrelas e adiciona itens diretamente ao carrinho de compras. O estado global do carrinho é sincronizado instantaneamente em todos os componentes da interface através do MobX.

## 🖼️ Preview

<div align="center">
  <img src="assets/images/mercado-livre.gif" alt="Demonstração do App" width="300"/>
</div>

## 🖼️ Tela (Preview)

<img src="assets/images/mercado-livre.gif" alt="Demonstração do App" width="300"/>

## ✨ Funcionalidades

- **Catálogo de Produtos:** Listagem dinâmica de produtos com imagem, título, preço, cálculo de parcelas sem juros e tag de frete grátis.
- **Simulação de Carregamento Assíncrono:** Exibição de `CircularProgressIndicator` na inicialização simulando consulta de dados em API remota.
- **Carrinho de Compras Reativo:** Badge dinâmico na `AppBar` com a contagem de itens atualizada em tempo real via observáveis do MobX.
- **Controle de Duplicidade no Carrinho:** Validação de regra de negócio que impede adicionar o mesmo produto mais de uma vez.
- **Feedback Visual com SnackBar:**
  - 🟡 **Sucesso (Amarelo):** Notifica quando o produto foi inserido com sucesso.
  - 🔴 **Alerta (Vermelho):** Notifica quando o produto já se encontra no carrinho.
- **Tela de Carrinho Dedicada:** Renderização condicional para estado vazio (`CartEmpty`) e listagem detalhada dos itens adicionados (`CartItems`).
- **Avaliação Interativa (Rating):** Sistema de avaliação com 5 estrelas customizável por item utilizando `flutter_rating_bar`.
- **Barra de Pesquisa e Endereço:** Interface de busca integrada com campo de seleção de CEP/localização.

## 🛠️ Tecnologias e Ferramentas Utilizadas

| Camada / Finalidade | Tecnologia | Descrição |
| :--- | :--- | :--- |
| **Framework Mobile** | **Flutter 3.x** | Desenvolvimento de interface multiplataforma nativa e fluida |
| **Linguagem Principal** | **Dart 3.10+** | Tipagem forte, Null Safety e orientação a objetos moderna |
| **Gerenciamento de Estado** | **MobX 2.6.0 & Flutter MobX 2.3.0** | Estado reativo baseado em Observables, Actions e reações automáticas |
| **Injeção de Dependências** | **GetIt 9.2.0** | Service Locator para desacoplamento e acesso global ao Store |
| **Geração de Código** | **Build Runner & MobX Codegen** | Geração automática de boilerplate e bindings de estado (`.g.dart`) |
| **Componentes de UI** | **Flutter Rating Bar 4.0.1** | Widget interativo para classificação e avaliação por estrelas |
| **Ícones do Sistema** | **Cupertino Icons 1.0.8** | Ícones e elementos visuais no estilo iOS / Material Design |
| **Linter e Análise Estática** | **Flutter Lints 6.0.0** | Aplicação de boas práticas e padronização do código Dart |

<<<<<<< HEAD
## 🏛️ Arquitetura da Solução

O projeto adota uma separação clara de responsabilidades com o padrão **Store / Service Locator**, desacoplando a camada de visualização (UI) das regras de negócio e do estado da aplicação:

```mermaid
graph TD
    subgraph UI ["Camada de Apresentação (UI / Widgets)"]
        A[HomePage] --> B[SearchBar & CEP Header]
        A --> C[FilterItems]
        A --> D[ListItemsWidget]
        A --> E[CartPage]
        E --> F{Carrinho Vazio?}
        F -->|Sim| G[CartEmpty Widget]
        F -->|Não| H[CartItems Widget]
    end

    subgraph ServiceLocator ["Injeção de Dependências"]
        SL[GetIt Locator]
    end

    subgraph StateManagement ["Gerenciamento de Estado (MobX)"]
        MS[ItemsStore]
        MS --> OBS1[Observable: items]
        MS --> OBS2[Observable: cartItems]
        MS --> ACT1["Action: addItemsInCart()"]
    end

    subgraph Domain ["Modelos de Domínio"]
        M1[Item Model]
    end

    SL -.->|Fornece Singleton| MS
    D -->|Despacha Ação| ACT1
    OBS1 -->|Atualiza UI| D
    OBS2 -->|Atualiza Badge & Lista| A
    OBS2 -->|Atualiza UI| H
    MS -->|Manipula| M1
```

## 📁 Estrutura do Repositório

```text
3- app-mercado-livre/
├── assets/
│   └── images/
│       ├── cart.png               # Imagem ilustrativa de carrinho vazio
│       ├── iphone.png             # Imagem do produto no catálogo
│       └── mercado-livre.gif      # Gravação demonstrativa do app
├── lib/
│   ├── models/
│   │   └── items.model.dart       # Entidade de dados do produto
│   ├── pages/
│   │   ├── cart.page.dart         # Tela do carrinho de compras
│   │   └── home.page.dart         # Tela principal com busca, CEP e listagem
│   ├── store/
│   │   ├── items.store.dart       # Store MobX com estado reativo e ações
│   │   └── items.store.g.dart     # Código gerado pelo build_runner
│   ├── widgets/
│   │   ├── cart_empty.widget.dart # Widget para estado de carrinho vazio
│   │   ├── cart_items.widget.dart # Widget para listagem de itens no carrinho
│   │   ├── filter_items.widget.dart # Barra de filtros e contador de resultados
│   │   └── list_items.widget.dart # Card de produto, avaliação e botão de compra
│   └── main.dart                  # Ponto de entrada, injeção GetIt e tema
├── pubspec.yaml                   # Declaração de dependências e assets
└── README.md                      # Documentação do projeto
```

## 💡 Decisões Técnicas

- **Reatividade Granular com MobX:** Utilização de `Observer` e `ObservableList` para reconstruir apenas os widgets necessários (como o Badge do carrinho na AppBar), garantindo alto desempenho de renderização sem rebuilds globais da árvore de widgets.
- **Injeção com GetIt:** Registro do `ItemsStore` como singleton global na inicialização do aplicativo (`main.dart`), eliminando a necessidade de propagar instâncias via `InheritedWidget` ou construtores de widgets.
- **Feedback Imediato ao Usuário:** Controle centralizado de `SnackBar` com `hideCurrentSnackBar()` antes de emitir nova mensagem, evitando acúmulo de notificações em fila.
- **Validação no Store:** A verificação de produto duplicado reside na ação `addItemsInCart()` dentro do store, assegurando que as regras de negócio fiquem isoladas dos componentes visuais.

=======
>>>>>>> 79394d72ede710792230e2b49d745f0074edaa75
## 🚀 Como Executar o Projeto

### Pré-requisitos
- [Flutter SDK](https://docs.flutter.dev/get-started/install) instalado (versão 3.10 ou superior)
- [Dart SDK](https://dart.dev/get-dart) compatível
- Emulador Android/iOS ou dispositivo físico conectado
- VS Code, Android Studio ou terminal configurado

### Passo a Passo

1. **Clone o repositório:**
   ```bash
   git clone https://github.com/ludson96/3-app-mercado-livre.git
   cd 3-app-mercado-livre
   ```

2. **Instale as dependências:**
   ```bash
   flutter pub get
   ```

<<<<<<< HEAD
3. **(Opcional) Gerar arquivos MobX via Build Runner:**
   ```bash
   dart run build_runner build --delete-conflicting-outputs
   ```

4. **Execute o aplicativo:**
   ```bash
   flutter run
   ```

<div align="center">
  Desenvolvido por <strong>Ludson Pereira dos Santos</strong> 🚀<br />
  <a href="https://www.linkedin.com/in/ludson96/">LinkedIn</a> • <a href="https://github.com/ludson96">GitHub</a> • <a href="mailto:ludson_ps27@hotmail.com">E-mail</a>
</div>
=======
3.  **Execute o aplicativo**:
    ```bash
    flutter run
    ```
>>>>>>> 79394d72ede710792230e2b49d745f0074edaa75
