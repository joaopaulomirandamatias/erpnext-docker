# Planejamento MirandasERP

## Objetivo

Transformar a instalacao atual de ERPNext/Frappe, ja publicada no Railway, em um produto chamado MirandasERP, com interface e operacao em portugues do Brasil, mantendo uma base tecnica preparada para evoluir posteriormente para SaaS.

## Principios

- Nao alterar diretamente o core do ERPNext/Frappe quando houver alternativa por configuracao, app customizado ou camada de deploy.
- Manter o sistema atualizavel, com customizacoes isoladas em um app proprio.
- Fazer mudancas primeiro em ambiente separado ou branch dedicada antes de afetar a instancia atual do Railway.
- Priorizar um MVP funcional antes de automatizar SaaS.
- Registrar variaveis, segredos, comandos e decisoes tecnicas no repositorio, sem expor senhas reais.

## Estado Atual

- Repositorio base: `erpnext-docker`.
- Deploy atual: Railway, usando a pasta `setup-railway-separated`.
- Sistema base: ERPNext/Frappe versao 16.
- Infraestrutura atual: container unico no Railway com MariaDB, Redis, Nginx, Supervisor e Frappe coordenados por scripts/templates.
- Ponto de atencao: Railway tem limitacoes para multi-servico, volumes compartilhados e operacao SaaS madura. Serve bem para MVP e validacao, mas deve ser reavaliado antes de escalar comercialmente.

## Fase 0 - Protecao Antes de Mudar

Status: iniciada em 2026-05-04.

Checklist:

- Confirmar qual repositorio, branch e pasta o Railway usa para deploy.
- Criar branch dedicada: `codex-mirandas-erp`.
- Criar ambiente Railway separado para teste, sem alterar a instancia atual.
- Confirmar backups da instancia atual.
- Documentar variaveis Railway existentes.
- Remover senhas reais de arquivos versionados, se houver.

Notas iniciais:

- A branch de trabalho foi criada como `codex-mirandas-erp`.
- O nome `codex/mirandas-erp` foi evitado porque o Git local recusou a criacao de refs com barra neste checkout.
- O deploy Railway usa os arquivos em `setup-railway-separated`.
- Os scripts Railway exigem variaveis obrigatorias documentadas em `docs/RAILWAY_VARIAVEIS.md`.
- Um arquivo modelo de variaveis foi criado em `setup-railway-separated/.env.example`.
- O roteiro de teste de deploy foi criado em `docs/RAILWAY_DEPLOY_TESTE.md`.

Criterio de aceite:

- Existe um ambiente de teste no Railway usando a branch nova.
- E possivel fazer rollback para a versao atual.

## Fase 1 - Identidade MirandasERP

Objetivo:

Aplicar identidade inicial do produto sem mexer no core do ERPNext.

Tarefas:

- Definir nome publico: `MirandasERP`.
- Definir dominio/subdominio inicial.
- Definir logo, favicon e cores basicas.
- Alterar textos de README e documentacao do projeto.
- Ajustar variaveis e scripts para usar nomes coerentes com MirandasERP.
- Verificar pontos de branding no Frappe:
  - pagina de login;
  - nome da aplicacao;
  - e-mails de sistema;
  - cabecalho/navbar;
  - tema visual;
  - pagina inicial, se aplicavel.

Criterio de aceite:

- Usuario acessa o sistema e ve MirandasERP como identidade principal.
- Nao ha referencias visiveis desnecessarias ao template original.

## Fase 2 - Portugues do Brasil

Objetivo:

Entregar experiencia de uso em portugues, adequada ao publico brasileiro.

Tarefas:

- Definir idioma padrao do site como `pt-BR`.
- Confirmar timezone padrao: `America/Sao_Paulo`.
- Confirmar moeda padrao: `BRL`.
- Revisar traducoes principais de:
  - login;
  - menus;
  - vendas;
  - compras;
  - estoque;
  - financeiro;
  - CRM;
  - usuarios e permissoes;
  - relatorios essenciais.
- Validar formatos de data, numero, moeda e telefone.
- Mapear termos que precisam ser padronizados para o negocio.

Criterio de aceite:

- Um usuario brasileiro consegue operar os fluxos principais sem encontrar telas criticas em ingles.

## Fase 3 - App Customizado `mirandas_erp`

Status: iniciada em 2026-05-04.

Objetivo:

Criar uma camada propria para customizacoes, instalavel junto com ERPNext.

Tarefas:

- Criar app Frappe `mirandas_erp`.
- Instalar o app durante o build/deploy.
- Guardar nele:
  - hooks;
  - fixtures;
  - custom fields;
  - permissoes;
  - relatorios;
  - paginas;
  - tema/branding;
  - patches de configuracao;
  - integracoes futuras.
