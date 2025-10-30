data "azurerm_client_config" "current" {}

# # Lookup users by principal name
# data "azuread_users" "admin_users"{
#   user_principal_names = var.kv_admin_users
# }

# # Lookup groups by display name
# data "azuread_group" "groups" {
#   for_each = { for g in var.kv_groups : g => g }
#   display_name = each.value
# }

# # Lookup service principals by display name
# data "azuread_service_principal" "spns" {
#   for_each = { for s in var.kv_service_principals : s => s }
#   display_name = each.value
# }

# Combine all principal object IDs into one list
# locals {
#   kv_access_principals = concat(
#     [for u in data.azuread_user.users : u.object_id],
#     [for g in data.azuread_group.groups : g.object_id],
#     [for s in data.azuread_service_principal.spns : s.object_id]
#   )
# }