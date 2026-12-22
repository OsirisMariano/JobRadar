# Decisões Técnicas — JobRadar

**Versão:** 1.0  
**Status:** Em elaboração  
**Projeto:** JobRadar

## 1. Objetivo

Este documento registra as decisões técnicas adotadas durante o desenvolvimento do JobRadar, incluindo tecnologias, justificativas, alternativas e questões ainda pendentes.

O objetivo é manter a consistência técnica do projeto, documentar os motivos das escolhas realizadas e facilitar a manutenção e evolução do sistema.

## 2. Stack tecnológica

| Tecnologia | Finalidade | Situação |
|---|---|---|
| Ruby | Linguagem de programação (3.4.13) | Definida |
| Ruby on Rails | Framework principal (8.1.4.1) | Definida |
| SQLite | Banco de dados | Definida |
| Rails Views | Construção das interfaces | Definida |
| Hotwire | Interatividade da interface | Definida |
| Tailwind CSS | Estilização | Definida |
| Nokogiri | Interpretação de HTML | Prevista |
| Net::HTTP | Comunicação HTTP | Aprovada |
| Minitest | Testes automatizados | Definida |
| Git | Controle de versão | Definida |
| GitHub | Hospedagem do repositório | Definida |
| Docker | Containerização da aplicação | Aprovada |
| Docker Compose | Gerenciamento do ambiente | Aprovada |

## 3. Decisões técnicas aprovadas

### 3.1. Framework principal: Ruby on Rails

**Decisão:** utilizar Ruby on Rails como framework principal.

**Justificativa:**
- Integra diferentes recursos necessários para a aplicação.
- Permite desenvolver funcionalidades de forma incremental.
- Facilita a organização do código.
- Oferece suporte a testes automatizados e integração com banco de dados.

### 3.2. Banco de dados: SQLite

**Decisão:** utilizar SQLite no MVP.

**Justificativa:**
- Configuração simples.
- Não exige um servidor de banco de dados separado.
- Adequado para o escopo inicial do projeto.
- Integração nativa com Rails.

Uma eventual migração para outro banco poderá ser avaliada conforme a evolução do sistema.

### 3.3. Arquitetura: Monólito Modular

**Decisão:** utilizar uma única aplicação Rails organizada em módulos com responsabilidades bem definidas.

**Justificativa:**
- Reduz a complexidade inicial.
- Facilita manutenção e desenvolvimento.
- Evita a necessidade de infraestrutura distribuída no MVP.
- Permite expansão futura.

### 3.4. Comunicação HTTP: Net::HTTP

**Decisão:** utilizar Net::HTTP inicialmente para realizar requisições HTTP às fontes externas.

**Justificativa:**
- Faz parte da biblioteca padrão do Ruby.
- Evita adicionar uma dependência externa neste momento.
- Atende às necessidades iniciais de comunicação HTTP.
- Permite manter a integração isolada no módulo Fontes.

**Alternativa considerada:** Faraday.

Faraday poderá ser avaliado futuramente caso a comunicação com serviços externos exija recursos adicionais ou uma estrutura mais sofisticada.

### 3.5. Interface: Rails Views + Hotwire

**Decisão:** construir a interface dentro da própria aplicação Rails.

**Justificativa:**
- Evita manter um frontend separado.
- Simplifica a comunicação entre interface e backend.
- Atende às necessidades do painel do MVP.

### 3.6. Estilização: Tailwind CSS

**Decisão:** utilizar Tailwind CSS para estilização das interfaces.

**Justificativa:**
- Facilita a criação de interfaces consistentes.
- Permite desenvolver componentes visuais reutilizáveis.
- Integra-se ao ecossistema Rails.

### 3.7. Testes: Minitest

**Decisão:** utilizar Minitest para testes automatizados.

**Justificativa:**
- Integra-se ao Rails.
- Permite validar regras de negócio.
- Ajuda a identificar regressões durante a evolução do projeto.

### 3.8. Containerização: Docker

**Decisão:** utilizar Docker para criar um ambiente isolado para a aplicação JobRadar.

**Justificativa:**
- Isola a aplicação e suas dependências do sistema operacional hospedeiro.
- Facilita a reprodução do ambiente em outras máquinas.
- Reduz diferenças entre ambientes de desenvolvimento.
- Facilita o transporte e a execução do projeto.
- Evita a necessidade de instalar Ruby e Rails diretamente na máquina principal.