- Ajustar Dockerfile Railway para incluir o app.
- Criar rotina de instalacao ou migracao do app.

Notas iniciais:

- O app minimo `mirandas_erp` foi criado em `setup-railway-separated/apps/mirandas_erp`.
- O Dockerfile Railway copia e instala o app no ambiente Python do bench.
- O script `railway-configure.sh` instala o app no site se `MIRANDASERP_INSTALL_CUSTOM_APP=1`.
- Logo e icone foram incorporados como assets do app em `mirandas_erp/public/images`.
- A configuracao de idioma, moeda, timezone, logo e favicon foi centralizada em `mirandas_erp.configure.apply_defaults`.

Criterio de aceite:

- Customizacoes principais ficam fora do core do ERPNext.
- O app `mirandas_erp` pode ser versionado, instalado e atualizado.

## Fase 4 - MVP Operacional

Objetivo:

Deixar uma primeira versao comercialmente testavel.

Escopo sugerido:

- Cadastro de empresa.
- Usuarios e perfis de permissao.
- Cliente, fornecedor e item.
- Vendas basicas.
- Compras basicas.
- Estoque basico.
- Financeiro basico.
- Relatorios essenciais.
- Backup e restore testados.

Criterio de aceite:

- Um cliente piloto consegue usar o sistema em um fluxo real controlado.

## Fase 5 - Preparacao SaaS

Objetivo:

Preparar o produto para varios clientes sem misturar dados.

Decisoes necessarias:

- Modelo multi-tenant:
  - um site Frappe por cliente;
  - banco separado por cliente;
  - subdominio por cliente.
- Processo de provisionamento:
  - criar novo site;
  - instalar ERPNext;
  - instalar `mirandas_erp`;
  - aplicar configuracoes padrao;
  - criar usuario administrador do cliente.
- Estrutura de planos:
  - limites de usuarios;
  - limites de armazenamento;
  - modulos habilitados;
  - suporte;
  - backup.
- Cobranca:
  - manual no MVP;
  - automatizada posteriormente.
- Operacao:
  - backups;
  - restore;
  - logs;
  - monitoramento;
  - atualizacoes;
  - migracoes;
  - suporte.

Criterio de aceite:

- E possivel criar um novo cliente de forma repetivel e documentada.
- Dados de clientes ficam isolados.

## Fase 6 - Escala e Producao Madura

Objetivo:

Reavaliar a infraestrutura antes de vender em maior escala.

Pontos a decidir:

- Continuar no Railway ou migrar para VPS/cloud propria.
- Separar servicos:
  - web;
  - workers;
  - scheduler;
  - Redis cache;
  - Redis queue;
  - banco de dados;
  - Nginx/reverse proxy.
- Automatizar TLS/dominos.
- Criar rotina de backup externo.
- Criar monitoramento e alertas.
- Definir processo de deploy com rollback.

Criterio de aceite:

- Ambiente suporta clientes reais com backup, observabilidade, atualizacao e recuperacao documentadas.

## Primeiras Acoes Recomendadas

1. Criar branch `codex-mirandas-erp`. Status: feito.
2. Revisar `setup-railway-separated/Dockerfile`. Status: feito inicialmente.
3. Revisar scripts. Status: iniciado.
   - `setup-railway-separated/script/railway-setup.sh`;
   - `setup-railway-separated/script/railway-entrypoint.sh`;
   - `setup-railway-separated/script/railway-cmd.sh`.
4. Mapear variaveis de ambiente atuais do Railway. Status: documentacao base criada.
5. Criar ambiente Railway de teste apontando para a branch nova.
6. Iniciar ajustes de nome, idioma e timezone. Status: iniciado com `railway-configure.sh`.
7. Planejar criacao do app `mirandas_erp`.

## Riscos

- Alterar a branch usada pelo Railway pode derrubar ou modificar a instancia atual.
- Customizar core do ERPNext dificulta atualizacoes futuras.
- Railway pode limitar a evolucao SaaS se houver necessidade de muitos tenants, volumes ou servicos separados.
- Senhas em `.env` versionado representam risco de seguranca.
- Sem backup testado, qualquer mudanca de deploy ou migracao pode causar perda de dados.

## Decisoes Pendentes

- Nome final do dominio.
- Se o primeiro ambiente MirandasERP sera teste ou ja substituira a instancia atual.
- Estrategia de logo e identidade visual.
- Quais modulos ERPNext ficarao ativos no MVP.
- Se o app `mirandas_erp` ficara neste repositorio ou em repositorio separado.
- Modelo de hospedagem definitivo para SaaS.
