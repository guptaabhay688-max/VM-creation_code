resource "azurerm_virtual_network" "vnet"{
    for_each = var.vnet_1
    name = each.key
    address_space= each.value.address_space
    resource_group_name= each.value.rg_name
    location = each.value.location
}
   