# Ranking de Gastos de Deputados

![Badge de Status](https://img.shields.io/badge/status-concluído-green)
![Badge de Linguagem](https://img.shields.io/badge/linguagem-Ruby-red)
![Badge de Framework](https://img.shields.io/badge/framework-Rails-red)

Projeto desenvolvido como parte do processo seletivo para a vaga de Desenvolvedor Backend na [Agenda Edu](https://agendaedu.com/).

## 📝 Descrição

A aplicação tem como objetivo analisar e apresentar os dados de despesas parlamentares da Câmara dos Deputados do Brasil, focando nos gastos dos deputados de um estado específico, informado pelo usuário.

O sistema permite o upload do arquivo CSV oficial (obtido no Portal da Transparência), processa os dados, os armazena em um banco de dados e exibe um ranking dos deputados que mais gastaram, com a possibilidade de visualizar os detalhes de cada despesa.

## ✨ Funcionalidades

- **Upload de Arquivo:** Interface para o usuário enviar o arquivo CSV de despesas (`Ano-2024.csv`).
- **Filtragem por Estado:** O processamento dos dados foca apenas no estado (UF) fornecido pelo usuário.
- **Ranking de Deputados:** Listagem dos deputados do estado selecionado, ordenados pelo somatório de seus gastos (`vlrLiquido`).
- **Detalhes de Despesas:** Visualização de todas as despesas de um deputado específico, incluindo data, fornecedor, valor e o link para a nota fiscal.
- **Destaque de Maior Gasto:** Na página de detalhes, a despesa de maior valor do parlamentar é destacada.
- **Otimização de Queries:** As consultas ao banco de dados foram estruturadas para evitar o problema de N+1, garantindo a performance da aplicação.

## 💻 Tecnologias Utilizadas

- **Backend:** Ruby 3.4.1, Ruby on Rails 8.0
- **Frontend:** HTML5, CSS3, e o framework Hotwire (padrão do Rails)
- **Banco de Dados:** SQLite3 (para o ambiente de desenvolvimento)
- **Testes:** Minitest (framework de testes padrão do Rails)

## 🚀 Como Executar o Projeto

Para executar este projeto em seu ambiente local, siga os passos abaixo.

### Pré-requisitos

- Ruby (versão 3.4.1 ou similar)
- Bundler (`gem install bundler`)
- Node.js e Yarn (para o pipeline de assets do Rails)
- Um clone deste repositório

### Instalação e Execução

1.  **Clone o repositório:**
    ```bash
    git clone [https://github.com/David-Cunha/desafio-ranking-deputados.git](https://github.com/David-Cunha/desafio-ranking-deputados.git)
    ```

2.  **Navegue até a pasta do projeto:**
    ```bash
    cd desafio-ranking-deputados
    ```

3.  **Instale as dependências do projeto:**
    ```bash
    bundle install
    ```

4.  **Crie e prepare o banco de dados:**
    ```bash
    rails db:migrate
    ```

5.  **Inicie o servidor Rails:**
    ```bash
    rails server
    ```

6.  **Acesse a aplicação:**
    Abra seu navegador e acesse [http://localhost:3000](http://localhost:3000).

## ✅ Executando os Testes

Para garantir a qualidade e o funcionamento correto das funcionalidades, o projeto conta com uma suíte de testes automatizados. Para executá-los, rode o seguinte comando no seu terminal:

```bash
rails test
```

## 🏛️ Arquitetura e Decisões de Projeto

- **Service Objects:** A lógica de importação e processamento do arquivo CSV foi encapsulada em um Service Object (`CsvImporterService`). Essa abordagem foi escolhida para:
  - Manter os Controllers "magros" e focados em sua responsabilidade de gerenciar requisições e respostas.
  - Facilitar a manutenção e o teste da lógica de importação de forma isolada.
  - Promover a reutilização do código, seguindo o princípio de Single Responsibility (SRP).

- **Prevenção de N+1:** Na listagem principal de deputados, foi utilizada uma única consulta otimizada com `left_joins`, `group` e `SUM` para calcular o total de despesas de cada parlamentar. Isso evita que o Rails precise fazer uma consulta separada para cada deputado, melhorando drasticamente a performance.

## 📈 Possíveis Melhorias (Bônus)

- [ ] Implementar gráficos (usando Chart.js ou a gem `chartkick`) para uma visualização mais rica dos dados.
- [ ] Processar o upload do CSV em um background job (com Sidekiq/Redis) para não travar a requisição do usuário, dado o tamanho do arquivo.
- [ ] Adicionar paginação na tela de detalhes de despesas de um deputado.
- [ ] Fazer o deploy da aplicação em um serviço de nuvem como Heroku ou AWS.
- [ ] Criar uma documentação de API mais detalhada com exemplos (usando Swagger ou RSwag).

## 🧑‍💻 Autor

**David Nascimento**

- GitHub: [@David-Cunha](https://github.com/David-Cunha)
