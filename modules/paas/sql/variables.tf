variable "env" {}
variable "location" {}
variable "rg_name" {}
variable "sql_admin_password" {
  sensitive = true
}