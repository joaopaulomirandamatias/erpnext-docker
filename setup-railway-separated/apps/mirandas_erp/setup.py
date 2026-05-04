from setuptools import find_packages, setup

setup(
    name="mirandas_erp",
    version="0.1.0",
    description="MirandasERP customizations for ERPNext/Frappe",
    author="MirandasERP",
    author_email="contato@mirandaserp.com.br",
    packages=find_packages(),
    zip_safe=False,
    include_package_data=True,
    install_requires=[],
)