### 3.9. Orquestração: Docker Compose

**Decisão:** utilizar Docker Compose para configurar e executar o ambiente do JobRadar.

**Justificativa:**
- Centraliza a configuração dos containers.
- Simplifica a inicialização e a interrupção da aplicação.
- Permite reproduzir o ambiente com comandos padronizados.
- Facilita a inclusão de novos serviços futuramente.

**Estratégia inicial:** a aplicação Rails será executada em um container, enquanto o SQLite permanecerá como arquivo persistente em um volume.

Não será necessário criar um container exclusivo para o SQLite.

### 3.10. Ambiente de desenvolvimento: Docker e Docker Compose

**Decisão:** utilizar containers Docker como ambiente principal para desenvolvimento e testes do JobRadar.

**Justificativa:**
- Evitar a instalação direta de Ruby e Rails na máquina principal.
- Manter versões e dependências controladas pelo projeto.
- Padronizar a execução de comandos de desenvolvimento.
- Permitir executar testes automatizados em um ambiente reproduzível.
- Facilitar a configuração do projeto em outras máquinas.

**Estratégia de utilização:**

Todas as operações relacionadas ao ambiente Ruby on Rails deverão ocorrer dentro dos containers, incluindo:

- Execução de comandos Rails.
- Instalação e gerenciamento de gems.
- Execução de tarefas Rake.
- Execução dos testes automatizados com Minitest.
- Inicialização e manutenção do ambiente de desenvolvimento.

O código-fonte permanecerá no diretório local do projeto, compartilhado com o container por meio de um volume.

O ambiente deverá permitir executar a aplicação e os testes sem instalar Ruby ou Rails diretamente no sistema operacional hospedeiro.

**Observação:** Docker Engine e Docker Compose precisarão estar instalados na máquina hospedeira.

### 3.11. Persistência de dados em containers

**Decisão:** manter os dados do SQLite em armazenamento persistente, separado da camada descartável do container.

**Justificativa:**
- Evitar perda de dados quando o container for recriado.
- Preservar o banco de dados entre execuções.
- Facilitar backups e transporte do ambiente.
- Separar os dados persistentes dos arquivos temporários do container.

### 3.12. Versões do ambiente Ruby on Rails

**Decisão:** utilizar Ruby 3.4.13 e Ruby on Rails 8.1.4.1.

**Justificativa:**
- Estabelecer versões fixas para o ambiente de desenvolvimento.
- Garantir maior previsibilidade na instalação das dependências.
- Facilitar a reprodução do ambiente por meio do Docker.
- Evitar diferenças de comportamento entre máquinas.

As versões deverão ser declaradas explicitamente na configuração Docker do projeto.

### 3.13. Controle de versão e fluxo de desenvolvimento

**Decisão:** utilizar Git e GitHub com um fluxo de trabalho baseado no Git Flow simplificado.

**Objetivos:**
- Manter o histórico de desenvolvimento organizado.
- Isolar funcionalidades em desenvolvimento.
- Preservar versões estáveis da aplicação.
- Facilitar a revisão e validação das alterações.

**Estrutura de branches:**

| Branch | Responsabilidade |
|---|---|
| `main` | Manter somente código estável e validado. |
| `develop` | Integrar funcionalidades em desenvolvimento. |
| `feature/nome` | Desenvolver novas funcionalidades. |
| `fix/nome` | Corrigir problemas comuns. |
| `hotfix/nome` | Corrigir problemas urgentes na versão estável. |

**Regras de utilização:**

- Não desenvolver funcionalidades diretamente na `main`.
- Criar uma branch específica para cada atividade.
- Utilizar nomes de branches em inglês, curtos e descritivos.
- Integrar funcionalidades em `develop` somente após validação.
- Integrar `develop` em `main` somente quando houver uma versão estável.
- Preservar o histórico de commits existente.
- Não criar, excluir ou mesclar branches sem explicar o objetivo e obter autorização.

**Padrão de commits:**

Utilizar Conventional Commits para padronizar as mensagens.

| Tipo | Finalidade |
|---|---|
| `feat` | Nova funcionalidade. |
| `fix` | Correção de problema. |
| `docs` | Alteração na documentação. |
| `test` | Criação ou alteração de testes. |
| `refactor` | Reorganização de código sem alterar comportamento. |
| `chore` | Manutenção e tarefas gerais. |
| `style` | Alterações de formatação sem mudança de comportamento. |

