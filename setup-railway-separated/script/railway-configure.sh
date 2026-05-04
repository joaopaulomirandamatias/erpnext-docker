#!/bin/bash
set -e

require_var() {
    if [ -z "${!1}" ]; then
        echo "ERROR: $1 is not set" >&2
        exit 1
    fi
}

run_site_command() {
    local description="$1"
    local command="$2"

    echo "-> ${description}"
    if ! su frappe -c "bench --site \"${RFP_DOMAIN_NAME}\" ${command}"; then
        echo "WARNING: could not apply: ${description}" >&2
    fi
}

run_required_site_command() {
    local description="$1"
    local command="$2"

    echo "-> ${description}"
    su frappe -c "bench --site \"${RFP_DOMAIN_NAME}\" ${command}"
}

require_var RFP_DOMAIN_NAME

MIRANDASERP_PRODUCT_NAME="${MIRANDASERP_PRODUCT_NAME:-MirandasERP}"
MIRANDASERP_DEFAULT_LANGUAGE="${MIRANDASERP_DEFAULT_LANGUAGE:-pt-BR}"
MIRANDASERP_DEFAULT_TIMEZONE="${MIRANDASERP_DEFAULT_TIMEZONE:-America/Sao_Paulo}"
MIRANDASERP_DEFAULT_CURRENCY="${MIRANDASERP_DEFAULT_CURRENCY:-BRL}"
MIRANDASERP_CUSTOM_APP="${MIRANDASERP_CUSTOM_APP:-mirandas_erp}"
MIRANDASERP_INSTALL_CUSTOM_APP="${MIRANDASERP_INSTALL_CUSTOM_APP:-1}"
MIRANDASERP_RUN_MIGRATIONS="${MIRANDASERP_RUN_MIGRATIONS:-1}"
MIRANDASERP_LOGO_URL="${MIRANDASERP_LOGO_URL:-/assets/mirandas_erp/images/erp_mirandas_logo.png}"
MIRANDASERP_ICON_URL="${MIRANDASERP_ICON_URL:-/assets/mirandas_erp/images/erp_mirandas_icone.png}"
export MIRANDASERP_PRODUCT_NAME
export MIRANDASERP_DEFAULT_LANGUAGE
export MIRANDASERP_DEFAULT_TIMEZONE
export MIRANDASERP_DEFAULT_CURRENCY
export MIRANDASERP_LOGO_URL
export MIRANDASERP_ICON_URL
SITE_CONFIG="/home/frappe/frappe-bench/sites/${RFP_DOMAIN_NAME}/site_config.json"

if [ ! -f "$SITE_CONFIG" ]; then
    echo "-> Site ${RFP_DOMAIN_NAME} does not exist yet, skipping MirandasERP configuration"
    exit 0
fi

echo "-> Applying ${MIRANDASERP_PRODUCT_NAME} defaults"
if [ "$MIRANDASERP_INSTALL_CUSTOM_APP" = "1" ]; then
    if su frappe -c "bench --site \"${RFP_DOMAIN_NAME}\" list-apps" | grep -Eq "^${MIRANDASERP_CUSTOM_APP}([[:space:]]|$)"; then
        echo "-> App ${MIRANDASERP_CUSTOM_APP} already installed"
    else
        run_required_site_command "Install app ${MIRANDASERP_CUSTOM_APP}" "install-app \"${MIRANDASERP_CUSTOM_APP}\""
    fi
else
    echo "-> Custom app installation disabled"
fi

if [ "$MIRANDASERP_RUN_MIGRATIONS" = "1" ]; then
    run_required_site_command "Run site migrations" "migrate"
else
    echo "-> Site migrations disabled"
fi

run_site_command "Set host name" "set-config host_name \"https://${RFP_DOMAIN_NAME}\""
run_required_site_command "Apply MirandasERP defaults" "execute mirandas_erp.configure.apply_defaults"
