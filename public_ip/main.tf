resource "azurerm_public_ip" "example" {
  name                = "publicip_new"
  resource_group_name = "rg_development"
  location            = "southindia"
  allocation_method   = "Static"
}