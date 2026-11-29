# Arquitetura Analítica para Governança de Segurança da Informação

> Arquitetura ponta a ponta para integração de dados, monitoramento operacional, estruturação de datasets, modelagem semântica, segurança de acesso e relatórios governados.

[![Status](https://img.shields.io/badge/status-estudo%20de%20caso%20para%20portf%C3%B3lio-blue)](#status-do-projeto)
[![Foco](https://img.shields.io/badge/foco-engenharia%20anal%C3%ADtica%20%7C%20governan%C3%A7a%20de%20dados-green)](#o-que-este-projeto-demonstra)
[![Tecnologias](https://img.shields.io/badge/tecnologias-power%20query%20%7C%20power%20bi%20%7C%20dax-orange)](#tecnologias-e-ferramentas)

Versão em inglês: [English](README.md)

## Status do projeto

Este repositório apresenta uma versão sanitizada de portfólio de uma arquitetura analítica para Governança de Segurança da Informação.

O projeto representa um processo ponta a ponta composto por camadas de fontes, automações, transformação, datasets, modelos semânticos, controles de qualidade, segurança de acesso, monitoramento e dashboards. O Power BI é uma das camadas de entrega e consumo da arquitetura, não a totalidade da solução.

A versão publicada não contém dados corporativos verídicos. Os dados, nomes, exemplos e valores apresentados são sintéticos, fictícios ou generalizados para fins de demonstração. As informações apresentadas em imagens foram censuradas ou recriadas para impedir a exposição de dados, identificadores ou referências internas.

<p align="center">
<img
    src="assets/architecture/03_Fluxograma.png"
    alt="Fluxograma da arquitetura e do processo de governança"
    width="60%"
  >
</p>

## Problema de negócio

Equipes de governança frequentemente gerenciam controles, riscos, auditorias, planos de ação, exceções de políticas e campanhas de conscientização por meio de múltiplas fontes, sistemas e planilhas. Quando essas informações são consolidadas manualmente, surgem problemas recorrentes:

- registros duplicados ou inconsistentes;

- métricas divergentes entre áreas;

- informações incompletas ou desatualizadas;

- baixa rastreabilidade entre uma métrica e sua origem;

- atividades repetitivas de consolidação e preparação de relatórios;

- dificuldade para identificar pendências e problemas de qualidade;

- exposição de informações a usuários que não precisam acessá-las.

A arquitetura foi estruturada para transformar fontes operacionais heterogêneas em informação analítica governada, com etapas controladas de ingestão, transformação, modelagem, validação, segurança e consumo.

## Objetivos da arquitetura

Os principais objetivos são:

- organizar um processo analítico ponta a ponta;

- padronizar fontes e regras de transformação;

- estruturar datasets por domínio, audiência e necessidade de atualização;

- aprimorar o modelo semântico e seus relacionamentos;

- monitorar pendências, inconsistências e linhas incompletas;

- reduzir a consolidação manual de informações;

- controlar o acesso aos dados conforme a responsabilidade de cada usuário;

- disponibilizar visões executivas e operacionais para apoiar decisões;

- manter uma fonte de informação mais consistente, rastreável e governada.

![Fluxograma do Processo](assets/architecture/03_Fluxograma_Zoom_1.png)

## Visão geral da solução

A solução está organizada em seis camadas principais:

```mermaid
flowchart LR
    A[1. Fontes de dados] --> B[2. Automações e atualizações]
    B --> C[3. Transformação e padronização]
    C --> D[4. Datasets e modelos semânticos]
    D --> E[5. Controles de qualidade e segurança]
    E --> F[6. Dashboards e monitoramento]
    F --> G[Apoio à decisão e acompanhamento]
```

A arquitetura combina fontes estruturadas, processos de atualização, Power Query, modelos semânticos no Power BI, medidas DAX, controles de qualidade, Row-Level Security e dashboards para diferentes públicos.

## Camadas da arquitetura

### 1. Fontes de dados

A arquitetura pode receber informações de diferentes categorias de fontes, como:

- controles e conformidade;

- auditorias e testes;

- planos de ação e remediações;

- riscos e exceções de políticas;

- indicadores-chave de risco;

- indicadores-chave de desempenho;

- campanhas de conscientização em segurança;

- dados de referência organizacionais.

Na versão de portfólio, as fontes são sintéticas, fictícias ou generalizadas.

### 2. Automações e atualizações

As automações realizam a conexão entre as fontes e as camadas de tratamento e consumo. Entre as responsabilidades estão:

- atualização de registros;

- criação, alteração e exclusão controlada de itens;

- identificação de pendências;

- tratamento de linhas incompletas;

- consolidação de arquivos;

- atualização dos datasets;

- manutenção de informações necessárias aos relatórios.

A arquitetura foi organizada para que cada processo seja executado conforme a necessidade do domínio, evitando atualizar todas as informações com a mesma frequência quando isso não é necessário.

![Fluxograma do Processo](assets/improvements/02_Automacoes_1.png)

### 3. Transformação e padronização

A camada de transformação foi desenvolvida com Power Query para:

- carregar fontes estruturadas e tabulares;

- padronizar nomes de colunas e tipos de dados;

- tratar registros ausentes e duplicados;

- normalizar status, riscos e prioridades;

- organizar chaves e referências;

- consolidar fontes relacionadas;

- preparar dados para os modelos semânticos;

- diferenciar cargas de desenvolvimento e produção.

![Fluxograma do Processo](assets/improvements/01_Ambiente_DEV_PROD.png)

### 4. Datasets e modelos semânticos

A arquitetura utiliza três datasets independentes, segmentados por domínio, audiência e necessidade de atualização. Essa separação evita que todos os processos dependam de uma única frequência de atualização e permite uma organização mais adequada do consumo analítico.

| Dataset | Escopo principal | Frequência de atualização | Justificativa |
| --- | --- | --- | --- |
| Dataset 1 — Governança operacional | Controles, riscos, planos de ação, auditorias e indicadores operacionais | A cada 1 hora | Atender ao acompanhamento frequente de pendências e mudanças operacionais |
| Dataset 2 — Campanhas de conscientização | Resultados e indicadores de campanhas de segurança | Mensal | Atualização compatível com o ciclo de acompanhamento das campanhas |
| Dataset 3 — Exceções e informações periódicas | Exceções de políticas e informações de consolidação periódica | Semanal | Dados com menor necessidade de atualização e acompanhamento por ciclo semanal |

A segmentação dos datasets também contribui para:

- reduzir atualizações desnecessárias;

- organizar o conteúdo por processo e audiência;

- facilitar a administração do modelo;

- controlar melhor a performance;

- aplicar permissões de acesso de maneira mais adequada;

- tornar as frequências de atualização compatíveis com a necessidade real de cada domínio.

#### Evolução do modelo semântico

Em uma etapa inicial, o modelo semântico não apresentava uma lógica adequada para a organização dos relacionamentos entre tabelas. Essa estrutura dificultava a navegação pelo modelo, a manutenção das medidas e a compreensão das dependências entre fatos, dimensões e tabelas auxiliares.

| Modelo inicial |  | Modelo reorganizado |  | Modelo final |
|---|:---:|---|:---:|---|
| <img src="assets/architecture/01_Modelo_Semantico_1.png" alt="Modelo semântico inicial" width="240"> | **→** | <img src="assets/architecture/01_Modelo_Semantico_2.png" alt="Modelo semântico reorganizado" width="240"> | **→** | <img src="assets/architecture/01_Modelo_Semantico_3.png" alt="Modelo semântico final" width="240"> |

Como evolução, o modelo foi reorganizado segundo uma lógica de **esquema snowflake**, com maior separação entre entidades, dimensões, tabelas de referência e estruturas auxiliares. 

![Fluxograma do Processo](assets/architecture/01_Modelo_Semantico_4.png)

Essa reorganização proporcionou:

- relacionamentos mais claros;

- melhor separação de responsabilidades entre tabelas;

- estrutura mais fácil de navegar e manter;

- maior coerência na organização dos dados;

- melhor compreensão das dependências do modelo;

- base mais adequada para segmentar os datasets conforme a frequência de atualização.

Na sequência, dois datasets adicionais foram segmentados a partir do modelo principal para atender domínios com necessidades de atualização diferentes. O resultado foi uma arquitetura com três datasets independentes, cada um associado à sua finalidade, audiência e periodicidade.

### 5. Controles de qualidade e segurança

A camada de qualidade foi estruturada para identificar e acompanhar:

- campos obrigatórios vazios;

- chaves de negócio duplicadas;

- datas inválidas;

- valores de status inconsistentes;

- registros órfãos;

- divergências entre fontes relacionadas;

- informações desatualizadas;

- pendências em processos de governança;

- linhas incompletas que não deveriam chegar ao consumo analítico.

Os resultados das verificações são disponibilizados para acompanhamento, permitindo que os problemas sejam tratados antes ou durante o consumo dos indicadores.

![Fluxograma do Processo](assets/improvements/03_Automacoes_2_Monitoramento.png)

#### Segurança de acesso com RLS

Foi aplicada uma segunda linha de segurança por meio de **Row-Level Security (RLS)** para segmentar o acesso aos dados conforme o perfil e a responsabilidade de cada usuário.

A implementação permite:

- controlar quais registros cada usuário pode visualizar;

- restringir o acesso conforme a área, processo ou responsabilidade;

- permitir que gestores visualizem as informações das suas respectivas equipes;

- evitar que um usuário tenha acesso a registros fora do seu escopo;

- aplicar o princípio do menor privilégio;

- centralizar regras de acesso no modelo semântico;

- preservar uma experiência de análise personalizada por perfil.

A RLS não substitui os controles de acesso da plataforma. Ela funciona como uma camada adicional de segurança aplicada ao nível de linha dos dados, complementando as permissões de workspace, dataset, relatório e ambiente.

### 6. Dashboards e monitoramento

A camada de consumo disponibiliza visões para diferentes públicos e necessidades, incluindo:

- acompanhamento executivo;

- controles e remediações;

- auditorias e testes;

- riscos e exceções;

- indicadores-chave de risco;

- indicadores-chave de desempenho;

- campanhas de conscientização;

- pendências e qualidade dos dados;

- acompanhamento por equipe e gestor.

![Fluxograma do Processo](assets/architecture/02_Integracao_ServiceNow.png)

### Evolução do relatório executivo

Anteriormente, o relatório executivo era montado em slides estáticos do PowerPoint. O time precisava consultar diferentes dashboards, localizar percentuais e números atualizados e transferir manualmente essas informações para a apresentação.

Como evolução, os slides passaram a conter dashboards do Power BI incorporados ao PowerPoint. Dessa forma, os principais indicadores são atualizados automaticamente a partir do dataset, reduzindo o tempo gasto na busca, conferência e transcrição manual de números para a apresentação executiva.

O conteúdo textual do discurso apresentado à diretoria continua sendo ajustado manualmente, pois depende do contexto e da interpretação do período. Para apoiar essa etapa, o texto é mantido em uma lista do SharePoint conectada ao dataset. Assim, o dashboard pode apresentar os indicadores atualizados junto com a narrativa correspondente, mantendo a flexibilidade necessária para a comunicação executiva sem perder a automatização dos dados.

Esse fluxo combina:

- dashboards do Power BI incorporados aos slides;

- atualização automática dos indicadores a partir dos datasets;

- redução da consolidação manual de percentuais e números;

- lista do SharePoint como fonte do texto executivo;

- separação entre dados automatizados e interpretação gerencial;

- maior consistência entre o dashboard e a apresentação utilizada com a diretoria.

![Fluxograma do Processo](assets/improvements/04_Paineis_Status_Report.png)

## Arquitetura de referência

```
Fontes de dados
        |
        v
Automações e processos de atualização
        |
        v
Power Query: ingestão, tratamento e padronização
        |
        v
Modelo semântico em esquema snowflake
        |
        +--> Dataset 1: atualização a cada 1 hora
        |
        +--> Dataset 2: atualização mensal
        |
        +--> Dataset 3: atualização semanal
        |
        v
Controles de qualidade e reconciliação
        |
        v
RLS e segmentação de acessos
        |
        v
Dashboards, monitoramento e apoio à decisão
```

## Modelo de dados

A arquitetura pode ser organizada por entidades analíticas genéricas, como:

- fatos de controles;

- fatos de planos de ação;

- fatos de auditorias;

- fatos de exceções de políticas;

- fatos de campanhas de conscientização;

- dimensões de data;

- dimensões de processo;

- dimensões de responsáveis;

- dimensões de risco;

- dimensões de status;

- dimensões de origem;

- resultados de qualidade;

- definições de métricas;

- tabelas auxiliares de segurança e acesso.

Cada tabela ou entidade deve documentar:

- finalidade de negócio;

- granularidade;

- chave primária;

- principais chaves estrangeiras;

- frequência de atualização;

- responsável pelo dado;

- regras de qualidade;

- aplicação de segurança;

- limitações conhecidas.

## Estratégia de qualidade e validação

As regras de qualidade devem verificar, no mínimo:

- campos obrigatórios não vazios;

- chaves de negócio únicas quando aplicável;

- datas válidas e em ordem coerente;

- valores de status pertencentes ao domínio aprovado;

- registros de fatos com referências válidas às dimensões;

- categorias de risco utilizando a escala documentada;

- divergências entre fontes relacionadas;

- atualização adequada conforme a periodicidade do dataset;

- aplicação correta das regras de RLS;

- correspondência entre definições de métricas e medidas DAX.

## Medição do impacto operacional

A arquitetura foi concebida para reduzir atividades manuais de consolidação, atualização, reconciliação e preparação de relatórios. Para fins de demonstração deste estudo de caso, a tabela abaixo apresenta **valores fictícios e ilustrativos**, criados para representar o impacto potencial da automação. Eles não correspondem a dados corporativos verídicos.

| Atividade | Linha de base manual | Processo automatizado | Redução estimada | Ganho anual ilustrativo |
| --- | --- | --- | --- | --- |
| Consolidação de relatórios operacionais | 6 h por semana | 1 h por semana | 83,3% | 260 h/ano |
| Consolidação de campanhas de conscientização | 5 h por mês | 1 h por mês | 80,0% | 48 h/ano |
| Atualização e análise de exceções | 3 h por mês | 0,75 h por mês | 75,0% | 27 h/ano |
| Verificação de pendências e qualidade | 4 h por semana | 1 h por semana | 75,0% | 156 h/ano |
| **Total ilustrativo** | — | — | — | **491 h/ano** |

O valor total acima é uma referência fictícia para demonstrar como o impacto pode ser calculado. Em uma aplicação real, as horas devem ser substituídas por medições autorizadas, documentadas e reproduzíveis.

## Tecnologias e ferramentas

- Power Query;

- Power Automate;

- Microsoft Power BI;

- DAX;

- Sharepoint;

- OneDrive;

- modelos semânticos;

- esquema snowflake;

- Row-Level Security (RLS);

- automações de atualização;

- fontes tabulares e listas estruturadas;

- documentação de arquitetura e processos.


## Dados, privacidade e segurança

Nenhum dado corporativo verídico é publicado neste repositório. As informações utilizadas são fictícias, sintéticas, generalizadas ou recriadas para fins de portfólio.

As imagens incluídas no projeto foram censuradas ou recriadas para evitar a exposição de:

- dados pessoais;

- nomes de colaboradores;

- identificadores reais;

- URLs internas;

- credenciais ou tokens;

- nomes de ambientes corporativos;

- regras proprietárias;

- detalhes de infraestrutura;

- informações de acesso;

- dados organizacionais confidenciais.


## Autor

**Bruno P. Brito**

Profissional generalista de Dados e IA, com foco em engenharia analítica, governança de dados, Power BI, modelagem semântica, qualidade de dados e soluções de apoio à decisão.
