# Deploy de Teste no Railway

Este roteiro e para testar a branch `codex-mirandas-erp` sem alterar diretamente a instancia principal.

## Antes do Deploy

- Confirmar que o ambiente principal tem backup recente.
- Confirmar que o Railway esta usando as variaveis de `setup-railway-separated/.env`.
- Confirmar que o arquivo `.env` nao sera enviado para o Git.
- Preferir criar um ambiente Railway separado apontando para `codex-mirandas-erp`.

## Variaveis Esperadas

Obrigatorias:

- `RFP_DOMAIN_NAME`
- `RFP_SITE_ADMIN_PASSWORD`
- `FRAPPE_DB_PASSWORD`

MirandasERP:

- `MIRANDASERP_PRODUCT_NAME`
- `MIRANDASERP_DEFAULT_LANGUAGE`
- `MIRANDASERP_DEFAULT_TIMEZONE`
- `MIRANDASERP_DEFAULT_CURRENCY`
- `MIRANDASERP_CUSTOM_APP`
- `MIRANDASERP_INSTALL_CUSTOM_APP`
- `MIRANDASERP_RUN_MIGRATIONS`
- `MIRANDASERP_LOGO_URL`
- `MIRANDASERP_ICON_URL`

## Logs Esperados

Durante o startup, procurar por:

```text
-> Applying MirandasERP configuration
-> Applying MirandasERP defaults
-> Install app mirandas_erp
-> Run site migrations
-> Apply MirandasERP defaults
-> Clearing cache
-> Starting nginx
-> Starting supervisor
```

Se o app ja estiver instalado, o log esperado muda para:

```text
-> App mirandas_erp already installed
```

## Verificacoes Pos-Deploy

- Acessar o dominio configurado em `RFP_DOMAIN_NAME`.
- Confirmar que a aplicacao abre sem erro 500.
- Confirmar login com o usuario `Administrator`.
- Confirmar idioma em portugues do Brasil.
- Confirmar logo ou nome MirandasERP na interface.
- Confirmar favicon/icone no navegador, quando o browser atualizar cache.
- Confirmar que os assets respondem:
  - `/assets/mirandas_erp/images/erp_mirandas_logo.png`
  - `/assets/mirandas_erp/images/erp_mirandas_icone.png`

## Rollback

Se o deploy falhar:

- Voltar o ambiente Railway para a branch/commit anterior.
- Se necessario, definir `MIRANDASERP_INSTALL_CUSTOM_APP=0` para impedir instalacao automatica do app.
- Se necessario, definir `MIRANDASERP_RUN_MIGRATIONS=0` para impedir migracoes automaticas.
- Preservar o volume de sites para evitar recriacao do site.
