resource "azurerm_resource_group" "newrg"{
    for_each = toset([var.rg_1])
    name= each.value
    location= "eastus"
}

resource "azurerm_resource_group" "newrg1"{
    for_each =var.rg_2
    name= each.value
    location= "southindia"
}

resource "azurerm_resource_group" "newrg2"{
    for_each =var.rg_3
    name= each.value
    location= "eastus"
}