Exemplos:

- `feat: adiciona modelo de fontes`
- `fix: corrige duplicidade de vagas`
- `docs: atualiza documentação do projeto`
- `test: adiciona testes para fontes`

**Processo de validação e commit:**

Antes de realizar um commit, deverão ser observadas as seguintes etapas:

1. Concluir uma unidade lógica de trabalho.
2. Executar os testes pertinentes às alterações.
3. Revisar os arquivos modificados e verificar possíveis problemas.
4. Conferir se não existem credenciais, senhas, tokens ou arquivos indevidos.
5. Registrar as alterações com uma mensagem Conventional Commits adequada.

Os commits deverão ser pequenos e representar mudanças coerentes e verificáveis.

**Processo de integração por Pull Request:**

A integração de funcionalidades desenvolvidas nas branches `feature/*` em `develop` deverá ocorrer por meio de Pull Requests no GitHub.

O processo deverá seguir as seguintes etapas:

1. Desenvolver a funcionalidade em uma branch específica.
2. Executar os testes e validar as alterações localmente.
3. Criar um commit com uma mensagem Conventional Commits adequada.
4. Solicitar autorização expressa antes de publicar a branch no GitHub.
5. Abrir um Pull Request direcionado à branch `develop`.
6. Revisar o código, os resultados dos testes e as verificações automatizadas.
7. Realizar o merge somente após a aprovação e a validação das verificações necessárias.

A integração de `develop` em `main` deverá ocorrer somente quando houver uma versão estável e validada do projeto.

**Publicação no GitHub:**

- A publicação de alterações remotas (`git push`) deverá ocorrer somente mediante autorização expressa do responsável pelo projeto.
- As integrações entre branches deverão respeitar as regras de validação e autorização estabelecidas.

## 4. Tecnologias previstas

### 4.1. Nokogiri

**Finalidade:** interpretar e extrair informações de documentos HTML ou XML.

**Situação:** prevista para utilização na integração com fontes que disponibilizem conteúdo HTML acessível por meios autorizados.

### 4.2. Agendamento de coletas

**Finalidade:** executar automaticamente as consultas diárias de vagas.

**Situação:** estratégia técnica ainda pendente de definição.

## 5. Regras técnicas

- Desenvolver o sistema incrementalmente.
- Manter responsabilidades separadas entre os módulos.
- Evitar dependências desnecessárias.
- Utilizar testes automatizados para validar regras importantes.
- Preservar os registros existentes em caso de falha na coleta.
- Não sobrescrever o acompanhamento do usuário ao atualizar uma vaga.
- Respeitar os mecanismos de acesso autorizados das fontes externas.
- Não contornar autenticação, CAPTCHA ou mecanismos de proteção.
- Manter os dados persistentes fora da camada descartável dos containers.
- Documentar a configuração do ambiente Docker e Docker Compose.
- Executar comandos Ruby, Rails e testes dentro dos containers.

## 6. Decisões pendentes

As seguintes questões precisam ser investigadas antes ou durante a implementação:

- Qual mecanismo autorizado será utilizado para consultar as vagas da Sólides?
- Quais dados estarão efetivamente disponíveis na fonte?
- Existem limitações de autenticação ou condições específicas de uso?
- Qual estratégia será utilizada para executar as coletas diárias?
- Quais cidades serão consideradas parte da região de Campinas?
- Qual estratégia de implantação em produção será utilizada?
- Quais configurações específicas serão necessárias para os ambientes de desenvolvimento, teste e produção?
- Como será realizada a estratégia de backup do banco SQLite?

## 7. Histórico de decisões

| Decisão | Resultado |
|---|---|
| Framework principal | Ruby on Rails |
| Banco de dados do MVP | SQLite |
| Arquitetura | Monólito Modular |
| Comunicação HTTP inicial | Net::HTTP |
| Interface | Rails Views + Hotwire |
| Estilização | Tailwind CSS |
| Testes | Minitest |
| Containerização | Docker |
| Gerenciamento de containers | Docker Compose |
| Ambiente de desenvolvimento | Docker |
| Persistência de dados | Volume persistente |

---

**Fim do documento — Decisões Técnicas v1.0**
