# variables.tf (optional)
#variable "rg_name"   { type = string }
#variable "aks_name"  { type = string }
#variable "location"  { type = string }

variable "location" {
  description = "The region Terraform deploys your instances"
  type        = string
  default     = "centralindia"
}
variable "rg_name" {
  description = "ResourceGroup Name"
  type        = string
  default     = "myResourceGroup"
}
variable "aks_name" {
  description = "AKS Cluster Name"
  type        = string
  default     = "my-kaks1"
}
variable "kubernetes_version" {
  default = "1.32.6"
}

variable "node_pool_version" {
  default = "1.32.6"
}
