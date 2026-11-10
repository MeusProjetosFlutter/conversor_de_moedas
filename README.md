# Conversor de Moedas

Aplicativo mobile desenvolvido utilizando **Flutter e Dart**, que permite realizar a conversão entre Real Brasileiro (BRL), Dólar Americano (USD) e Euro (EUR).

O projeto consome dados de uma API externa para obter as cotações das moedas e realizar conversões utilizando os valores recebidos em tempo de execução.

## Funcionalidades

- **Conversão de moedas:** permite converter valores entre Real, Dólar e Euro.
- **Cotações atualizadas via API:** obtém as cotações das moedas através de uma requisição HTTP.
- **Conversão automática:** atualiza os valores das outras moedas conforme o usuário digita.
- **Integração com API REST:** realiza requisições HTTP para obter informações financeiras.
- **Manipulação de JSON:** processa os dados recebidos da API para extrair as cotações necessárias.
- **Interface interativa:** apresenta campos independentes para inserção dos valores de cada moeda.
- **Indicador de carregamento:** utiliza um indicador textual enquanto os dados da API estão sendo carregados.
- **Tratamento de erros:** apresenta uma mensagem caso ocorra algum erro durante a obtenção dos dados.

## Tecnologias utilizadas

- **Flutter:** framework utilizado para o desenvolvimento da interface mobile.
- **Dart:** linguagem de programação utilizada na implementação da aplicação.
- **HTTP:** pacote utilizado para realizar requisições HTTP.
- **Dart Convert:** biblioteca utilizada para decodificação dos dados JSON.
- **HG Brasil Finance API:** serviço externo utilizado para consultar as cotações das moedas.

## Conceitos praticados

- Consumo de APIs REST.
- Realização de requisições HTTP utilizando `http.get()`.
- Manipulação e conversão de dados JSON com `json.decode()`.
- Programação assíncrona com `Future` e `async/await`.
- Gerenciamento de estados de requisições utilizando `FutureBuilder`.
- Tratamento de erros com `snapshot.hasError`.
- Manipulação de dados recebidos de serviços externos.
- Utilização de `TextEditingController`.
- Captura de alterações nos campos utilizando `onChanged`.
- Comunicação entre funções através de callbacks.
- Construção de componentes reutilizáveis.
- Atualização automática dos valores durante a digitação.

## Integração com API

O aplicativo utiliza a API financeira da HG Brasil para consultar as cotações do Dólar Americano (USD) e do Euro (EUR).

As informações são obtidas através de uma requisição HTTP e processadas em formato JSON.

Após receber a resposta, a aplicação extrai os valores das moedas e utiliza essas informações para realizar os cálculos de conversão.

## Interface

| Tela Inicial  | Conversão de Moeda |
| ------------- | ------------- |
| <img width="388" height="865" alt="{7BC58E33-7AE9-49DF-BFF0-ED566B6C087D}" src="https://github.com/user-attachments/assets/648b6a1e-9bd3-4757-a6e0-788fed7b384f" />| <img width="391" height="868" alt="{9AE10F52-72B8-42F2-BE30-D88B8750668C}" src="https://github.com/user-attachments/assets/f8baf1b9-bec5-47d0-ab80-64610c32027b" />|

## Como executar o projeto

1. Clone este repositório:

```bash
git clone https://github.com/SEU-USUARIO/NOME-DO-REPOSITORIO.git
```

2. Entre na pasta do projeto:

```bash
cd NOME-DO-REPOSITORIO
```

3. Instale as dependências:

```bash
flutter pub get
```

4. Execute a aplicação:

```bash
flutter run
```

## Desenvolvedor

Projeto desenvolvido como parte dos meus estudos em **Desenvolvimento Mobile com Flutter e Dart**, com foco em integração com APIs, programação assíncrona e manipulação de dados externos.

