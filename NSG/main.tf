resource "azurerm_network_security_group" "nsg_new" {
  for_each            = var.nsg_one
  name                = each.value.name
  location            = each.value.location
  resource_group_name = each.value.rg_name


  security_rule {
    name                       = each.value.nsg_name
    priority                   = each.value.priority
    direction                  = each.value.direction
    access                     = each.value.access
    protocol                   = each.value.protocol
    destination_port_range     = each.value.destination_port_range
    source_address_prefix      = "*"
    destination_address_prefix = "*"
    source_port_range          = "*"

  }
}