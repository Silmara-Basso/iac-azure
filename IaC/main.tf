# Deploying the Data Infrastructure Stack on Azure with Terraform 

# Define a resource group called "lab_iac"
resource "azurerm_resource_group" "lab_iac" {
  name     = "Grupo_Recursos_Lab1"
  location = "West US 2"
}

# Create a virtual network called "lab_vnet"
resource "azurerm_virtual_network" "lab_vnet" {
  name                = "vnet_terr_lab1"
  address_space       = ["10.0.0.0/16"]
  location            = azurerm_resource_group.lab_iac.location
  resource_group_name = azurerm_resource_group.lab_iac.name
}

# Creates the subnet within the virtual network (the network resources reside in the subnet)
resource "azurerm_subnet" "lab_subnet1" {
  name                 = "subnet_terr_lab"
  resource_group_name  = azurerm_resource_group.lab_iac.name
  virtual_network_name = azurerm_virtual_network.lab_vnet.name
  address_prefixes     = ["10.0.1.0/24"]
}


# Creates a network interface for the virtual machine
resource "azurerm_network_interface" "lab_ni" {
  name                = "ni_terr_lab"
  location            = azurerm_resource_group.lab_iac.location
  resource_group_name = azurerm_resource_group.lab_iac.name

  # IP configuration for the network interface
  ip_configuration {
    name                          = "vm_lab"
    subnet_id                     = azurerm_subnet.lab_subnet1.id
    private_ip_address_allocation = "Dynamic"
  }
}

# Create a Linux virtual machine
resource "azurerm_linux_virtual_machine" "lab_vm" {
  name                = "vmlab"
  resource_group_name = azurerm_resource_group.lab_iac.name
  location            = azurerm_resource_group.lab_iac.location
  size                = "Standard_F2"
  admin_username      = "adminuser"
  disable_password_authentication = false
  admin_password      = "krlKo8jYourt867kjPl"
  network_interface_ids = [azurerm_network_interface.lab_ni.id]

  # Disk settings for the operating system
  os_disk {
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }

  # Virtual machine operating system image
  source_image_reference {
    publisher = "Canonical"
    offer     = "0001-com-ubuntu-server-focal"
    sku       = "20_04-lts"
    version   = "latest"
  }
}
