import os

import frappe


DEFAULT_LOGO_URL = "/assets/mirandas_erp/images/erp_mirandas_logo.png"
DEFAULT_ICON_URL = "/assets/mirandas_erp/images/erp_mirandas_icone.png"


def _env(name, default):
    return os.environ.get(name) or default


def _set_single_if_field_exists(doctype, fieldname, value):
    if not value or not frappe.db.exists("DocType", doctype):
        return False

    meta = frappe.get_meta(doctype)
    if not meta.has_field(fieldname):
        return False

    frappe.db.set_single_value(doctype, fieldname, value)
    return True


def apply_defaults():
    product_name = _env("MIRANDASERP_PRODUCT_NAME", "MirandasERP")
    language = _env("MIRANDASERP_DEFAULT_LANGUAGE", "pt-BR")
    timezone = _env("MIRANDASERP_DEFAULT_TIMEZONE", "America/Sao_Paulo")
    currency = _env("MIRANDASERP_DEFAULT_CURRENCY", "BRL")
    logo_url = _env("MIRANDASERP_LOGO_URL", DEFAULT_LOGO_URL)
    icon_url = _env("MIRANDASERP_ICON_URL", DEFAULT_ICON_URL)
    brand_html = _env(
        "MIRANDASERP_BRAND_HTML",
        f'<img src="{logo_url}" alt="{product_name}" style="height: 32px;">',
    )

    frappe.db.set_default("language", language)
    frappe.db.set_default("currency", currency)

    _set_single_if_field_exists("System Settings", "language", language)
    _set_single_if_field_exists("System Settings", "time_zone", timezone)
    _set_single_if_field_exists("Website Settings", "app_name", product_name)
    _set_single_if_field_exists("Website Settings", "brand_html", brand_html)
    _set_single_if_field_exists("Website Settings", "favicon", icon_url)
    _set_single_if_field_exists("Website Settings", "splash_image", logo_url)
    _set_single_if_field_exists("Navbar Settings", "app_logo", logo_url)

    frappe.db.commit()
    frappe.clear_cache()

    return {
        "product_name": product_name,
        "language": language,
        "timezone": timezone,
        "currency": currency,
        "logo_url": logo_url,
        "icon_url": icon_url,
    }
