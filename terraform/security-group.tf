resource "azurerm_network_security_group" "admin-sg" {
  name                = "admin-sg"
  location            = azurerm_resource_group.fb-rs-group.location
  resource_group_name = azurerm_resource_group.fb-rs-group.name
}

resource "azurerm_network_security_rule" "ssh-rule" {
  name                        = "allow-ssh-from-rebound"
  priority                    = 100
  direction                   = "Inbound"
  access                      = "Allow"
  protocol                    = "Tcp"
  source_port_range           = "*"
  destination_port_range      = "22"
  source_address_prefix       = "10.0.0.0/16"
  destination_address_prefix  = "*"
  resource_group_name         = azurerm_resource_group.fb-rs-group.name
  network_security_group_name = azurerm_network_security_group.admin-sg.name
}

resource "azurerm_network_security_rule" "allow-http-from-rebound" {
  name                        = "allow-http-from-rebound"
  priority                    = 101
  direction                   = "Inbound"
  access                      = "Allow"
  protocol                    = "Tcp"
  source_port_range           = "*"
  destination_port_range      = "80"
  source_address_prefix       = "10.0.0.0/16"
  destination_address_prefix  = "*"
  resource_group_name         = azurerm_resource_group.fb-rs-group.name
  network_security_group_name = azurerm_network_security_group.admin-sg.name
}