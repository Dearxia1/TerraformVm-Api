# ⚡ Azure Function with Terraform (Main Branch)

Este proyecto automatiza el despliegue de una **Azure Function (Serverless)** con un disparador HTTP utilizando Terraform.

---

## 🛠️ Requisitos Previos

- [Terraform](https://www.terraform.io/downloads) instalado.
- [Azure CLI](https://docs.microsoft.com/en-us/cli/azure/install-azure-cli) instalado y sesión iniciada (`az login`).
- Una suscripción activa de Azure.

---

## 🔐 Configuración de Seguridad

Para proteger tus credenciales, este proyecto utiliza un archivo `.tfvars` que está ignorado por Git.

1. **Copia la plantilla de ejemplo:**
   ```powershell
   copy terraform.tfvars.example terraform.tfvars
   ```
2. **Edita `terraform.tfvars`** con tus credenciales reales:
   - `subscription_id`
   - `client_id`
   - `client_secret`
   - `tenant_id`

---

## 🚀 Despliegue de la Función

Sigue estos comandos para inicializar y desplegar la Azure Function:

### 1. Inicializar Terraform
```powershell
terraform init
```

### 2. Planificar el despliegue
```powershell
terraform plan
```

### 3. Aplicar los cambios
```powershell
terraform apply -auto-approve
```

---

## ⚡ Cómo probar la Función

Una vez finalizado el despliegue, Terraform mostrará la URL de invocación en los outputs.

**Copia y pega la URL en tu navegador** o usa el siguiente comando:
```powershell
# Reemplaza <URL_DE_INVOCACION> con el valor del output "url"
curl <URL_DE_INVOCACION>
```

El código de la función se encuentra en [example/index.js](file:///c:/Users/danie/projectoazure/azfunction-tf/example/index.js).

---

## 🧹 Limpieza de Recursos

Para evitar cargos innecesarios en Azure, destruye la infraestructura al finalizar el ejercicio:
```powershell
terraform destroy -auto-approve
```

---

## 📁 Estructura del Proyecto (Versión Function App)

- `main.tf`: Definición de Resource Group, Storage Account, Service Plan y Function App.
- `variables.tf`: Definición de variables de entrada.
- `outputs.tf`: URL de invocación de la función.
- `example/`: Código fuente de la función JavaScript.
- `terraform.tfvars.example`: Plantilla segura para credenciales.
