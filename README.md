# 🎉 AKS Terraform Setup Guide (With Emojis – Canva-Ready Layout)

## 📁 1. Terraform Project Structure

```
AKS-Terraform-Setup/
│
├── main.tf
├── variables.tf
├── outputs.tf
├── provider.tf
├── versions.tf
│
└── README.md
```

---

## 📄 2. Terraform Files (Final & Correct)

### ⚙️ versions.tf

```
terraform {
  required_version = ">= 1.4.0"

  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 4.4.0"
    }
  }
}
```

### 🔑 provider.tf

```
provider "azurerm" {
  features {}
}
```

### 🧩 variables.tf

```
variable "location" { default = "westeurope" }
variable "kubernetes_version" { default = "1.32.9" }
variable "node_vm_size" { default = "Standard_D2s_v6" }
variable "node_count" { default = 2 }

variable "service_principal_app_id" {}
variable "service_principal_client_secret" { sensitive = true }
```

### ☸️ main.tf

```
resource "azurerm_resource_group" "rg" {
  name     = "example-aks-rg"
  location = var.location
}

resource "azurerm_kubernetes_cluster" "aks" {
  name                = "example-aks-cluster"
  location            = azurerm_resource_group.rg.location
  resource_group_name = azurerm_resource_group.rg.name
  dns_prefix          = "example-aks-dns"

  kubernetes_version = var.kubernetes_version
  sku_tier           = "Standard"

  service_principal {
    client_id     = var.service_principal_app_id
    client_secret = var.service_principal_client_secret
  }

  default_node_pool {
    name       = "system"
    vm_size    = var.node_vm_size
    node_count = var.node_count
    zones      = [1, 2, 3]
  }

  role_based_access_control_enabled = true
}
```

### 📤 outputs.tf

```
output "aks_name" {
  value = azurerm_kubernetes_cluster.aks.name
}

output "kube_config" {
  value     = azurerm_kubernetes_cluster.aks.kube_config_raw
  sensitive = true
}
```

---

## 🔐 3. Export Azure Service Principal Credentials

```
export ARM_CLIENT_ID="YOUR_APP_ID_HERE"
# ⚠️ SECURITY NOTE:
# ARM_CLIENT_SECRET is sensitive. DO NOT expose it in documentation.
# export ARM_CLIENT_SECRET="YOUR_CLIENT_SECRET_HERE"
export ARM_TENANT_ID="YOUR_TENANT_ID_HERE"
export ARM_SUBSCRIPTION_ID="YOUR_SUBSCRIPTION_ID_HERE"
```

---

## 🧩 4. Export Terraform Module Variables

```
export TF_VAR_service_principal_app_id="$ARM_CLIENT_ID"
export TF_VAR_service_principal_client_secret="$ARM_CLIENT_SECRET"
```

---

## 🔍 5. Verify Environment Variables

```
echo $ARM_CLIENT_ID
echo $ARM_CLIENT_SECRET
echo $ARM_TENANT_ID
echo $ARM_SUBSCRIPTION_ID
```

```
echo $TF_VAR_service_principal_app_id
echo $TF_VAR_service_principal_client_secret
```

---

## 🔑 6. Verify Azure Login

```
az login --service-principal \
  --username "$ARM_CLIENT_ID" \
  --password "$ARM_CLIENT_SECRET" \
  --tenant "$ARM_TENANT_ID"
```

---

## 🚀 7. Deploy AKS with Terraform

```
terraform init
terraform validate
terraform plan
terraform apply -auto-approve
```

---

## ☸️ 8. Save kubeconfig

```
terraform output -raw kube_config > kubeconfig
export KUBECONFIG=./kubeconfig
```

---

## 📌 9. (Optional) Persist Exports

Add to ~/.bashrc:

```
source ~/.bashrc
```

---

## 🎉 Setup Complete!
