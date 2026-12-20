# PRD v1.0 — Plataforma de Monitoramento de Vagas

**Status:** Candidato à aprovação final  
**Produto:** Plataforma de busca e gerenciamento de oportunidades profissionais  
**Primeiro usuário:** Uso pessoal  
**Fonte inicial:** Portal de vagas Sólides  
**Stack:** Ruby on Rails + SQLite

---

## 1. Visão do produto

Desenvolver uma aplicação web capaz de buscar, coletar, organizar e acompanhar oportunidades profissionais em diferentes plataformas de emprego.

O produto começará atendendo à necessidade de encontrar vagas de desenvolvimento de software júnior, mas será construído com uma arquitetura expansível, permitindo futuramente atender outros perfis profissionais.

## 2. Problema

A procura por oportunidades profissionais envolve consultar diversas plataformas, repetir pesquisas, identificar vagas duplicadas e acompanhar manualmente os processos seletivos.

O sistema pretende centralizar essas atividades e automatizar parte do trabalho.

## 3. Objetivos do MVP

- Automatizar a busca de vagas.
- Centralizar oportunidades em um único painel.
- Evitar registros duplicados.
- Permitir filtros e organização das oportunidades.
- Acompanhar candidaturas e processos seletivos.
- Registrar o histórico das coletas.

## 4. Público inicial

O MVP será utilizado inicialmente por uma única pessoa, com foco em oportunidades de:

- Desenvolvimento Web.
- Desenvolvimento Backend.
- Programação de sistemas.
- Ruby on Rails.
- Desenvolvimento de software.

A arquitetura deverá permitir futura expansão para múltiplos usuários e perfis de busca.

## 5. Escopo funcional do MVP

### 5.1 Fonte de vagas

Primeira fonte: Sólides.

A integração deverá consultar oportunidades disponíveis por meios autorizados, respeitando as condições de acesso da plataforma.

A implementação técnica da integração dependerá da validação dos recursos disponíveis, autenticação e condições de uso.

### 5.2 Abrangência geográfica

- Campinas e região: vagas presenciais e híbridas.
- Brasil inteiro: vagas remotas.

### 5.3 Senioridade

- Estágio.
- Júnior.
- Trainee, quando disponível ou identificável na fonte.

### 5.4 Palavras-chave iniciais

1. Desenvolvedor Web Júnior.
2. Desenvolvedor Backend Júnior.
3. Desenvolvedor Ruby on Rails Júnior.
4. Programador Júnior.
5. Desenvolvedor de Software Júnior.
6. Estágio em Desenvolvimento de Software.
7. Trainee em Desenvolvimento de Software.

O sistema deverá considerar variações de nomenclatura.

### 5.5 Frequência de coleta

- Coleta automática diária.
- Coleta manual pelo painel.
- Registro de data, resultado e erros.
- Prevenção de duplicidades.

### 5.6 Gerenciamento de oportunidades

Cada oportunidade terá um dos seguintes status:

- Nova.
- Interessante.
- Candidatura enviada.
- Entrevista.
- Descartada.

O status inicial será Nova.

O usuário poderá alterar o status e filtrar as oportunidades por situação.

### 5.7 Painel principal

O painel deverá apresentar:

- Indicadores resumidos das oportunidades.
- Lista das vagas mais recentes.
- Filtros por cargo, localidade, modalidade e status.
- Botão para executar coleta manual.
- Data e resultado da última coleta.
- Indicação de falhas de coleta.

### 5.8 Dados armazenados

Cada vaga deverá possuir, quando disponibilizados pela fonte:

- Identificador externo.
- Fonte de origem.
- Cargo.
- Empresa.
- Localidade.
- Modalidade.
- Senioridade.
- Tipo de contrato.
- Salário.
- Descrição.
- Requisitos técnicos.
- Benefícios.
- Data de publicação.
- Data da coleta.
- Link original.
- Status de acompanhamento.

A combinação entre fonte e identificador externo deverá ser única.

As atualizações das vagas não deverão apagar o status de acompanhamento definido pelo usuário.

## 6. Stack tecnológica aprovada

| Camada | Tecnologia |
|---|---|
| Linguagem | Ruby |
| Backend | Ruby on Rails |
| Banco de dados | SQLite |
| Interface | Rails Views + Hotwire |
| Estilização | Tailwind CSS |
| Extração HTML | Nokogiri |
| Integrações HTTP | Faraday ou Net::HTTP |
| Testes | Minitest |
| Versionamento | Git + GitHub |

A aplicação será integrada, sem frontend separado.

## 7. Requisitos não funcionais

- Usabilidade: interface simples e intuitiva.
- Desempenho: navegação e consultas rápidas para o volume do MVP.
- Confiabilidade: falhas de coleta não deverão interromper a aplicação.
- Integridade: impedir duplicidades.
- Segurança: proteger configurações e dados locais.
- Manutenibilidade: código organizado e testes automatizados.
- Expansibilidade: permitir novas fontes e usuários.
- Rastreabilidade: registrar execuções e falhas.

## 8. Critérios de aceitação

| ID | Critério |
|---|---|
| CA01 | Consultar vagas na Sólides com os filtros definidos. |
| CA02 | Identificar e armazenar informações das vagas. |
| CA03 | Impedir duplicidade por fonte e identificador externo. |
| CA04 | Exibir oportunidades no painel. |
| CA05 | Filtrar por cargo, localidade, modalidade e status. |
| CA06 | Alterar o status das oportunidades. |
| CA07 | Executar coleta manual pelo painel. |
| CA08 | Executar coleta automática diariamente. |
| CA09 | Registrar histórico de coletas e erros. |
| CA10 | Disponibilizar o link original da oportunidade. |

**Critério adicional de confiabilidade:** quando a fonte estiver indisponível, os registros existentes deverão ser preservados e a falha deverá ser registrada.

## 9. Funcionalidades fora do MVP

- Análise de compatibilidade com inteligência artificial.
- Ranking automático de vagas.
- Notificações avançadas.
- Integração com múltiplas plataformas.
- Cadastro e autenticação de múltiplos usuários.
- Relatórios avançados.
- Gestão completa de currículo e candidaturas.

Essas funcionalidades poderão entrar em versões futuras.

## 10. Premissas e restrições

- O projeto será desenvolvido incrementalmente.
- A primeira versão deverá priorizar simplicidade.
- A coleta respeitará as regras de cada fonte.
- Não serão contornados logins, CAPTCHAs ou mecanismos de proteção.
- As decisões técnicas deverão ser documentadas.
- O desenvolvimento deverá incluir testes automatizados.

## 11. Pontos pendentes de validação técnica

Antes da implementação, deverão ser investigados:

1. Disponibilidade e condições de uso de uma API ou mecanismo autorizado da Sólides.
2. Cidades exatas que serão consideradas parte de Campinas e região.
3. Horário da coleta diária.
4. Estratégia de agendamento da rotina.
5. Campos efetivamente disponibilizados pela fonte.

Esses pontos não invalidam as decisões de produto; são detalhes necessários para transformar os requisitos em implementação.

## 12. Definição de sucesso

O MVP será considerado funcional quando conseguir:

- Consultar oportunidades na Sólides.
- Armazenar os resultados no SQLite.
- Evitar duplicidades.
- Apresentar as oportunidades no painel.
- Permitir gerenciamento dos status.
- Executar coletas manuais e automáticas.
- Registrar histórico e falhas.
- Disponibilizar os links originais das vagas.

---

**Fim do documento — PRD v1.0**