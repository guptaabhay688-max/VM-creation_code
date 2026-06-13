resource "azurerm_network_interface" "nic1"{
    for_each= var.nic_new
name= each.key
location= each.value.location
resource_group_name= each.value.rg_name

ip_configuration {
    name= each.value.ip_name
    subnet_id=each.value.subnet_id
    private_ip_address_allocation = each.value.private_ip_address_allocation
}

}