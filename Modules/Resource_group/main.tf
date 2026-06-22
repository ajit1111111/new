resource "azurerm_resource_group" "rgcode" {
    for_each = var.rgs
  name     = each.value.rg_name
  location = each.value.location
}