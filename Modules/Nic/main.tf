  data "azurerm_subnet" "datasubnet" {
    for_each = var.nics
  name                 = each.value.subnet_name
  virtual_network_name = each.value.vnet_name
  resource_group_name  = each.value.rg_name
}
data "azurerm_public_ip" "datapublic" {
  for_each = var.nics
  name                = each.value.pip_name
  resource_group_name = each.value.rg_name
}
  
  
  resource "azurerm_network_interface" "niccode" {
    for_each = var.nics
  name                = each.value.nic_name
  location            = each.value.location
  resource_group_name = each.value.rg_name 

  ip_configuration {
    name                          = each.value.ip_configuration_name
    subnet_id                     = data.azurerm_subnet.datasubnet[each.key].id
    public_ip_address_id = data.azurerm_public_ip.datapublic[each.key].id
    private_ip_address_allocation = each.value.private_ip_address_allocation
  }
}