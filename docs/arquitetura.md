# Arquitetura Técnica — JobRadar

**Versão:** 1.0  
**Status:** Aprovada conceitualmente  
**Arquitetura:** Monólito Modular  
**Backend:** Ruby on Rails  
**Banco de dados:** SQLite

---

## 1. Visão arquitetural

O JobRadar utilizará uma arquitetura Monólito Modular, com uma única aplicação Ruby on Rails organizada em módulos com responsabilidades bem definidas.

A proposta é manter a simplicidade do MVP, facilitar a manutenção e permitir futuras expansões.

## 2. Módulos principais

### 2.1 Vagas

Responsável pelo cadastro, armazenamento, consulta, atualização e gerenciamento das oportunidades.

### 2.2 Coletas

Responsável por coordenar as execuções de busca, tanto manuais quanto automáticas.

As duas modalidades deverão utilizar o mesmo processo central de coleta.

### 2.3 Fontes

Responsável pela comunicação com os portais de emprego.

A primeira integração será com a Sólides. A arquitetura deverá permitir a inclusão de novas fontes futuramente.

### 2.4 Histórico

Responsável pelo registro das execuções de coleta, resultados, quantidades e erros.

### 2.5 Painel

Responsável pela interface de interação com o usuário, indicadores, filtros e acompanhamento das oportunidades.

## 3. Fluxo de dados

O sistema terá dois pontos de entrada para iniciar uma coleta:

- Ação manual pelo painel.
- Agendamento automático diário.

Ambos utilizarão o mesmo serviço central de coleta.

### Fluxo de processamento

1. O usuário ou agendador inicia uma coleta.
2. O módulo Coletas coordena a execução.
3. O módulo Fontes consulta a plataforma Sólides.
4. Os resultados são interpretados.
5. O módulo Vagas identifica oportunidades novas ou existentes.
6. Novas oportunidades são cadastradas.
7. Oportunidades existentes podem ter seus dados atualizados.
8. O acompanhamento pessoal deverá ser preservado.
9. O módulo Histórico registra o resultado.
10. O Painel apresenta as informações atualizadas.

### Tratamento de falhas

Quando uma fonte estiver indisponível:

- A falha deverá ser registrada.
- As oportunidades anteriormente armazenadas deverão ser preservadas.
- O histórico deverá indicar o resultado da execução.
- O painel deverá informar a ocorrência.

## 4. Modelo de dados

O banco SQLite terá quatro tabelas principais.

### 4.1 sources

Armazena as fontes de oportunidades.

Campos:
- id
- name
- website
- active
- created_at
- updated_at

### 4.2 jobs

Armazena as oportunidades encontradas.

Campos:
- id
- source_id
- external_id
- title
- company
- location
- work_mode
- seniority
- contract_type
- salary
- description
- technical_requirements
- benefits
- published_at
- collected_at
- original_url
- created_at
- updated_at

Regra de integridade: a combinação source_id + external_id deverá ser única.

### 4.3 job_trackings

Armazena o acompanhamento pessoal das oportunidades.

Campos:
- id
- job_id
- status
- created_at
- updated_at

Status permitidos:
- new
- interesting
- applied
- interview
- discarded

No MVP, cada vaga poderá possuir no máximo um registro de acompanhamento.

### 4.4 collection_runs

Armazena o histórico das execuções de coleta.

Campos:
- id
- source_id
- status
- started_at
- finished_at
- jobs_found
- jobs_created
- error_message
- created_at
- updated_at

Status permitidos:
- success
- partial
- failed

## 5. Relacionamentos

- Uma fonte pode possuir várias oportunidades.
- Uma fonte pode possuir várias execuções de coleta.
- Uma oportunidade pode possuir um registro de acompanhamento.
- Cada acompanhamento pertence a uma oportunidade.
- Cada execução pertence a uma fonte.

As relações deverão utilizar chaves estrangeiras.

## 6. Regras arquiteturais

1. A integração com fontes externas deverá ficar isolada.
2. A coleta manual e automática utilizará o mesmo serviço central.
3. A identificação de duplicidade utilizará source_id + external_id.
4. Atualizações externas não poderão sobrescrever o status de acompanhamento.
5. Falhas de coleta não poderão apagar oportunidades existentes.
6. Cada execução deverá possuir registro no histórico.
7. Os módulos deverão manter responsabilidades separadas.

## 7. Interface e tecnologias

- Ruby on Rails.
- Rails Views.
- Hotwire (Turbo + Stimulus).
- Tailwind CSS.
- SQLite.
- Nokogiri, quando necessário para extração HTML autorizada.
- Faraday ou Net::HTTP para comunicação HTTP.
- Minitest para testes automatizados.

Não haverá frontend separado no MVP.

## 8. Expansibilidade futura

A arquitetura deverá permitir:

- Inclusão de novas fontes de vagas.
- Cadastro de múltiplos usuários.
- Acompanhamentos independentes por usuário.
- Novas funcionalidades de análise e organização.

A implementação multiusuário não faz parte do MVP.

## 9. Pendências técnicas

Antes da implementação das integrações, deverão ser validados:

- Recursos de acesso autorizados da Sólides.
- Autenticação e condições de uso.
- Campos efetivamente disponibilizados pela fonte.
- Estratégia de agendamento diário.
- Cidades consideradas parte da região de Campinas.

## 10. Decisão arquitetural

O projeto adotará Monólito Modular com Ruby on Rails e SQLite.

A implementação deverá ocorrer incrementalmente, com testes automatizados e documentação das decisões técnicas.

---

**Fim do documento — Arquitetura Técnica v1.0**