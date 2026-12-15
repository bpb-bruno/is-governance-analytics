# Arquitetura Analítica para Governança de Segurança da Informação

> Arquitetura ponta a ponta para integração de fontes, automação operacional, estruturação de datasets, modelagem semântica, segurança de acesso e relatórios governados.

[![Status](https://img.shields.io/badge/status-estudo%20de%20caso%20para%20portf%C3%B3lio-blue)](#status-do-projeto)
[![Foco](https://img.shields.io/badge/foco-engenharia%20anal%C3%ADtica%20%7C%20governan%C3%A7a%20de%20dados-green)](#o-que-este-projeto-demonstra)
[![Tecnologias](https://img.shields.io/badge/tecnologias-power%20query%20%7C%20power%20bi%20%7C%20dax-orange)](#tecnologias-e-ferramentas)

Versão em inglês: [English](README.md)

## Status do projeto

Este repositório apresenta uma versão anonimizada para portfólio de uma arquitetura analítica para Governança de Segurança da Informação.

O projeto representa um processo ponta a ponta composto por camadas de fontes, automações, transformação, datasets, modelos semânticos, controles de qualidade, segurança de acesso, monitoramento e dashboards. O Power BI é uma das camadas de entrega e consumo da arquitetura, não a totalidade da solução.

A versão publicada não contém dados corporativos reais. Os dados, nomes, exemplos e valores apresentados são sintéticos, fictícios ou generalizados para fins de demonstração. As informações apresentadas em imagens foram censuradas ou recriadas para impedir a exposição de dados, identificadores ou referências internas.

**Sobre os volumes:** este documento descreve as camadas e os padrões de arquitetura, não a escala exata do ambiente de origem. Números precisos de fontes, fluxos, tabelas e artefatos foram deliberadamente generalizados. A omissão é intencional e faz parte do critério de publicação: o que qualifica o trabalho é o desenho da solução e as decisões técnicas, não o inventário do ambiente.

<p align="center">
  <img
    src="assets/architecture/03_Fluxograma.png"
    alt="Fluxograma da arquitetura e do processo de governança"
    width="60%"
  >
</p>

## Público-alvo

Este documento foi escrito para quatro leitores.

**Profissionais de recrutamento técnico** que precisam avaliar rapidamente o escopo e a profundidade do trabalho. Para eles, as seções "O que este projeto demonstra" e "Impacto operacional" concentram o essencial.

**Arquitetos e engenheiros de dados** que querem entender decisões de modelagem, segmentação de datasets, controle de ambientes e tratamento de qualidade. Para eles, as seções de camadas e de modelo de dados entram no detalhe técnico.

**Gestores de governança, risco e compliance** que buscam entender o que a solução entrega e como a informação é controlada. Para eles, as seções de fontes, qualidade e segurança de acesso são o caminho.

**Profissionais de BI em transição para arquitetura**, que procuram um exemplo de organização em camadas aplicado a um domínio real de GRC.

## O que este projeto demonstra

| Camada | Conteúdo |
| --- | --- |
| 1. Fontes de dados | Múltiplas origens: relatórios da plataforma de GRC, extrações de CMDB e aprovações, biblioteca de evidências, listas de governança e dados de campanhas |
| 2. Automações | Fluxos de monitoramento, criação, atualização, exclusão, consolidação em Power Query e monitoramento isolado |
| 3. Datasets | Modelo principal e datasets adicionais segmentados por domínio |
| 4. Arquivos de relatório | Módulos de navegação, executivo, auditoria, governança de controles, indicadores, status de GRC, campanhas e exceções de política |
| 5. Visões primárias | Porta de entrada de cada processo |
| 6. Visões secundárias | Detalhe, auditoria e investigação |

O resultado é um conjunto de dashboards governados alimentados por uma fonte única, com ganho medido em horas de esforço operacional devolvidas ao time, detalhado na seção de impacto.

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

As origens se organizam em grupos funcionais:

- relatórios da plataforma de GRC: controles, tarefas de remediação, relações de aplicações e componentes, fluxo de aprovação de exceções de política e itens de configuração afetados;
- painéis de planejamento de governança;
- biblioteca de evidências: documentos de controle e evidências de auditoria, KRI e KPI;
- base consolidada de campanhas de phishing e arquivo mensal de dados brutos;
- extrações diretas de CMDB, compliance, aprovações e relação tarefa–item de configuração;
- cronogramas e tarefas extraídos da ferramenta de planejamento de trabalho;
- bases intermediárias de análise e consolidação;
- listas de governança, entre planos de ação, riscos, KRIs, KPIs, controles, exceções, contas de serviço e escopo de auditoria.

### 2. Automações e atualizações

Os fluxos fazem a conexão entre as fontes e as camadas de tratamento e consumo, divididos por intenção: **monitoramento**, **criação**, **atualização**, **exclusão**, **consolidação em Power Query** e **fluxos de monitoramento isolados**.

Entre as responsabilidades estão a atualização de registros, a criação, alteração e exclusão controlada de itens, a identificação de pendências, o tratamento de linhas incompletas, a consolidação de arquivos e a manutenção das informações necessárias aos relatórios.

Cada processo é executado conforme a necessidade do domínio, evitando atualizar todas as informações com a mesma frequência quando isso não é necessário. Os fluxos de maior volume processam mais de mil registros e atualizam centenas de itens em poucos minutos, escrevendo apenas o que mudou — o que representou redução superior a 50% no tempo de execução.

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

O controle de ambiente foi implementado com um parâmetro único, `Modo`, que alterna entre DEV e PROD. Em DEV, o carregamento é limitado por uma expressão de restrição de linhas, o que reduz travamentos durante a edição e encurta o tempo de carregamento. A regra operacional é simples: DEV ao editar, PROD ao publicar.

![Fluxograma do Processo](assets/improvements/01_Ambiente_DEV_PROD.png)

### 4. Datasets e modelos semânticos

A arquitetura utiliza três datasets independentes, segmentados por domínio, audiência e necessidade de atualização. Essa separação evita que todos os processos dependam de uma única frequência de atualização e permite uma organização mais adequada do consumo analítico.

| Dataset | Escopo principal | Frequência de atualização | Justificativa |
| --- | --- | --- | --- |
| Dataset 1 — Governança operacional | Controles, riscos, planos de ação, auditorias e indicadores operacionais | A cada 1 hora | Atender ao acompanhamento frequente de pendências e mudanças operacionais |
| Dataset 2 — Campanhas de conscientização | Resultados e indicadores de campanhas de segurança | Mensal | Atualização compatível com o ciclo de acompanhamento das campanhas |
| Dataset 3 — Exceções de política | Exceções de políticas e informações de consolidação periódica | Semanal | Dados com menor necessidade de atualização e acompanhamento por ciclo semanal |

A segmentação dos datasets também contribui para:

- reduzir atualizações desnecessárias;
- organizar o conteúdo por processo e audiência;
- facilitar a administração do modelo;
- controlar melhor a performance;
- aplicar permissões de acesso de maneira mais adequada;
- tornar as frequências de atualização compatíveis com a necessidade real de cada domínio.

#### Evolução do modelo semântico

Em uma etapa inicial, o modelo semântico não seguia um critério claro de organização dos relacionamentos entre tabelas. Essa estrutura dificultava a navegação pelo modelo, a manutenção das medidas e a compreensão das dependências entre fatos, dimensões e tabelas auxiliares.

| Modelo inicial |  | Modelo reorganizado |  | Modelo final |
|---|:---:|---|:---:|---|
| <img src="assets/architecture/01_Modelo_Semantico_1.png" alt="Modelo semântico inicial" width="240"> | **→** | <img src="assets/architecture/01_Modelo_Semantico_2.png" alt="Modelo semântico reorganizado" width="240"> | **→** | <img src="assets/architecture/01_Modelo_Semantico_3.png" alt="Modelo semântico final" width="240"> |

Como evolução, o modelo foi reorganizado em esquema estrela, com as tabelas agrupadas por propósito — fatos, dimensões, portfólios, usuários e auxiliares — e os novos fatos passaram a ser associados automaticamente à dimensão correspondente.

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

A camada de qualidade foi estruturada para identificar e acompanhar, em cada ciclo:

- campos obrigatórios vazios;
- chaves de negócio duplicadas;
- datas inválidas ou em ordem incoerente;
- valores de status inconsistentes ou fora do domínio aprovado;
- registros órfãos, sem referência válida nas dimensões;
- divergências entre fontes relacionadas;
- informações desatualizadas em relação à periodicidade do dataset;
- pendências em processos de governança;
- linhas incompletas que não deveriam chegar ao consumo analítico;
- correspondência entre definições de métricas e medidas DAX.

Os resultados das verificações alimentam dois painéis operacionais. O **Painel de Pendências** lista os itens em atraso por lista de governança. O **Painel de Linhas em Branco** aplica filtro de completude e oferece ação direta de correção. Nada incompleto chega ao dashboard.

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

A camada de consumo disponibiliza dashboards para diferentes públicos e necessidades, incluindo:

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

Em duas frentes, o processo mudou. O relatório operacional passou a ser um dashboard governado, com as visões de status por disciplina. E a apresentação executiva passou a incorporar dashboards do Power BI, de modo que os principais indicadores se atualizam automaticamente a partir do dataset, reduzindo o tempo gasto na busca, conferência e transcrição manual de números.

A narrativa executiva continua sendo ajustada manualmente, pois depende do contexto e da interpretação do período. Para apoiar essa etapa, o texto é mantido em uma lista do SharePoint conectada ao dataset. Assim, o dashboard apresenta os indicadores atualizados junto com a narrativa correspondente, mantendo a flexibilidade necessária para a comunicação executiva sem perder a automatização dos dados.

Esse fluxo combina:

- dashboards do Power BI incorporados aos slides;
- atualização automática dos indicadores a partir dos datasets;
- redução da consolidação manual de percentuais e números;
- lista do SharePoint como fonte do texto executivo;
- separação entre dados automatizados e interpretação gerencial;
- maior consistência entre o dashboard e a apresentação utilizada com a diretoria.

![Fluxograma do Processo](assets/improvements/04_Paineis_Status_Report.png)

## Modelo de dados

O modelo foi organizado em entidades analíticas genéricas, como:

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

Cada tabela ou entidade foi documentada com:

- finalidade de negócio;
- granularidade;
- chave primária;
- principais chaves estrangeiras;
- frequência de atualização;
- responsável pelo dado;
- regras de qualidade;
- aplicação de segurança;
- limitações conhecidas.

## Impacto operacional

Os ganhos abaixo foram medidos no ambiente do projeto, somando quatro iniciativas.

| Iniciativa | Ganho anual |
| --- | --- |
| Consolidação do relatório de status de governança | 312 h |
| Consolidação das campanhas de phishing | 47 h |
| Acompanhamento de exceções de política | 40 h |
| Consumo do modelo apenas na web | 21 h |
| **Total** | **420 h** |

Os valores representam horas de trabalho operacional devolvidas ao time. Não constituem métrica financeira nem ganho auditado.

## Tecnologias e ferramentas

- Power Query;
- Power Automate;
- Microsoft Power BI;
- DAX;
- SharePoint;
- OneDrive;
- modelos semânticos;
- esquema estrela;
- Row-Level Security (RLS);
- automações de atualização;
- fontes tabulares e listas estruturadas.

## Escopo do repositório

Este repositório é documental. Ele contém descrição de arquitetura, decisões técnicas e registros visuais.

Não estão incluídos código-fonte executável, arquivos `.pbix`, definições de conexão, credenciais, datasets, extrações ou qualquer dado operacional. O ambiente é proprietário e não é distribuído.

## Limitações

- A implementação roda integralmente em ferramentas low-code, sem pipeline versionado em código.
- Não há camada de armazenamento dedicada com histórico, particionamento ou versionamento de dados.
- A operação é manual: não há CI/CD, testes automatizados nem observabilidade instrumentada.
- O ambiente é proprietário/institucional, o que impede demonstração pública da solução em execução.

## Próximos passos

- adotar um banco de dados próprio para a camada analítica;
- versionar a camada de transformação em código, com testes declarativos e integração contínua;
- criar uma camada de armazenamento dedicada, com histórico e particionamento;
- instrumentar observabilidade para monitorar execuções, falhas e volumes.

## Dados, privacidade e segurança

Nenhum dado corporativo real é publicado neste repositório. As informações são fictícias, sintéticas, generalizadas ou recriadas para fins de portfólio.

As imagens foram censuradas ou reconstruídas para evitar a exposição de dados pessoais, nomes de colaboradores, identificadores reais, URLs internas, credenciais, nomes de ambientes corporativos, regras proprietárias e informações organizacionais confidenciais.

Nenhum prestador de serviço de auditoria, cliente, fornecedor ou instituição é identificado. Referências a terceiros foram substituídas por rótulos genéricos, e os volumes quantitativos do ambiente de origem foram generalizados de forma intencional.

## Estrutura de diretórios

```text
.
├── README.md
├── README.pt-BR.md
├── .gitignore
└── assets/
    ├── architecture/
    │   ├── 01_Modelo_Semantico_1.png      # Modelo inicial
    │   ├── 01_Modelo_Semantico_2.png      # Modelo reorganizado
    │   ├── 01_Modelo_Semantico_3.png      # Modelo final
    │   ├── 01_Modelo_Semantico_4.png      # Modelo agrupado por propósito
    │   ├── 02_Integracao_ServiceNow.png   # Integração com a plataforma de GRC
    │   ├── 03_Fluxograma.png              # Fluxograma completo da arquitetura
    │   └── 03_Fluxograma_Zoom_1.png       # Detalhe das camadas iniciais
    └── improvements/
        ├── 01_Ambiente_DEV_PROD.png       # Parâmetro de ambiente
        ├── 02_Automacoes_1.png            # Fluxo de automação
        ├── 03_Automacoes_2_Monitoramento.png  # Painéis de qualidade
        └── 04_Paineis_Status_Report.png   # Painéis de status
```

## Autor

Bruno P. Brito

Profissional generalista de Dados, com foco em engenharia analítica, governança de dados, Power BI, modelagem semântica, qualidade de dados e soluções de apoio à decisão.
