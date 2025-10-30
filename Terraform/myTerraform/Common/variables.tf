variable "location" {
  description = "Azure resource region"
  type        = string 
}


variable "region" {
  type = string
  default = "westus"
}

variable "point_of_contact" {
  type = string
  default = "tanner.j.milton@gmail.com"
}

variable "environment" {
  type = string
}

variable "sub_id" {
  type = string
}

variable "kv_sku" {
  type = string
}

# variable "kv_admin_user" {
#   description = "List of object IDs (users, groups, or service principals) to grant access to the Key Vault."
#   type = object
# }