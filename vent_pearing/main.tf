resource "azurerm_virtual_network_peering" "vnet_pearing1" {
  for_each= var.pearing
  name                      = each.value.name
  resource_group_name       = each.value.resource_group_name 
  virtual_network_name      = each.value.virtual_network_name
  remote_virtual_network_id = each.value.remote_virtual_network_id
}
