variable "location" {
  default = "West Europe"
}

variable "kubernetes_version" {
  default = "1.32.9"
}


variable "node_vm_size" {
  default = "Standard_D2s_v6"
}

variable "node_count" {
  default = 2
}

variable "service_principal_app_id" {}
variable "service_principal_client_secret" {
  sensitive = true
}
