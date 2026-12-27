mock_provider "azurerm" {}

run "check_resources" {
  command = apply

  assert {
    condition     = azurerm_resource_group.example.name == "example-resources"
    error_message = "Resource group name is wrong"
  }

  assert {
    condition     = azurerm_virtual_network.example.resource_group_name == azurerm_resource_group.example.name
    error_message = "VNet is in the wrong resource group"
  }
}