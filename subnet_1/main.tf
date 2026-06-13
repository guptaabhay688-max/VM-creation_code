resource "azurerm_subnet" "subnet"{
    for_each = var.subnet_1
    name = each.key
    address_prefixes= each.value.address_prefixes
    resource_group_name= each.value.rg_name
    virtual_network_name = each.value.virtual_network
}
   