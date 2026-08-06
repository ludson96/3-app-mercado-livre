# Clone do App Mercado Livre

🌍 Read this in [English](README.en.md)

Projeto desenvolvido como parte de um desafio, com o objetivo de criar um clone parcial da interface e funcionalidades do aplicativo Mercado Livre, utilizando Flutter e MobX para gerenciamento de estado.

## 📝 Sobre o Projeto

O objetivo deste desafio consiste na criação de um aplicativo semelhante ao Mercado Livre, onde o usuário visualiza uma lista de produtos e pode adicioná-los ao carrinho de compras. O aplicativo deve mostrar a quantidade de produtos no carrinho de forma reativa, ou seja, conforme o usuário adiciona um produto, a contagem no ícone do carrinho é atualizada instantaneamente. Essa reatividade é implementada utilizando MobX.

## 🖼️ Tela (Preview)

<img src="assets/images/mercado-livre.gif" alt="Demonstração do App" width="300"/>

## ✨ Funcionalidades

-   **Listagem de Produtos:** Uma página principal exibe uma lista de 15 produtos.
-   **Simulação de Carregamento:** Ao iniciar, o app exibe um `CircularProgressIndicator` por alguns segundos, simulando uma chamada de API.
-   **Carrinho de Compras:** Uma página dedicada para listar os itens adicionados ao carrinho.
-   **Contador Reativo:** O ícone do carrinho na `AppBar` mostra a quantidade de itens, atualizando em tempo real via MobX.
-   **Adicionar ao Carrinho:** Lógica para adicionar itens ao carrinho.
-   **Verificação de Duplicidade:** O sistema verifica se um produto já está no carrinho antes de adicioná-lo.
-   **Feedback Visual (SnackBar):**
    - Se o produto **não** estiver no carrinho, um SnackBar amarelo informa que foi adicionado.
    - Se o produto **já** estiver no carrinho, um SnackBar vermelho informa que não foi adicionado.
-   **Sistema de Avaliação (Rating):** Cada produto deve ter uma pontuação de 5 estrelas que o usuário pode alterar.

## 🛠️ Tecnologias Utilizadas

-   **Flutter**: Framework para desenvolvimento de aplicações multiplataforma.
-   **Dart**: Linguagem de programação utilizada pelo Flutter.
-   **MobX**: Para gerenciamento de estado reativo.
-   **GetIt**: Injetor de dependência para desacoplar as interfaces.

## 🚀 Como Executar o Projeto

Para rodar este projeto em sua máquina local, você precisará ter o Flutter instalado. Depois, siga os passos abaixo:

1.  **Clone o repositório** (se estiver usando git):
    ```bash
    git clone https://github.com/ludson96/3-app-mercado-livre.git

    cd 3-app-mercado-livre
    ```

2.  **Instale as dependências** com o Flutter:
    ```bash
    flutter pub get
    ```

3.  **Execute o aplicativo**:
    ```bash
    flutter run
    ```
