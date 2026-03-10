# 🚀 Azure Infrastructure with Terraform

Este proyecto automatiza la creación de infraestructura en Azure utilizando Terraform. Incluye dos ejercicios principales:
1. **Máquina Virtual (VM)**: Una VM Linux con acceso SSH.
2. **Azure Function (Lambda)**: Una función serverless con un trigger HTTP.

---

## 🛠️ Requisitos Previos

- [Terraform](https://www.terraform.io/downloads) instalado.
- [Azure CLI](https://docs.microsoft.com/en-us/cli/azure/install-azure-cli) instalado.
- Una suscripción activa de Azure.

---

## 🔐 Configuración de Seguridad

Para proteger tus credenciales, este proyecto utiliza un archivo `.tfvars` que está ignorado por Git.

1. **Copia la plantilla de ejemplo:**
   ```powershell
   copy terraform.tfvars.example terraform.tfvars
   ```
2. **Edita `terraform.tfvars`** con tus credenciales reales (Subscription ID, Tenant ID, etc.).

---

## 🚀 Despliegue de la Infraestructura

Sigue estos comandos para inicializar y desplegar todo el proyecto:

### 1. Inicializar Terraform
Descarga los proveedores necesarios (Azure RM).
```powershell
terraform init
```

### 2. Planificar el despliegue
Previsualiza los cambios que se realizarán en tu cuenta de Azure.
```powershell
terraform plan
```

### 3. Aplicar los cambios
Crea los recursos en Azure.
```powershell
terraform apply -auto-approve
```

---

## 💻 Ejercicio 1: Máquina Virtual (VM)

Este ejercicio despliega una VM Linux (Ubuntu) dentro de una Red Virtual y un Grupo de Seguridad que permite tráfico SSH (puerto 22).

**Para acceder a la VM:**
Una vez terminado el `apply`, verás la IP pública en los outputs. Úsala para conectar por SSH:
```powershell
ssh adminuser@<TU_IP_PUBLICA>
```
*(Usa el password definido en tu `terraform.tfvars`)*

---

## ⚡ Ejercicio 2: Azure Function (Serverless)

Este ejercicio despliega una Azure Function (Windows) con un disparador HTTP.

**Para probar la función:**
Copia la URL de invocación que aparece en los outputs de Terraform y pégala en tu navegador o usa `curl`:
```powershell
curl <URL_DE_INVOCACION>
```

---

## 🧹 Limpieza de Recursos

Para evitar cargos innecesarios en Azure, destruye la infraestructura cuando termines:
```powershell
terraform destroy -auto-approve
```

---

## 📁 Estructura del Proyecto

- `main.tf`: Definición principal de recursos (Azure Function).
- `modules/`: Módulos reutilizables para el Grupo de Recursos, Red y VM.
- `variables.tf`: Definición de variables de entrada.
- `outputs.tf`: Valores de salida (IPs, URLs).
- `terraform.tfvars.example`: Plantilla segura para credenciales.
