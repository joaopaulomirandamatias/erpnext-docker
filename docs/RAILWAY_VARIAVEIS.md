# Variaveis Railway - MirandasERP

Este documento lista as variaveis usadas pelo deploy Railway em `setup-railway-separated`.

Nao coloque senhas reais neste arquivo.

Use `setup-railway-separated/.env.example` como modelo para preencher as variaveis no painel do Railway.

## Variaveis Obrigatorias

| Variavel | Exemplo | Uso |
| --- | --- | --- |
| `RFP_DOMAIN_NAME` | `erp.seudominio.com.br` | Nome do site Frappe e host usado pelo Nginx. |
| `RFP_SITE_ADMIN_PASSWORD` | `trocar-no-railway` | Senha inicial do usuario `Administrator` quando o site e criado. |
| `FRAPPE_DB_PASSWORD` | `trocar-no-railway` | Senha root do banco usada pelo `bench new-site`. |

## Variaveis Recomendadas Para MirandasERP

| Variavel | Exemplo | Uso |
| --- | --- | --- |
| `MIRANDASERP_PRODUCT_NAME` | `MirandasERP` | Nome publico do produto para scripts e futuras customizacoes. |
| `MIRANDASERP_DEFAULT_LANGUAGE` | `pt-BR` | Idioma padrao desejado. |
| `MIRANDASERP_DEFAULT_TIMEZONE` | `America/Sao_Paulo` | Timezone padrao desejado. |
| `MIRANDASERP_DEFAULT_CURRENCY` | `BRL` | Moeda padrao desejada. |
| `MIRANDASERP_CUSTOM_APP` | `mirandas_erp` | App customizado instalado no site. |
| `MIRANDASERP_INSTALL_CUSTOM_APP` | `1` | Define se o startup deve instalar o app customizado. |
| `MIRANDASERP_RUN_MIGRATIONS` | `1` | Define se o startup deve rodar migracoes do site. |
| `MIRANDASERP_LOGO_URL` | `/assets/mirandas_erp/images/erp_mirandas_logo.png` | Logo usada nas configuracoes de branding. |
| `MIRANDASERP_ICON_URL` | `/assets/mirandas_erp/images/erp_mirandas_icone.png` | Icone/favico usado nas configuracoes de branding. |

Status de uso:

- `MIRANDASERP_PRODUCT_NAME`: usado no log de setup.
- `MIRANDASERP_DEFAULT_LANGUAGE`: aplicado em `System Settings.language`.
- `MIRANDASERP_DEFAULT_TIMEZONE`: aplicado em `System Settings.time_zone`.
- `MIRANDASERP_DEFAULT_CURRENCY`: aplicado como default `currency`.
- `MIRANDASERP_CUSTOM_APP`: instalado automaticamente se ainda nao estiver instalado no site.
- `MIRANDASERP_INSTALL_CUSTOM_APP`: use `0` para desativar instalacao automatica do app.
- `MIRANDASERP_RUN_MIGRATIONS`: use `0` para desativar `bench migrate` no startup.
- `MIRANDASERP_LOGO_URL`: aplicado em campos de logo quando disponiveis.
- `MIRANDASERP_ICON_URL`: aplicado em campos de favicon quando disponiveis.

Essas configuracoes sao aplicadas pelo script `railway-configure.sh` durante o startup. Isso permite configurar sites novos e tambem sites ja existentes, sem recriar banco de dados.

A maior parte da configuracao e aplicada por `mirandas_erp.configure.apply_defaults`, executado via `bench --site ... execute`. O script shell fica responsavel por instalar o app, rodar migracoes quando habilitado e chamar essa funcao.

## Checklist No Painel Railway

- Confirmar se o servico esta apontando para a branch `main` ou outra branch.
- Criar um ambiente separado para testar a branch `codex-mirandas-erp`.
- Confirmar se existe volume persistente para `/home/frappe/frappe-bench/sites`.
- Confirmar estrategia de backup do volume.
- Conferir se `RFP_DOMAIN_NAME` corresponde ao dominio publico usado para acesso.
- Conferir se a senha de administrador nao esta versionada em nenhum arquivo.
- Conferir se `FRAPPE_DB_PASSWORD` e igual a senha configurada no banco do ambiente.

## Riscos

- Se `RFP_DOMAIN_NAME` mudar depois do site criado, o script atual nao renomeia automaticamente o site existente.
- Se o volume de sites for apagado, o container pode recriar o site do zero.
- Se `RFP_SITE_ADMIN_PASSWORD` estiver exposto em logs ou arquivos versionados, deve ser trocado.
- Se o Railway estiver conectado a `main`, qualquer push nessa branch pode redeployar a instancia atual.
