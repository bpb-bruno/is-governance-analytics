# Plataforma de Analytics para Governança de Segurança da Informação

> Implementação de referência, segura para portfólio, voltada a analytics governado, monitoramento da qualidade dos dados e automação de relatórios operacionais.

[![Status](https://img.shields.io/badge/status-estudo%20de%20caso%20para%20portf%C3%B3lio-blue)](#status-do-projeto)
[![Foco](https://img.shields.io/badge/foco-engenharia%20anal%C3%ADtica%20%7C%20governan%C3%A7a%20de%20dados-green)](#o-que-este-projeto-demonstra)
[![Privacidade](https://img.shields.io/badge/dados-sint%C3%A9ticos%20%2F%20sanitizados-orange)](#dados-privacidade-e-seguran%C3%A7a)

## Status do projeto

Este repositório apresenta uma versão sanitizada e reproduzível de portfólio de uma iniciativa corporativa de analytics para Governança de Segurança da Informação.

A solução original foi desenvolvida em um ambiente corporativo e incluía fontes, fluxos de trabalho, regras de negócio e dashboards confidenciais. Este repositório público **não deve** conter exportações corporativas, dados pessoais, credenciais, URLs internas, screenshots com informações sensíveis ou configurações proprietárias.

A versão de portfólio utiliza dados sintéticos e nomes genéricos de fontes para demonstrar a arquitetura, as decisões de engenharia e as práticas de governança sem divulgar informações confidenciais.

## Problema de negócio

Equipes de governança frequentemente gerenciam controles, riscos, auditorias, planos de ação, exceções de políticas e campanhas de conscientização em múltiplos sistemas e planilhas. Quando essas fontes são consolidadas manualmente, surgem problemas recorrentes:

- registros duplicados e inconsistentes;

- métricas divergentes entre equipes;

- informações incompletas ou desatualizadas;

- rastreabilidade limitada entre uma métrica do dashboard e sua origem;

- atividades repetitivas de preparação de relatórios;

- identificação lenta de pendências e problemas de qualidade dos dados.

Este projeto demonstra como transformar fontes operacionais heterogêneas em produtos analíticos governados, com validação, automação, modelos semânticos e dashboards orientados à decisão.

## Visão geral da solução

A solução está organizada em uma arquitetura analítica composta por múltiplas camadas:

```mermaid
flowchart LR
    A[Fontes operacionais\nCSV, XLSX, APIs, listas] --> B[Ingestão e validação]
    B --> C[Transformação e padronização]
    C --> D[Modelos analíticos governados]
    D --> E[Controles de qualidade e reconciliação]
    D --> F[Modelos semânticos]
    E --> G[Monitoramento da qualidade]
    F --> H[Dashboards executivos e operacionais]
    G --> H
    H --> I[Apoio à decisão e acompanhamento]
```

A implementação pública foi dimensionada de forma proporcional ao objetivo do portfólio. O foco está em reprodutibilidade, qualidade dos dados, clareza do modelo e documentação, e não na reprodução de um ambiente corporativo proprietário.

## Principais capacidades

### 1. Administração das fontes

A arquitetura de referência suporta múltiplas categorias de fontes, como:

- registros de controles e conformidade;

- agendas e resultados de auditoria;

- dados de remediação e planos de ação;

- registros de riscos e exceções;

- indicadores-chave de risco e desempenho;

- resultados de campanhas de conscientização em segurança;

- dados de referência organizacionais.

Neste repositório, todas as fontes são sintéticas ou sanitizadas.

### 2. Ingestão e transformação

O pipeline demonstra como:

- carregar arquivos estruturados e fontes tabulares;

- padronizar nomes de colunas e tipos de dados;

- tratar registros ausentes e duplicados;

- normalizar valores de status, risco e prioridade;

- preservar metadados da origem;

- produzir tabelas analíticas reproduzíveis;

- separar cargas de desenvolvimento e de produção.

### 3. Controles de qualidade dos dados

A camada de qualidade foi projetada para identificar:

- campos obrigatórios vazios;

- chaves de negócio duplicadas;

- datas inválidas;

- valores de status inconsistentes;

- registros órfãos;

- alterações inesperadas de schema;

- divergências entre sistemas relacionados;

- registros desatualizados ou incompletos.

Os resultados da qualidade são expostos como registros auditáveis, em vez de ficarem ocultos dentro dos cálculos dos dashboards.

### 4. Modelos analíticos governados

A versão de portfólio segue uma abordagem de modelagem dimensional, com separação clara entre:

- fatos;

- dimensões;

- tabelas de referência;

- metadados operacionais;

- resultados de qualidade;

- definições de métricas.

Diferentes domínios podem ser mantidos em modelos separados quando possuem públicos, requisitos de segurança ou frequências de atualização distintos. Exemplos incluem operações de governança, campanhas de conscientização e exceções de políticas.

### 5. Dashboards orientados à decisão

A camada analítica pode apoiar visões de:

- status executivo;

- controles e remediações;

- auditorias e testes;

- riscos e exceções;

- indicadores-chave de risco;

- indicadores-chave de desempenho;

- campanhas de conscientização;

- pendências e monitoramento da qualidade dos dados.

O dashboard não é o produto principal. Sua finalidade é tornar a informação governada útil para priorização e acompanhamento.

## O que este projeto demonstra

Este projeto demonstra experiência prática com:

- engenharia analítica;

- modelagem dimensional;

- integração de múltiplas fontes;

- gestão da qualidade dos dados;

- padronização de métricas;

- automação operacional;

- relatórios orientados à governança;

- reconciliação entre sistemas de origem;

- separação entre desenvolvimento e produção;

- melhoria de processos com impacto mensurável;

- comunicação entre públicos técnicos e não técnicos.

## Posicionamento no portfólio

Dentro do roadmap de portfólio proposto, este projeto se encaixa principalmente em:

### Enquadramento principal: DataTrust Pipeline

É uma base forte para um produto de dados governado, pois inclui ingestão, validação, transformação, controles de qualidade, modelos semânticos e documentação orientada à linhagem.

### Enquadramento secundário: ContractGuard

Os componentes de reconciliação e os aspectos relacionados a alterações de schema podem evoluir para um módulo específico de contratos de dados e análise de impacto. Essa evolução deve ser desenvolvida como uma extensão separada, evitando tornar o projeto atual desnecessariamente complexo.

### Capacidade relacionada: automação operacional

A automação de relatórios, atualizações e verificações de qualidade é uma capacidade relevante por si só. Ela pode ser apresentada como um estudo de caso de automação, mas o projeto não deve ser descrito como uma aplicação de IA enquanto não houver uma camada de IA implementada e avaliada separadamente.

### Atualmente não se enquadra em PolicyLens ou TrustEval Lab

O projeto atual não demonstra geração aumentada por recuperação — RAG —, avaliação de LLMs ou testes de segurança de IA. Essas capacidades devem permanecer em projetos separados para manter uma narrativa de portfólio clara e credível.

## Arquitetura de referência

```
Fontes sintéticas / sanitizadas
        |
        v
Camada de ingestão
        |
        v
Regras de validação e qualidade dos dados
        |
        v
Tabelas padronizadas de staging
        |
        v
Modelos analíticos dimensionais
        |
        +--> Relatórios de reconciliação e qualidade
        |
        +--> Catálogo e definições de métricas
        |
        v
Camada semântica
        |
        v
Dashboards operacionais e executivos
```

## Estrutura sugerida do repositório

```
is-governance-analytics/
├── app/
│   └── dashboard/
├── data/
│   ├── sample/
│   └── generated/
├── docs/
│   ├── architecture.md
│   ├── data-dictionary.md
│   ├── metric-catalogue.md
│   └── privacy-and-security.md
├── pipeline/
│   ├── ingest.py
│   ├── validate.py
│   ├── transform.py
│   └── reconcile.py
├── quality/
│   ├── rules.py
│   └── reports.py
├── models/
├── tests/
├── .github/
│   └── workflows/
├── .env.example
├── .gitignore
├── pyproject.toml
├── LICENSE
├── SECURITY.md
└── README.md
```

A estrutura exata deve ser ajustada à implementação real. Não declare diretórios, testes, dashboards ou ferramentas que não estejam presentes no repositório.

## Modelo de dados

Um modelo de dados público possível inclui as seguintes entidades genéricas:

- `fact_controls`;

- `fact_action_plans`;

- `fact_audits`;

- `fact_policy_exceptions`;

- `fact_awareness_campaigns`;

- `dim_date`;

- `dim_process`;

- `dim_owner`;

- `dim_risk`;

- `dim_status`;

- `dim_source`;

- `quality_results`;

- `metric_definitions`.

Cada tabela deve documentar:

- finalidade de negócio;

- granularidade;

- chave primária;

- principais chaves estrangeiras;

- frequência de atualização;

- responsável pelo dado;

- regras de qualidade;

- limitações conhecidas.

## Estratégia de qualidade e validação

A versão pública deve incluir testes automatizados para as regras de negócio mais importantes, incluindo:

- campos obrigatórios não vazios;

- chaves de negócio únicas quando aplicável;

- datas válidas e em ordem coerente;

- valores de status pertencentes ao domínio aprovado;

- registros de fatos com referências válidas às dimensões;

- categorias de risco utilizando a escala documentada;

- divergências de reconciliação entre fontes sendo reportadas;

- definições de métricas compatíveis com os cálculos implementados.

Exemplo de resultado de validação:

```
Dataset: policy_exceptions
ID da execução: 2026-portfolio-demo-001
Linhas recebidas: 1.000
Linhas aceitas: 972
Linhas rejeitadas: 28
Score de qualidade: 97,2%
Problemas críticos: 0
Alertas: 3
```

Os valores acima são apenas ilustrativos. Substitua-os pelos resultados produzidos pelo dataset sintético público.

## Medição do impacto operacional

A iniciativa original demonstrou valor por meio da redução da consolidação manual e da automação de atividades de atualização e geração de relatórios. Na versão pública, o impacto deve ser medido por meio de um cenário reproduzível antes e depois:

| Atividade | Linha de base manual | Processo automatizado | Melhoria |
| --- | --- | --- | --- |
| Consolidação das fontes | A medir | A medir | A calcular |
| Revisão da qualidade dos dados | A medir | A medir | A calcular |
| Preparação dos relatórios | A medir | A medir | A calcular |
| Reconciliação | A medir | A medir | A calcular |

Não copie números internos de produtividade para o repositório público sem autorização explícita para divulgá-los.

## Configuração local

### Requisitos

- Python 3.11 ou superior;

- Git;

- opcionalmente: Docker;

- opcionalmente: Power BI Desktop ou outra ferramenta de visualização compatível, caso um arquivo de dashboard seja incluído separadamente.

### Instalação

```bash
git clone https://github.com/<seu-usuario>/is-governance-analytics.git
cd is-governance-analytics
python -m venv .venv
source .venv/bin/activate  # Windows: .venv\\Scripts\\activate
pip install -e ".[dev]"
```

### Configuração

Copie o arquivo de configuração de exemplo:

```bash
cp .env.example .env
```

Nunca coloque credenciais, tokens de acesso, URLs internas ou strings de conexão corporativas no arquivo `.env`, em notebooks ou em arquivos versionados.

### Gerar dados de exemplo

```bash
python -m pipeline.generate_sample_data
```

### Executar a validação

```bash
python -m pipeline.validate
```

### Executar o pipeline de transformação

```bash
python -m pipeline.run
```

### Executar os testes

```bash
pytest
```

### Iniciar o dashboard

```bash
streamlit run app/dashboard/main.py
```

Os comandos acima representam uma interface-alvo para a versão pública. Eles devem ser atualizados para refletir a implementação real antes da publicação.

## Dados, privacidade e segurança

A documentação original contém a classificação `INTERNAL USE ONLY`. Antes de publicar qualquer repositório ou screenshot, faça uma revisão formal de liberação.

O repositório público não deve conter:

- arquivos de fontes corporativas;

- dados pessoais ou de colaboradores;

- nomes e URLs de sistemas internos;

- detalhes de controle de acesso;

- credenciais e chaves de API;

- regras de negócio proprietárias;

- screenshots internos;

- números operacionais exatos quando forem confidenciais;

- dashboards exportados contendo informações organizacionais.

Utilize dados sintéticos, nomes genéricos de fontes e screenshots recriados. Se o projeto for baseado em experiência profissional, descreva-o como um **estudo de caso de portfólio sanitizado** e diferencie claramente:

- o que foi implementado no ambiente original;

- o que foi reproduzido neste repositório;

- o que é ilustrativo;

- o que não pode ser divulgado.

## Limitações

Esta versão de portfólio não afirma reproduzir o ambiente corporativo original. Ela não fornece:

- acesso a sistemas corporativos;

- credenciais de produção;

- dados organizacionais reais;

- uma plataforma de dados corporativa completa;

- evidências formais de certificação ou conformidade;

- garantias de serviço em nível de produção.

A solução é uma demonstração de portfólio de práticas de arquitetura, engenharia analítica e governança.

## Roadmap

- [ ] Adicionar geradores de fontes sintéticas;

- [ ] Adicionar validação de schema e contratos de dados;

- [ ] Adicionar relatórios automatizados de reconciliação;

- [ ] Adicionar catálogo de métricas;

- [ ] Adicionar documentação de linhagem dos dados;

- [ ] Adicionar testes unitários e de integração;

- [ ] Adicionar GitHub Actions para execução do pipeline;

- [ ] Adicionar dashboard de qualidade em Streamlit;

- [ ] Adicionar uma demonstração pública no Hugging Face Spaces;

- [ ] Adicionar um módulo específico de análise de impacto de schema inspirado no ContractGuard;

- [ ] Avaliar se um assistente de IA deve ser desenvolvido como um projeto separado do tipo PolicyLens.

## Autor

**Bruno P. Brito**

Profissional generalista de Dados e IA, com foco em engenharia analítica, governança de dados, produtos de dados confiáveis e soluções de apoio à decisão.

## Licença

Escolha uma licença somente depois de confirmar que todo o código e todos os recursos podem ser publicados. Dados sintéticos e código de portfólio desenvolvido originalmente podem utilizar uma licença open source, mas materiais corporativos não devem ser redistribuídos sem autorização.
