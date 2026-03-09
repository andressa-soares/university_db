
# Modelagem de Banco de Dados — Sistema Acadêmico

Este projeto apresenta a modelagem de dados de um **Sistema Acadêmico de Faculdade**, desenvolvida a partir da interpretação de um enunciado contendo regras de negócio descritas em linguagem natural.

O objetivo foi transformar essas regras em um **modelo relacional consistente**, capaz de suportar operações reais de um sistema acadêmico, como:

- gestão de cursos
- cadastro de alunos e professores
- controle de disciplinas
- oferta de turmas
- matrícula de alunos
- acompanhamento de desempenho acadêmico

A modelagem foi inicialmente desenvolvida em **DBML (Database Markup Language)** e posteriormente implementada em **PostgreSQL**, com inicialização automática via **Docker Compose**.

---

# Estrutura do Projeto

```
project-root
│
├── docker-compose.yml
│
├── db
│   └── migration
│       └── V1__init_schema.sql
│
└── queries
    └── queries_sistema_academico.sql
```

### docker-compose.yml
Arquivo responsável por subir um container **PostgreSQL** e inicializar automaticamente o banco de dados utilizando os scripts da pasta de migrations.

### db/migration/V1__init_schema.sql
Contém:

- definição de tipos ENUM
- criação das tabelas
- chaves primárias
- chaves estrangeiras
- constraints de unicidade
- dados iniciais de exemplo

Esse script é executado automaticamente na criação do banco.

### queries/queries_sistema_academico.sql
Arquivo com consultas SQL demonstrando como o modelo responde perguntas reais do domínio acadêmico.

---

# Visão da Arquitetura do Banco

O modelo foi projetado seguindo boas práticas de **modelagem relacional**, garantindo consistência e integridade dos dados.

O sistema separa três camadas importantes do domínio acadêmico:

## Estrutura Curricular

Define quais disciplinas pertencem a cada curso e em qual período elas são recomendadas.

Tabelas envolvidas:

- curso
- disciplina
- grade_curricular

## Oferta Acadêmica

Representa quando uma disciplina é ofertada, em qual período letivo e qual professor é responsável.

Tabelas envolvidas:

- turma
- periodo_letivo
- professor

## Participação do Aluno

Registra o vínculo entre alunos e turmas, bem como desempenho acadêmico.

Tabelas envolvidas:

- aluno
- matricula

---

# Tecnologias Utilizadas

- PostgreSQL
- Docker
- Docker Compose
- DBML
- SQL

Conceitos aplicados:

- Modelagem Entidade‑Relacionamento
- Normalização de dados
- Integridade referencial
- Constraints de unicidade
- Tipos ENUM
- Consultas analíticas SQL

---

# Executando o Projeto

## Pré‑requisitos

- Docker
- Docker Compose

## Subir o banco de dados

```bash
docker compose up
```

Na primeira execução o PostgreSQL irá automaticamente executar:

```
db/migration/V1__init_schema.sql
```

Esse processo:

1. cria o banco
2. cria o esquema
3. insere dados iniciais

---

# Resetando o Banco

Como o Docker utiliza volumes persistentes, os scripts de inicialização são executados apenas uma vez.

Para recriar o banco:

```bash
docker compose down -v
docker compose up
```

---

# Exemplos de Consultas

O projeto inclui consultas SQL que demonstram como o modelo suporta operações acadêmicas reais.

Exemplos:

- quantidade de alunos por curso
- histórico acadêmico de um aluno
- média de desempenho por disciplina
- professores com maior carga de alunos
- alunos com baixa frequência
- alunos que concluíram todas as disciplinas do curso

Veja:

```
queries/queries_sistema_academico.sql
```

---

# Objetivo do Projeto

Este projeto foi desenvolvido como exercício de **modelagem de banco de dados**, com foco em traduzir regras de negócio em estruturas relacionais coerentes.

O processo envolveu:

1. interpretação do problema
2. identificação de entidades
3. definição de relacionamentos
4. criação do modelo relacional
5. implementação em SQL
6. validação através de consultas

O objetivo principal é demonstrar como **compreender o domínio do problema é fundamental para projetar bancos de dados sólidos**.

---

# Autor

Projeto desenvolvido como estudo de modelagem de dados e portfólio por Andressa Soares.
